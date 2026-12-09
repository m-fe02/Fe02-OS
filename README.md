# Fe02-OS

This project provides custom OS images based on [Fedora bootC](https://docs.fedoraproject.org/en-US/fedora-coreos/bootc/), branded as Fe02-OS.

The images are built automatically using GitHub Actions and are available on `ghcr.io`.

## Getting Started

You can switch your OS to one of the Fe02-OS images using the `bootc` command.

**Warning:** This will replace your current operating system with the selected Fe02-OS image.

### Fe02-OS KDE

```bash
sudo bootc switch ghcr.io/m-fe02/fe02-os:kde
```

### Fe02-OS KDE (Gaming)

```bash
sudo bootc switch ghcr.io/m-fe02/fe02-os:kde-gaming
```

### Fe02-OS GNOME

```bash
sudo bootc switch ghcr.io/m-fe02/fe02-os:gnome
```

### Fe02-OS GNOME (Gaming)

```bash
sudo bootc switch ghcr.io/m-fe02/fe02-os:gnome-gaming
```

### Fe02-OS Cosmic

```bash
sudo bootc switch ghcr.io/m-fe02/fe02-os:cosmic
```

### Fe02-OS Cosmic (Gaming)

```bash
sudo bootc switch ghcr.io/m-fe02/fe02-os:cosmic-gaming
```

## Flatpak

The images use [Flathub](https://flathub.org) as their Flatpak remote, so
`flatpak install` and the desktop app stores offer the full Flathub catalogue.

Fedora's own Flatpaks are disabled. The `fedora` and `fedora-testing` remotes
stay defined but disabled, so Flatpaks you already installed from them keep
running, but they no longer receive updates. To opt back in:

```bash
flatpak remote-modify --enable fedora
flatpak remote-modify --enable fedora-testing
```

## Post-Installation Utilities

After you have switched to a Fe02-OS image and rebooted, there are three utilities available to you: `fe02-sign`, `fe02-bootswitch`, and `fe02-update`.

### `fe02-sign`

The `fe02-sign` utility enables signature verification for OS updates. This ensures that your system will only accept signed updates from the `ghcr.io/m-fe02/fe02-os` repository.

To seal your system, run the following command:

```bash
sudo fe02-sign
```

You will be prompted to reboot after the process is complete.

### `fe02-bootswitch`

The `fe02-bootswitch` utility is a simple script to switch between the different Fe02-OS desktop variants.

**Usage:**

```bash
fe02-bootswitch <variant>
```

**Variants:**

*   `kde`: Switch to the Fe02-OS KDE variant.
*   `kde-gaming`: Switch to the Fe02-OS KDE (Gaming) variant.
*   `gnome`: Switch to the Fe02-OS GNOME variant.
*   `gnome-gaming`: Switch to the Fe02-OS GNOME (Gaming) variant.
*   `cosmic`: Switch to the Fe02-OS Cosmic variant.
*   `cosmic-gaming`: Switch to the Fe02-OS Cosmic (Gaming) variant.

**Example:**

To switch to the Kinoite variant, run the following command:

```bash
fe02-bootswitch kde
```

You will be prompted to reboot after the switch is staged.

### `fe02-update`

The `fe02-update` utility updates the system image, Flatpaks, and Distrobox containers in one pass.

**Usage:**

```bash
fe02-update [command]
```

**Commands:**

*   *(none)*: Update the system image, Flatpaks, and Distrobox containers.
*   `status`: Show the current booted and staged images.

A "Fe02-OS Update" entry is also available in the application menu. It opens
a terminal, runs the update, and closes the terminal when finished. The
image-upgrade step runs via a systemd service (`fe02-update-image.service`)
authorized by a polkit rule, so it never prompts for a sudo password.

**Example:**

```bash
fe02-update
```

You will be prompted to reboot after the update if a new image was staged.
