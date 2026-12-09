#!/bin/bash
set -ex

BUILD_SETUP_DIR="/ctx/scripts"

echo "Step 1: Installing signing policy, public key, and utilities..."
cp -drf /ctx/system/* /

echo "Step 2: Switching /opt to an ostree state overlay..."
bash "$BUILD_SETUP_DIR/01-opt-overlay.sh"

echo "Step 3: Installing packages..."
bash "$BUILD_SETUP_DIR/02-install-pkgs.sh"

echo "Step 4: Replacing Fedora Flatpaks with Flathub..."
bash "$BUILD_SETUP_DIR/03-flatpak-remotes.sh"

echo "Step 5: Removing unwanted desktop entries..."
bash "$BUILD_SETUP_DIR/04-remove-desktop-entries.sh"

echo "Step 6: Applying branding..."
bash "$BUILD_SETUP_DIR/05-branding.sh"

echo "Step 7: Applying image identity..."
bash "$BUILD_SETUP_DIR/06-image-info.sh"

echo "Step 8: Regenerating initramfs for Plymouth branding..."
bash "$BUILD_SETUP_DIR/07-initramfs.sh"

echo "Step 9: Running cleanup..."
bash "$BUILD_SETUP_DIR/08-post-setup.sh"

echo "Step 10: Linting bootc container..."
bootc container lint
