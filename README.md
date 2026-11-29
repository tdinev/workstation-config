# tdinev-workstation

My Fedora Atomic development workstation configuration.

## Environments

| Toolbox | Purpose |
|---|---|
| general | Common CLI tools, editors and shell |
| development | General tools + Java, Node, Rust and Zig |
| infrastructure | General tools + networking and OpenShift utilities |

## Requirements

- Fedora Atomic
- Podman
- Toolbx
- Git
- Internet or access to the configured package repositories

## Initial setup

Clone the repository:

```bash
git clone git@github.com:tdinev/workstation-config.git
cd workstation-config
```

Execute the bootstrap script:

```bash
scripts/bootstrap.sh
```
