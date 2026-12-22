#!/usr/bin/env bash
# Installs the dependencies of tools/md_to_pdf.sh into /opt/md_to_pdf.
# Runs after the features (Node.js is available then). Keep the versions in step with tools/md_to_pdf.sh.
set -euo pipefail

DIR=/opt/md_to_pdf
sudo mkdir -p "$DIR"
sudo chown "$(id -u):$(id -g)" "$DIR"

npm install --prefix "$DIR" --no-save --silent marked@15 mermaid@11
npx -y @puppeteer/browsers install chrome-headless-shell@stable --path "$DIR/browsers" >/dev/null
ln -sf "$(find "$DIR/browsers/chrome-headless-shell" -type f -name chrome-headless-shell | head -n1)" "$DIR/chrome"
"$DIR/chrome" --version
