param(
    [string]$Output = "$(Get-Date -Format 'yyyyMMdd-HHmmss')-devbox-workspaces.tgz"
)

$ErrorActionPreference = "Stop"
$backupDir = (Get-Location).Path

docker run --rm `
    -v general-devbox-workspaces:/data:ro `
    -v "${backupDir}:/backup" `
    alpine sh -c "tar czf /backup/$Output -C /data ."

Write-Host "Created $Output"
