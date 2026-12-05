# tdinev-workstation

My Fedora Atomic development workstation configuration.

## Fedora Atomic management

### Upgrade

```bash
rpm-ostree upgrade
```

### Switch to another variant

```bash
source /etc/os-release
ostree remote refs ${ID} | grep $(arch) | grep ${VARIANT_ID}
```

When using the variant Sway, use `sericea` as `VARIANT_ID`.

Identify the ref you want to switch to, then, e.g.,

```bash
rpm-ostree rebase fedora:fedora/45/x86_64/cosmic
```

### Pinning and unpinning releases

```bash
rpm-ostree status --verbose
sudo ostree admin pin <index> # pins release <index>
sudo ostree admin pin <index> --unpin # unpins release <index>
```

### Cleaning up releases

```bash
rpm-ostree cleanup --rollback
```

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
