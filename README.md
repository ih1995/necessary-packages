# necessary-packages

necessary-packages is a bootstrap project designed to quickly prepare fresh GNU/Linux systems with a curated set of essential tools, development utilities, and productivity software. The project currently supports:

- **Ubuntu Server** (generic supported Ubuntu releases)
- **Debian 13.2 (Trixie) Desktop**

The goal is to minimize post-installation effort and provide a clean, repeatable, and automated environment setup.

---

## Repository Structure

```text
necessary-packages/
├── setup-ubuntu-server.sh        # Minimal server-side essentials for Ubuntu
└── setup-debian13-desktop.sh     # Full desktop environment tooling for Debian 13.2
```

---

## Features Overview

### Ubuntu Server Script

The **Ubuntu Server** script focuses on server-side and CLI-oriented tooling:

- OS validation (Ubuntu only)
- Full system update and dist-upgrade
- Cleanup of unnecessary packages and cache
- Installation of networking, monitoring, and development tools

Installed packages include (but are not limited to):

- System & Monitoring: `htop`, `iotop`, `bmon`, `nload`
- Networking: `net-tools`, `dnsutils`, `ethstatus`, `openssh-server`
- Development: `build-essential`, `gcc`, `libssl-dev`
- Utilities: `tmux`, `vim`, `wget`, `curl`, `aria2`, `zip`, `unzip`, `p7zip-full`

This script is lightweight and suitable for servers, VPS instances, and minimal installations.

---

### Debian 13 Desktop Script

The **Debian Desktop** script targets a full workstation setup and includes optional components controlled via variables.

#### Supported Distribution

- Debian **13.2 (Trixie)** only (hard check against `/etc/os-release`)

#### Base Capabilities

- System update, dist-upgrade, autoremove, and cache cleanup
- Dedicated temporary working directory under `/tmp`
- Interactive confirmation before execution

#### Installed Packages

Includes a comprehensive set of desktop, administration, and development tools:

- Desktop & Utilities: `vlc`, `gparted`, `konqueror`, `kolourpaint`, `keepassx`
- Networking & Remote Access: `wireshark`, `remmina`, `rdesktop`, `dnsutils`
- Monitoring: `htop`, `iotop`, `xsensors`, `cpupower-gui`
- Development: `build-essential`, `gcc`, `git`, `linux-headers-$(uname -r)`
- CLI Tools: `tmux`, `vim`, `curl`, `wget`, `aria2`

---

## Optional Components (Configurable)

The following features can be toggled directly inside `setup-debian13-desktop.sh`:

```bash
install_chrome='yes'
install_drawio='yes'
install_vmware_workstation='yes'
install_vimrc='yes'
```

### Google Chrome

- Downloaded directly from official Google servers
- Installed using a local `.deb` package

### Draw.io Desktop

- Version 29.0.3
- Downloaded from GitHub Releases

### VMware Workstation Pro

- Version 17.5.2
- Installed from Digiboy mirror
- Kernel modules (`vmmon`, `vmnet`) are compiled automatically using:
  - `vm-host-modules` GitHub project

### Custom Vim Configuration

- Source: https://github.com/tbhaskar78/vimrc
- Installed for:
  - `root` user
  - All users under `/home/*`

---

## Usage

### 1. Clone Repository

```bash
git clone <repository-url>
cd necessary-packages
```

### 2. change to root user

```bash
su - root
```

### 3. Run the Appropriate Script

#### Ubuntu Server

```bash
bash setup-ubuntu-server.sh
```

#### Debian 13 Desktop

```bash
bash setup-debian13-desktop.sh
```

---

## Requirements

- Root privileges (`sudo` or direct root login)
- Active internet connection
- Clean or freshly installed system recommended

---

## Safety Notes

- Scripts perform **system-wide upgrades** (`dist-upgrade`)
- Existing configurations may be affected
- Always review scripts before execution in production environments

---

## License

This Project Project is licensed under the GNU General Public License v3.0 (GPL‑3.0).

You are free to use, modify, and distribute this software, provided that:
- All redistributions must include the same license and attribution.
- Any derivative work must be released under GPL‑3.0 as well.
- There is no warranty; this software is provided “as is”.

For full license terms, see: [https://www.gnu.org/licenses/gpl-3.0.txt](https://www.gnu.org/licenses/gpl-3.0.txt)

---

## Author Notes
This script is part of the **Homayouni.info Infrastructure Toolkit**, a collection of deployment and observability automation utilities designed for reliability and minimal user intervention.

**This project was initially developed as a personal initiative. Before using it in a production environment, it is strongly recommended to carefully review the overall architecture, execution model, and integration approach, and to validate that they meet your operational, security, and reliability requirements.**

---

## Credits
- **Solution design & algorithms** – *Iman Homayouni*  
- **Documentation** – *ChatGPT (OpenAI)*  
© 2025 Homayouni.info
