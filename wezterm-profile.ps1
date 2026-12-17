Set-PSReadLineOption -Colors @{
    InlinePrediction = "`e[90m"  # Dark gray instead of bright white
}

$PSStyle.FileInfo.Directory = "`e[1;34m"

# Set-PSReadLineKeyHandler -Chord "Tab" -Function AcceptSuggestion
# Set-PSReadLineKeyHandler -Chord "Shift+Tab" -Function TabCompleteNext
Set-PSReadLineOption -PredictionViewStyle InlineView

$env:CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense' # optional
Set-PSReadLineOption -Colors @{ "Selection" = "`e[7m" }
Set-PSReadlineKeyHandler -Key Tab -Function MenuComplete
carapace _carapace | Out-String | Invoke-Expression

# Encoding UTF8 for less errors
chcp 65001
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8


Invoke-Expression (&starship init powershell)

function Find-Dir {
    $dir = fd . D:\ --type d | fzf
    if ($dir) {
        Set-Location -LiteralPath $dir
    }
}


Set-PSReadLineOption -AddToHistoryHandler {
    param($line)

    if ($line -match '^(cleart|clea;r)$') {
        return $false
    }

    return $true
}

function Invoke-Starship-PreCommand {
    $loc = $executionContext.SessionState.Path.CurrentLocation
    if ($loc.Provider.Name -eq "FileSystem") {
        $esc = [char]27
        $path = $loc.ProviderPath -replace "\\", "/"
        $host.ui.Write("$esc]7;file://${env:COMPUTERNAME}/${path}$esc\")
    }
}
