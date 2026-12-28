$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '..\java-port\tools\find-jdk.ps1')
$jdk = Find-Jdk
$output = Join-Path $PSScriptRoot 'build\input-tests'
New-Item -ItemType Directory -Force -Path $output | Out-Null
& (Join-Path $jdk 'bin\javac.exe') -d $output (Join-Path $PSScriptRoot 'src\academy\TapGesture.java') (Join-Path $PSScriptRoot 'tests\academy\TapGestureTest.java')
if ($LASTEXITCODE -ne 0) { throw 'Input test compilation failed' }
& (Join-Path $jdk 'bin\java.exe') -cp $output academy.TapGestureTest
if ($LASTEXITCODE -ne 0) { throw 'Input tests failed' }
