$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'tools\find-jdk.ps1')
$jdk = Find-Jdk
$compiler = Join-Path $jdk 'bin\javac.exe'
$jarTool = Join-Path $jdk 'bin\jar.exe'
$version = (& $compiler -version 2>&1 | Out-String)
$sourceRoot = Join-Path $PSScriptRoot 'src\main\java'
$resources = Join-Path $PSScriptRoot 'src\main\resources'
$classes = Join-Path $PSScriptRoot 'build\classes'
$dist = Join-Path $PSScriptRoot 'dist'
New-Item -ItemType Directory -Path $classes,$dist -Force | Out-Null
$sources = @(Get-ChildItem -LiteralPath $sourceRoot -Filter '*.java' -Recurse | ForEach-Object FullName)
$compilerArgs = @('-encoding', 'UTF-8', '-Xlint:-options', '-d', $classes)
if ($version -match 'javac 1\.8\.') { $compilerArgs += @('-source', '8', '-target', '8') }
else { $compilerArgs += @('--release', '8') }
& $compiler @compilerArgs @sources
if ($LASTEXITCODE -ne 0) { throw 'Java compilation failed.' }
$jarPath = Join-Path $dist 'RomanceAcademy7.jar'
& $jarTool cfe $jarPath academy.Main -C $classes . -C $resources .
if ($LASTEXITCODE -ne 0) { throw 'JAR packaging failed.' }
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'run.bat') -Destination (Join-Path $dist 'run.bat') -Force
Write-Output "Built $jarPath (Java 8 compatible)"
