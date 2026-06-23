# General Devbox for Docker Desktop with Hyper-V

This is a long-lived Linux development container for Windows 11 machines where
Docker Desktop is allowed but WSL is not.

The important choice is that project files live in a Docker volume mounted at
`/workspaces`, not in `C:\Users\...`. This keeps Linux filesystem-heavy work
inside Docker Desktop's VM and avoids the usual Windows bind-mount slowdown.

## Requirements

- Docker Desktop installed in all-users mode with the Hyper-V backend.
- Docker Desktop switched to Linux containers.
- VS Code plus the Dev Containers extension, if you want an IDE attached to the
  running container.

## Start

From PowerShell in this folder:

```powershell
.\scripts\start.ps1
```

If you need to run Docker commands from inside the devbox:

```powershell
.\scripts\start.ps1 -WithDockerSocket
```

Mounting the Docker socket lets processes inside the devbox control Docker
Desktop on the host. Use it only when your company policy allows that.

## Enter

```powershell
.\scripts\enter.ps1
```

Inside the container:

```bash
cd /workspaces
git clone <repo-url>
cd <repo>
```

## VS Code

Option 1: start the devbox with PowerShell and attach to it from VS Code:

```text
Dev Containers: Attach to Running Container...
```

Then choose:

```text
general-devbox
```

Open project folders from `/workspaces`.

Option 2: open this folder in VS Code and run:

```text
Dev Containers: Reopen in Container
```

The `.devcontainer/devcontainer.json` file uses the same Compose service.

## Backup

Docker volumes survive `docker compose down`, but they are removed by
`docker compose down -v`. Back up `/workspaces` before risky cleanup:

```powershell
.\scripts\backup-workspaces.ps1
```

## Useful Commands

```powershell
docker compose -f compose.yaml up -d
docker exec -it general-devbox zsh
docker compose -f compose.yaml stop
docker compose -f compose.yaml down
docker volume ls
```

Avoid this unless you intentionally want to delete the devbox data:

```powershell
docker compose -f compose.yaml down -v
```
