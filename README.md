# Service Provider Manager Demos

Reproducible demos for the DCM Service Provider Manager API using [VHS](https://github.com/charmbracelet/vhs).

## Prerequisites

- [VHS](https://github.com/charmbracelet/vhs) installed
- [service-provider-manager](https://github.com/dcm-project/service-provider-manager) running locally
- PostgreSQL database

### Install VHS

```bash
# Fedora
sudo dnf install vhs

# Or via Go
go install github.com/charmbracelet/vhs@latest
```

## Usage

```bash
# Run a specific demo
vhs tapes/2026-01-26-provider-crud.tape

# Run all demos
make all
```

## Structure

```
tapes/          # VHS tape files (source)
output/         # Generated GIFs/videos
```

Each `.tape` file includes a header comment with:
- Demo description
- Creation date  
- Compatible service-provider-manager commit hash

## License

Apache 2.0
