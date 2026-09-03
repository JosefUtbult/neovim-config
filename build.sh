#!/usr/bin/env bash

set -euo pipefail

function install_vscode_cpptools() {
	# Create a folder to store the vscode debug adapter in $HOME/.local/share/nvim
	mkdir -p "$HOME/.local/share/nvim/vscode-cpptools"
	pushd "$HOME/.local/share/nvim/vscode-cpptools"

	# Pull the plugin from VSCode
	wget https://github.com/microsoft/vscode-cpptools/releases/download/v1.20.5/cpptools-linux.vsix

	# Extract the plugin
	unzip cpptools-linux.vsix

	pushd "$HOME/.local/share/nvim/vscode-cpptools/extension/debugAdapters/bin"

	# Make the debug application executable
	chmod +x OpenDebugAD7

	# Copy a config for nvim-dap to find it
	cp cppdbg.ad7Engine.json nvim-dap.ad7Engine.json
	popd

	# Delete the plugin
	rm cpptools-linux.vsix

	popd
}

function install_clang() {
	local INSTALL_DIR="/opt/clang"
	local BASE_URL="https://github.com/clangd/clangd/releases/latest"
	local VERSION
	local ARCHIVE
	local URL
	local TMP_DIR
	local SOURCE_DIR

	# Get the version from GitHub's redirect:
	# https://github.com/clangd/clangd/releases/tag/22.1.6
	VERSION="$(
		curl -fsSIL "$BASE_URL" |
		grep -i '^location:' |
		tail -n1 |
		sed -E 's#.*/tag/([^[:space:]]+).*#\1#'
	)"

	if [[ -z "$VERSION" ]]; then
		echo "Could not determine clangd version" >&2
		exit 1
	fi

	echo "Latest clangd version: $VERSION"

	ARCHIVE="clangd-linux-${VERSION}.zip"
	URL="https://github.com/clangd/clangd/releases/download/${VERSION}/${ARCHIVE}"

	TMP_DIR="$(mktemp -d)"

	# Capture the value now, while TMP_DIR is still in scope.
	trap "rm -rf '$TMP_DIR'" RETURN

	echo "Downloading $ARCHIVE..."
	curl -fL --progress-bar "$URL" -o "$TMP_DIR/$ARCHIVE"

	echo "Extracting..."
	mkdir -p "$TMP_DIR/extracted"

	# Do not use sudo here. Keep temporary files owned by the user.
	unzip -q "$TMP_DIR/$ARCHIVE" -d "$TMP_DIR/extracted"

	# The zip contains the clangd installation directory.
	SOURCE_DIR="$(find "$TMP_DIR/extracted" -mindepth 1 -maxdepth 1 -type d | head -n1)"

	if [[ -z "$SOURCE_DIR" ]]; then
		echo "Could not find extracted clangd directory" >&2
		exit 1
	fi

	echo "Installing to $INSTALL_DIR..."

	sudo mkdir -p "$INSTALL_DIR"
	sudo rm -rf "$INSTALL_DIR"/*
	sudo cp -a "$SOURCE_DIR"/. "$INSTALL_DIR"/

	echo
	echo "Installed:"
	"$INSTALL_DIR/bin/clangd" --version
}

# Install tree-sitter
cargo install tree-sitter-cli --locked

install_clang
