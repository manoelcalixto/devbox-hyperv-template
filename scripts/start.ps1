param(
    [switch]$WithDockerSocket
)

$ErrorActionPreference = "Stop"

$composeArgs = @("-f", "compose.yaml")
if ($WithDockerSocket) {
    $composeArgs += @("-f", "compose.docker-socket.yaml")
}

docker compose @composeArgs up -d --build
docker compose @composeArgs ps

Write-Host ""
Write-Host "Shell:"
Write-Host "  docker exec -it general-devbox zsh"
Write-Host ""
Write-Host "VS Code:"
Write-Host "  Dev Containers: Attach to Running Container... -> general-devbox"
Write-Host ""
Write-Host "Clone projects inside:"
Write-Host "  cd /workspaces && git clone <repo-url>"
