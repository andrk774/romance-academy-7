$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$output = Join-Path $root 'publish'
New-Item -ItemType Directory -Path $output -Force | Out-Null
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
function Write-ReleaseZip([string]$destination, [hashtable]$files) {
    $stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::Create)
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($name in ($files.Keys | Sort-Object)) {
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,$files[$name],$name.Replace('\','/'),[System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
        }
    } finally { $zip.Dispose(); $stream.Dispose() }
}
$readme = Join-Path $output 'desktop-README.txt'
[System.IO.File]::WriteAllText($readme, "Romance Academy 7 - Java Edition`r`nRequires Java 8 or later.`r`nWindows: double-click run.bat`r`nAll platforms: java -Xmx512m -jar RomanceAcademy7.jar`r`nSpace/click: dialogue. 1-3: answer. Esc: menu. M: sound.`r`nSource: https://github.com/andrk774/romance-academy-7`r`n", [System.Text.UTF8Encoding]::new($false))
$desktop = @{
    'RomanceAcademy7.jar' = (Join-Path $root 'java-port\dist\RomanceAcademy7.jar')
    'run.bat' = (Join-Path $root 'java-port\dist\run.bat')
    'README.txt' = $readme
}
Write-ReleaseZip (Join-Path $output 'RomanceAcademy7-desktop.zip') $desktop
$original = @{}
foreach ($name in @('data.win','Romance Academy 7.exe','borderless_window.dll','ExecuteShell.dll','GMS-WinDev.dll','options.ini','splash.png')) {
    $file = Join-Path $root $name
    if (-not (Test-Path -LiteralPath $file)) { throw "Original Windows file missing: $name. Extract the original release ZIP into the project root first." }
    $original[$name] = $file
}
foreach ($file in Get-ChildItem -LiteralPath (Join-Path $root 'Misc') -File) { $original['Misc/' + $file.Name] = $file.FullName }
Write-ReleaseZip (Join-Path $output 'RomanceAcademy7-original-windows.zip') $original
$artifacts = @(
    (Join-Path $root 'android-port\dist\RomanceAcademy7-android.apk'),
    (Join-Path $output 'RomanceAcademy7-desktop.zip'),
    (Join-Path $output 'RomanceAcademy7-original-windows.zip')
)
$lines = foreach ($artifact in $artifacts) {
    (Get-FileHash -LiteralPath $artifact -Algorithm SHA256).Hash.ToLowerInvariant() + '  ' + [System.IO.Path]::GetFileName($artifact)
}
[System.IO.File]::WriteAllLines((Join-Path $output 'SHA256SUMS.txt'), $lines, [System.Text.UTF8Encoding]::new($false))
Get-Item -LiteralPath $artifacts | Select-Object Name,Length
