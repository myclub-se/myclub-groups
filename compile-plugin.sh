#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

# Use the Node.js version from .nvmrc (installs it with nvm if it is missing)
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
  echo "nvm is required: https://github.com/nvm-sh/nvm" >&2
  exit 1
fi
# shellcheck source=/dev/null
. "$NVM_DIR/nvm.sh"
nvm install
nvm use
echo "Using Node $(node -v) and npm $(npm -v)"

# Remove previous compiled information
rm -f languages/*.json
rm -f myclub-groups.zip
rm -fR blocks/build

# Install the node.js dependencies exactly as locked in package-lock.json
# (.npmrc has engine-strict, so this fails on an unsupported Node/npm version)
npm ci

# Build Gutenberg blocks
npm run build

# Extract and rename translations
wp i18n make-json languages --no-purge
python3 tools/update_translation_files.py

# Create a zip file for the plugin. Everything goes under a top-level
# myclub-groups/ folder: without one, WordPress (7.1.4 and later) installs the
# plugin in a folder with a random suffix, so an upload never replaces the
# installed copy and the two copies clash.
plugin_dir="$(pwd)"
staging_dir="$(mktemp -d)"
trap 'rm -rf "$staging_dir"' EXIT
ln -s "$plugin_dir" "$staging_dir/myclub-groups"
(
  cd "$staging_dir"
  zip -r "$plugin_dir/myclub-groups.zip" myclub-groups \
    -x "myclub-groups/tools/*" -x "myclub-groups/.idea/*" -x "*.git*" \
    -x "myclub-groups/node_modules/*" -x "myclub-groups/compile-plugin.sh" \
    -x "myclub-groups/myclub-groups.scss" -x "myclub-groups/.nvmrc" \
    -x "myclub-groups/.npmrc" -x "myclub-groups/myclub-groups.zip"
)
