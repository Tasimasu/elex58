# Ericsson Library Explorer (ELEX) 5.8

A containerised Ericsson Library Explorer (ELEX) 5.8 Server
for browsing Ericsson CPI documentation through a web browser.

Required ELEX resource files are included in the image.
CPI libraries remain on the host and are mounted read-only.

## Quick Start

### Linux

```bash
docker run -d \
  --name elex58 \
  --restart unless-stopped \
  -p 8081:80 \
  --mount type=bind,source=/opt/elex/libraries,target=/host-libraries,readonly \
  mkeskinege/elex58:latest
```

### Windows (Docker Desktop)

```powershell
docker run -d --name elex58 --restart unless-stopped -p 8081:80 --mount "type=bind,source=C:\ELEX\CPI,target=/host-libraries,readonly" mkeskinege/elex58:latest
```

Replace the source path with the location of your CPI libraries.

## Access

Open the following URL in your browser:

http://localhost:8081/cgi-bin/elex

For remote access, replace localhost with the Docker host's IP address.

## Build from GitHub

```bash
git clone https://github.com/Tasimasu/elex58.git
cd elex58
docker build -t elex58:1.1 .
```

Use `elex58:1.1` instead of `mkeskinege/elex58:latest`
in the run commands above to use your locally built image.

## Updating CPI Libraries

After adding or removing CPI files, restart the container:

```bash
docker restart elex58
```

## Removing the Container

```bash
docker rm -f elex58
```

## Platform

- ELEX 5.8
- Rocky Linux 8
- AMD64 (x86_64)

## Links

- Docker Hub: https://hub.docker.com/r/mkeskinege/elex58
- GitHub: https://github.com/Tasimasu/elex58

Unofficial container packaging. Not affiliated with or endorsed by Ericsson.
