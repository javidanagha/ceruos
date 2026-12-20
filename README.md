<p align="center">
  <img src=".github/assets/readme-banner.png" alt="CeruOS" width="100%">
</p>

<p align="center">
  <b>Blue team focused Linux distro.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/base-Arch%20Linux-1793D1?logo=archlinux&logoColor=white" alt="Arch based">
  <img src="https://img.shields.io/badge/status-early%20development-03E0FA" alt="Status">
  <img src="https://img.shields.io/badge/license-GPL--3.0-0679A6" alt="GPL-3.0">
  <img src="https://img.shields.io/github/last-commit/javidanagha/ceruos?color=0C1D2D" alt="Last commit">
</p>

---

> [!NOTE]
> CeruOS started as a personal hobby project out of boredom. It is in early development, so expect rough edges. Every step is documented in the commit history.

## Why CeruOS

- **Forensics first.** Never touches host disks in forensic mode (planned).
- **Blue team toolkit.** Network, log, memory and file analysis tools out of the box.
- **Rolling.** Follows Arch Linux and is rebuilt regularly.

## Roadmap

- [x] Bootable CeruOS ISO with branding
- [ ] Own packages and forensic safety mode
- [ ] XFCE desktop and full branding
- [ ] Installer (Calamares)
- [ ] CI, package repo and releases

## Build it yourself

```bash
sudo pacman -S --needed archiso qemu-desktop edk2-ovmf
git clone https://github.com/javidanagha/ceruos && cd ceruos
sudo mkarchiso -v -w /tmp/ceruos-work -o out profile
run_archiso -u -i out/ceruos-*.iso
```

## License

Code is licensed under [GPL-3.0](LICENSE). The CeruOS name and logo are not covered by the license.
