$ErrorActionPreference = 'Stop'
$portRoot = Split-Path $PSScriptRoot -Parent
$gameRoot = Split-Path $portRoot -Parent
$codeRoot = Join-Path $gameRoot 'bytecode-review\export\CodeEntries'
$output = [System.Collections.Generic.List[string]]::new()
$output.Add('# Extracted from the original GML. UTF-8; load with a Reader.')
function Escape-Property([string]$value) {
    return $value.Replace('\', '\\').Replace("`r", '\r').Replace("`n", '\n').Replace("`t", '\t')
}
foreach ($file in Get-ChildItem -LiteralPath $codeRoot -Filter 'gml_Script_TXT_*.gml') {
    $quest = $file.BaseName.Substring('gml_Script_TXT_'.Length)
    $lang = ''
    $counts = @{}
    foreach ($line in Get-Content -LiteralPath $file.FullName -Encoding UTF8) {
        if ($line -match '^(?:else )?if \(global.idioma == "(ES|EN|RU)"\)') { $lang = $Matches[1] }
        elseif ($line -eq 'else') { $lang = 'PT' }
        if ($line -match '^\s*text\[(\d+)\] = "(.*)";$') {
            $index = [int]$Matches[1]
            $value = [regex]::Unescape($Matches[2])
            $output.Add("$quest.$lang.line.$index=$(Escape-Property $value)")
            $counts[$lang] = $index + 1
        }
    }
    foreach ($key in $counts.Keys) { $output.Add("$quest.$key.lines=$($counts[$key])") }
    $after = Join-Path $codeRoot ('gml_Script_AF_' + $quest + '.gml')
    if (Test-Path -LiteralPath $after) {
        $lang = ''
        foreach ($line in Get-Content -LiteralPath $after -Encoding UTF8) {
            if ($line -match '^(?:else )?if \(global.idioma == "(ES|EN|RU)"\)') { $lang = $Matches[1] }
            elseif ($line -eq 'else') { $lang = 'PT' }
            if ($line -match '^\s*opcion_(\d+) = "(.*)";$') {
                $index = [int]$Matches[1]
                $value = [regex]::Unescape($Matches[2])
                $output.Add("$quest.$lang.choice.$index=$(Escape-Property $value)")
            }
        }
    }
}
$resourceRoot = Join-Path $portRoot 'src\main\resources'
New-Item -ItemType Directory -Path $resourceRoot -Force | Out-Null
[System.IO.File]::WriteAllLines((Join-Path $resourceRoot 'story.properties'), $output, [System.Text.UTF8Encoding]::new($false))
New-Item -ItemType Directory -Path (Join-Path $resourceRoot 'misc') -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $gameRoot 'Misc\love u.txt') -Destination (Join-Path $resourceRoot 'misc\love u.txt')
Copy-Item -LiteralPath (Join-Path $gameRoot 'Misc\eye.gif') -Destination (Join-Path $resourceRoot 'misc\eye.gif')
Write-Output "Exported $($output.Count) story properties."
