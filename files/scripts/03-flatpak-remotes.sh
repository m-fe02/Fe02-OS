#!/bin/bash
# Replace Fedora's Flatpak remotes with Flathub.
#
# Based on Universal Blue's build_files/install.sh: Flathub becomes the remote
# applications are installed from. Unlike UB, the Flatpaks installed from the
# Fedora remotes and the remotes themselves are removed on first boot by
# flatpak-add-flathub-repos.service -> /usr/libexec/fe02-remove-fedora-flatpaks.
set -euo pipefail

FLATHUB_REPO="/etc/flatpak/remotes.d/flathub.flatpakrepo"
FEDORA_UNIT="/usr/lib/systemd/system/flatpak-add-fedora-repos.service"
FLATHUB_UNIT="/usr/lib/systemd/system/flatpak-add-flathub-repos.service"

echo "INFO: Replacing Fedora Flatpaks with Flathub..."

# fedora-flathub-remote provides Fedora's filtered Flathub remote, which
# conflicts with the unfiltered Flathub remote added below.
if rpm -q fedora-flathub-remote >/dev/null 2>&1; then
    dnf remove -y fedora-flathub-remote
fi

# Bake the Flathub remote into the image so it exists on first boot, before
# the systemd unit below has run. Keep it in /etc/flatpak/remotes.d rather
# than the read-only /usr/share equivalent so users can still override it.
mkdir -p "$(dirname "${FLATHUB_REPO}")"
curl --fail --location --retry 3 --retry-delay 5 \
    --output "${FLATHUB_REPO}" \
    https://dl.flathub.org/repo/flathub.flatpakrepo

# flatpak ships flatpak-add-fedora-repos.service, which adds the Fedora
# Flatpaks remotes on first boot. Move our Flathub replacement into its place
# so it is the unit that runs instead.
if [ ! -f "${FEDORA_UNIT}" ]; then
    echo "ERROR: ${FEDORA_UNIT} not found; the flatpak package layout changed." >&2
    exit 1
fi
mv -f "${FLATHUB_UNIT}" "${FEDORA_UNIT}"
systemctl enable "${FEDORA_UNIT##*/}"

echo "INFO: Fedora Flatpaks replaced with Flathub."
