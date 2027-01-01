param(
    [Parameter(Position = 0)]
    [string]$Message
)

$ErrorActionPreference = 'Stop'

function Invoke-Git {
    param([string[]]$Arguments)

    & git -C $PSScriptRoot @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Git command failed: git $($Arguments -join ' ')"
    }
}

try {
    & git -C $PSScriptRoot rev-parse --show-toplevel *> $null
    if ($LASTEXITCODE -ne 0) {
        throw 'The current directory is not inside a Git repository.'
    }

    $branch = & git -C $PSScriptRoot branch --show-current
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($branch)) {
        throw 'Could not determine the current branch; detached HEAD is not supported.'
    }

    $changes = & git -C $PSScriptRoot status --short
    if ($LASTEXITCODE -ne 0) {
        throw 'Could not read the Git working tree status.'
    }
    if ($changes) {
        Write-Host 'The following changes will be committed:'
        $changes | ForEach-Object { Write-Host $_ }

        if ([string]::IsNullOrWhiteSpace($Message)) {
            $Message = Read-Host 'Enter a commit message'
        }
        if ([string]::IsNullOrWhiteSpace($Message)) {
            throw 'The commit message cannot be empty.'
        }
        $confirmation = Read-Host 'Commit all listed changes and push to origin? [Y/n]'
    }
    else {
        Write-Host 'There are no uncommitted changes.'
        $confirmation = Read-Host 'Push existing commits to origin? [Y/n]'
    }

    if ($confirmation -match '^(n|no)$') {
        Write-Host 'Cancelled.'
        exit 0
    }
    if ($confirmation -notmatch '^(|y|yes)$') {
        throw 'Enter y, yes, n, or no.'
    }

    if ($changes) {
        Invoke-Git -Arguments @('add', '--all')
        Invoke-Git -Arguments @('commit', '-m', $Message)
    }

    try {
        Invoke-Git -Arguments @('push', '--set-upstream', 'origin', $branch)
    }
    catch {
        throw "Push failed. Check the origin URL, GitHub authentication, and write permissions. Details: $_"
    }

    Write-Host "Commit pushed to origin/$branch."
}
catch {
    Write-Error $_
    exit 1
}
