param([string]$SdkRoot = '', [string]$JdkRoot = '')
$ErrorActionPreference = 'Stop'
if (-not $SdkRoot) {
    if ($env:ANDROID_HOME) { $SdkRoot = $env:ANDROID_HOME }
    elseif ($env:ANDROID_SDK_ROOT) { $SdkRoot = $env:ANDROID_SDK_ROOT }
    else { $SdkRoot = Join-Path $env:LOCALAPPDATA 'Android\Sdk' }
}
$desktopRoot = Join-Path (Split-Path $PSScriptRoot -Parent) 'java-port'
if (-not $JdkRoot) { . (Join-Path $desktopRoot 'tools\find-jdk.ps1'); $JdkRoot = Find-Jdk }
$java = Join-Path $JdkRoot 'bin\java.exe'
$javac = Join-Path $JdkRoot 'bin\javac.exe'
$jar = Join-Path $JdkRoot 'bin\jar.exe'
$keytool = Join-Path $JdkRoot 'bin\keytool.exe'
$buildTools = Get-ChildItem -LiteralPath (Join-Path $SdkRoot 'build-tools') -Directory |
    Where-Object { $_.Name -match '^\d+\.\d+\.\d+$' } | Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
$platform = Get-ChildItem -LiteralPath (Join-Path $SdkRoot 'platforms') -Directory |
    Where-Object { $_.Name -match '^android-\d+(\.\d+)?$' } | Sort-Object { [version]($_.Name.Substring(8) + $(if($_.Name.Substring(8) -notmatch '\.') { '.0' })) } -Descending | Select-Object -First 1
if (-not $buildTools -or -not $platform) { throw 'Install Android SDK Platform 36 (or newer) and Build Tools 36 (or newer).' }
$androidJar = Join-Path $platform.FullName 'android.jar'
$aapt2 = Join-Path $buildTools.FullName 'aapt2.exe'
$zipalign = Join-Path $buildTools.FullName 'zipalign.exe'
$d8 = Join-Path $buildTools.FullName 'lib\d8.jar'
$apksigner = Join-Path $buildTools.FullName 'lib\apksigner.jar'
$build = Join-Path $PSScriptRoot 'build'
$classes = Join-Path $build 'classes'
$generated = Join-Path $build 'generated'
$dex = Join-Path $build 'dex'
$dist = Join-Path $PSScriptRoot 'dist'
$signing = Join-Path $PSScriptRoot 'signing'
New-Item -ItemType Directory -Path $build,$classes,$generated,$dex,$dist,$signing -Force | Out-Null
$drawable = Join-Path $PSScriptRoot 'res\drawable'
New-Item -ItemType Directory -Path $drawable -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $desktopRoot 'src\main\resources\assets\sprites\spr_giffany_chibi\0.png') -Destination (Join-Path $drawable 'app_icon.png') -Force

& $aapt2 compile --dir (Join-Path $PSScriptRoot 'res') -o (Join-Path $build 'resources.zip')
if ($LASTEXITCODE -ne 0) { throw 'Android resource compilation failed.' }
$unsigned = Join-Path $build 'unsigned.apk'
& $aapt2 link -o $unsigned -I $androidJar --manifest (Join-Path $PSScriptRoot 'AndroidManifest.xml') --java $generated (Join-Path $build 'resources.zip')
if ($LASTEXITCODE -ne 0) { throw 'Android resource linking failed.' }
$sources = @(Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src'),$generated -Recurse -Filter '*.java' | ForEach-Object FullName)
foreach ($name in @('GameState.java','GameSession.java','Story.java','Words.java')) { $sources += Join-Path $desktopRoot ('src\main\java\academy\' + $name) }
& $javac --release 8 -Xlint:-options -encoding UTF-8 -classpath $androidJar -d $classes @sources
if ($LASTEXITCODE -ne 0) { throw 'Android Java compilation failed.' }
$classesJar = Join-Path $build 'classes.jar'
& $jar cf $classesJar -C $classes .
if ($LASTEXITCODE -ne 0) { throw 'Class archive failed.' }
& $java -cp $d8 com.android.tools.r8.D8 --release --min-api 26 --lib $androidJar --output $dex $classesJar
if ($LASTEXITCODE -ne 0) { throw 'DEX generation failed.' }
# Windows AAPT2 can preserve backslashes in asset paths, and .NET Framework's
# NoCompression still uses DEFLATE. Explicit ZIP STORED entries allow openFd().
$packClasses = Join-Path $build 'pack-tools'
New-Item -ItemType Directory -Path $packClasses -Force | Out-Null
& $javac --release 8 -Xlint:-options -encoding UTF-8 -d $packClasses (Join-Path $PSScriptRoot 'tools\ApkPack.java')
if ($LASTEXITCODE -ne 0) { throw 'APK packer compilation failed.' }
$packed = Join-Path $build 'packed.apk'
& $java -cp $packClasses ApkPack $unsigned (Join-Path $desktopRoot 'src\main\resources') $dex $packed
if ($LASTEXITCODE -ne 0) { throw 'APK asset packaging failed.' }
$aligned = Join-Path $build 'aligned.apk'
& $zipalign -f -p 4 $packed $aligned
if ($LASTEXITCODE -ne 0) { throw 'APK alignment failed.' }
$keystore = Join-Path $signing 'local-debug.jks'
if (-not (Test-Path -LiteralPath $keystore)) {
    & $keytool -genkeypair -noprompt -keystore $keystore -storetype JKS -storepass android -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=Romance Academy Local Build,O=Local Development,C=US'
    if ($LASTEXITCODE -ne 0) { throw 'Local signing key generation failed.' }
}
$apk = Join-Path $dist 'RomanceAcademy7-android.apk'
& $java -jar $apksigner sign --ks $keystore --ks-key-alias androiddebugkey --ks-pass pass:android --key-pass pass:android --out $apk $aligned
if ($LASTEXITCODE -ne 0) { throw 'APK signing failed.' }
& $java -jar $apksigner verify --verbose --print-certs $apk | Tee-Object -FilePath (Join-Path $build 'signature.txt')
if ($LASTEXITCODE -ne 0) { throw 'APK signature verification failed.' }
& $zipalign -c -v 4 $apk > (Join-Path $build 'alignment.txt')
if ($LASTEXITCODE -ne 0) { throw 'APK alignment verification failed.' }
& $aapt2 dump badging $apk > (Join-Path $build 'badging.txt')
if ($LASTEXITCODE -ne 0) { throw 'APK metadata verification failed.' }
& (Join-Path $buildTools.FullName 'dexdump.exe') -l xml (Join-Path $dex 'classes.dex') > (Join-Path $build 'dex-classes.xml')
if ($LASTEXITCODE -ne 0) { throw 'DEX inspection failed.' }
& (Join-Path $PSScriptRoot 'verify-apk.ps1')
Write-Output "Built: $apk"
Write-Output ('SHA256: ' + (Get-FileHash -LiteralPath $apk -Algorithm SHA256).Hash)
