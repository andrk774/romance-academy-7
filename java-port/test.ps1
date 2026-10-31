$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'tools\find-jdk.ps1')
$jdk = Find-Jdk
& (Join-Path $PSScriptRoot 'build.ps1')
$testClasses = Join-Path $PSScriptRoot 'build\test-classes'
$results = Join-Path $PSScriptRoot 'build\test-results'
New-Item -ItemType Directory -Path $testClasses,$results -Force | Out-Null
$jarPath = Join-Path $PSScriptRoot 'dist\RomanceAcademy7.jar'
$sources = @(Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src\test\java') -Recurse -Filter '*.java' | ForEach-Object FullName)
$compiler = Join-Path $jdk 'bin\javac.exe'
$version = (& $compiler -version 2>&1 | Out-String)
$compilerArgs = @('-encoding', 'UTF-8', '-Xlint:-options', '-cp', (Join-Path $PSScriptRoot 'build\classes'), '-d', $testClasses)
if ($version -match 'javac 1\.8\.') { $compilerArgs += @('-source', '8', '-target', '8') }
else { $compilerArgs += @('--release', '8') }
& $compiler @compilerArgs @sources
if ($LASTEXITCODE -ne 0) { throw 'Test compilation failed.' }
# Prefer installed Java 8 as well as compiling against Java 8 APIs.
$runtime = Get-Command java -ErrorAction SilentlyContinue
if ($runtime) { $java = $runtime.Source } else { $java = Join-Path $jdk 'bin\java.exe' }
& $java '-Djava.awt.headless=true' '-Xmx512m' -cp ($testClasses + ';' + $jarPath) academy.PortTest $results
if ($LASTEXITCODE -ne 0) { throw 'Port verification failed.' }
