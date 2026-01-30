# RHEL Development Container

A Podman/Docker container based on Red Hat Universal Base Image (UBI) 10 for RHEL development work.

## What's Included

- **Base**: RHEL 10 Universal Base Image (UBI)
- **Languages**:
  - Go 1.25.5
  - Python 3.12.12
  - C/C++ (GCC 14.3.1)
- **Build Tools**: gcc, g++, make, cmake
- **Version Control**: git
- **Editors**: vim, nano
- **Utilities**: wget, curl, tar, gzip

## Building the Image

```bash
podman build -t rhel-dev .
```

## Running the Container

### Interactive Shell

```bash
podman run -it --rm rhel-dev
```

### With Volume Mount

Mount your current directory to `/workspace` inside the container:

```bash
podman run -it --rm -v $(pwd):/workspace rhel-dev
```

### As Specific User

Run as your current user to avoid permission issues:

```bash
podman run -it --rm -v $(pwd):/workspace --user $(id -u):$(id -g) rhel-dev
```

## Verifying Installed Tools

```bash
# Check Go version
podman run --rm rhel-dev go version

# Check GCC version
podman run --rm rhel-dev gcc --version

# Check Python version
podman run --rm rhel-dev python3 --version
```

## Go Environment

- `GOPATH` is set to `/go`
- Go binaries path (`/go/bin`) is added to `PATH`

## Working Directory

The default working directory inside the container is `/workspace`.
