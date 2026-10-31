$ErrorActionPreference = 'Stop'
function Find-Jdk {
    $candidates = [System.Collections.Generic.List[string]]::new()
    if ($env:JAVA_HOME) { $candidates.Add($env:JAVA_HOME) }
    $compiler = Get-Command javac -ErrorAction SilentlyContinue
    if ($compiler) { $candidates.Add((Split-Path (Split-Path $compiler.Source -Parent) -Parent)) }
    if ($env:ProgramFiles) {
        $candidates.Add((Join-Path $env:ProgramFiles 'Android\Android Studio\jbr'))
        foreach ($vendor in @('Java', 'Eclipse Adoptium', 'Microsoft', 'Amazon Corretto', 'BellSoft')) {
            $folder = Join-Path $env:ProgramFiles $vendor
            if (Test-Path -LiteralPath $folder) {
                foreach ($entry in Get-ChildItem -LiteralPath $folder -Directory) { $candidates.Add($entry.FullName) }
            }
        }
    }
    foreach ($candidate in $candidates) {
        if ((Test-Path -LiteralPath (Join-Path $candidate 'bin\javac.exe')) -and (Test-Path -LiteralPath (Join-Path $candidate 'bin\jar.exe'))) { return $candidate }
    }
    throw 'JDK not found. Install JDK 8 or later and set JAVA_HOME to its directory.'
}
