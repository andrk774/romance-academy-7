$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$apk = Join-Path $PSScriptRoot 'dist\RomanceAcademy7-android.apk'
$resourceRoot = [System.IO.Path]::GetFullPath((Join-Path (Split-Path $PSScriptRoot -Parent) 'java-port\src\main\resources'))
$zip = [System.IO.Compression.ZipFile]::OpenRead($apk)
$sha = [System.Security.Cryptography.SHA256]::Create()
$checked = 0; $frames = 0; $sounds = 0
try {
    foreach ($file in Get-ChildItem -LiteralPath $resourceRoot -File -Recurse) {
        $relative = $file.FullName.Substring($resourceRoot.Length + 1).Replace('\', '/')
        $entry = $zip.GetEntry('assets/' + $relative)
        if (-not $entry) { throw "Missing APK asset: $relative" }
        $source = [System.IO.File]::OpenRead($file.FullName)
        try { $sourceHash = [BitConverter]::ToString($sha.ComputeHash($source)) } finally { $source.Dispose() }
        $packed = $entry.Open()
        try { $packedHash = [BitConverter]::ToString($sha.ComputeHash($packed)) } finally { $packed.Dispose() }
        if ($sourceHash -ne $packedHash) { throw "APK asset differs: $relative" }
        if ($relative -like 'assets/sprites/*.png') { $frames++ }
        if ($relative -like 'assets/audio/*.wav') {
            $sounds++
            if ($entry.Length -ne $entry.CompressedLength) { throw "WAV must be stored uncompressed for AssetManager.openFd: $relative" }
        }
        $checked++
    }
    foreach ($name in @('AndroidManifest.xml','resources.arsc','classes.dex','res/drawable/app_icon.png')) {
        if (-not $zip.GetEntry($name)) { throw "Missing package component: $name" }
    }
    if ($frames -ne 651 -or $sounds -ne 28) { throw 'Incomplete media export' }
    $badging = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot 'build\badging.txt'))
    if ($badging -notmatch "minSdkVersion:'26'" -or $badging -notmatch "launchable-activity: name='academy.MainActivity'") { throw 'Invalid APK entry point or minimum API' }
    if ($badging -match 'uses-permission:') { throw 'Unexpected Android permission request' }
    $dex = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot 'build\dex-classes.xml'))
    foreach ($className in @('MainActivity','GameView','GameSession','GameState','Story','AndroidSave','AndroidAudio')) {
        if (-not $dex.Contains('<class name="' + $className + '"')) { throw "Missing DEX class: $className" }
    }
    if ($dex -match 'java\.awt|javax\.swing') { throw 'Desktop UI classes leaked into Android package' }
    $result = [pscustomobject]@{
        Apk = [System.IO.Path]::GetFileName($apk)
        SizeBytes = (Get-Item -LiteralPath $apk).Length
        SHA256 = (Get-FileHash -LiteralPath $apk -Algorithm SHA256).Hash
        MatchedAssets = $checked
        SpriteFrames = $frames
        UncompressedWavFiles = $sounds
        MinSdk = 26
        TargetSdk = 36
        RequestedPermissions = 0
        MainActivity = 'academy.MainActivity'
        DeviceRuntimeTested = $false
    }
    $json = ConvertTo-Json -InputObject $result -Depth 3
    [System.IO.File]::WriteAllText((Join-Path $PSScriptRoot 'build\verification.json'), $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output $json
} finally { $zip.Dispose(); $sha.Dispose() }
