param(
    [string]$Message = "",
    [switch]$Watch,
    [int]$IntervalSeconds = 5
)

$ErrorActionPreference = "Stop"

function Publish-Changes {
    param([string]$CommitMsg)

    $status = git status --porcelain
    if (-not $status) {
        return $false
    }

    git add -A
    if (-not $CommitMsg) {
        $CommitMsg = "Site update $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    }

    git commit -m $CommitMsg
    git push origin main
    Write-Host "Pushed to GitHub -> auto-deploying to https://y-83intern.org" -ForegroundColor Green
    return $true
}

if ($Watch) {
    Write-Host "Watching $(Get-Location) every ${IntervalSeconds}s for changes... Press Ctrl+C to stop." -ForegroundColor Cyan
    while ($true) {
        try {
            $pushed = Publish-Changes -CommitMsg $Message
            if ($pushed) {
                $Message = ""
            }
        } catch {
            Write-Host "Sync error: $_" -ForegroundColor Red
        }
        Start-Sleep -Seconds $IntervalSeconds
    }
} else {
    $pushed = Publish-Changes -CommitMsg $Message
    if (-not $pushed) {
        Write-Host "No local changes to publish." -ForegroundColor Yellow
    }
}
