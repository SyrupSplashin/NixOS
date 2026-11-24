# Personal NixOS Repository

This repository contains my personal NixOS configuration files, built on NixOS's unstable channel.

## Hosts

- **octopamine** - Home desktop (AMD + NVIDIA, LUKS + FIDO2, gaming, virtualization, Samba)
- **thinker** - ThinkPad T480s laptop (Intel, ZFS on root, Dvorak)

## Repository Structure

### Branch Structure

- **stable** - Stable production configuration to be used as a restore point on existing systems or a starting point on new systems.
- **unstable-dev** - Development branch where I test changes and verify stability before merging to prod; this is what I run day-to-day on my systems.

### File Structure

- `flake.nix` - The entry point for the configuration
- `hosts/` - Host-specific system and Home Manager configuration files
- `common/` - Shared system and Home Manager configuration files used across hosts

## Purpose

This repository serves three primary functions:

1. **Version Control** - Tracking changes made to my NixOS configuration over time
2. **Backup** - Maintain a reliable backup of my system configuration
3. **Deployment** - Easily pull and apply configurations to new or existing NixOS installations

## Notes

- This configuration is personalized for my specific hardware and workflow
- All changes to the production branch have been tested
- Configurations use the `nixos-unstable` channel

## License

Personal use repository - feel free to reference or adapt for your own configurations.
