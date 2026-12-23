#!/bin/bash
# Builds the web app and symlinks webapp/site/jobmonitor to the build output.
set -euo pipefail
cd "$(dirname "$0")"

flutter build web --wasm --base-href /site/jobmonitor/ --dart-define=EME_BASE_URL=https://fulservice.genailabs.tech

LINK=../../webapp/site/jobmonitor
# A real folder is only replaced when empty, so no files are lost
if [ -d "$LINK" ] && [ ! -L "$LINK" ]; then
    rm -f "$LINK/.DS_Store"
    rmdir "$LINK" || { echo "$LINK is a folder with files in it. Move it away and run again." >&2; exit 1; }
fi
ln -sfn ../../plugins/eme-app-jobmonitor/build/web "$LINK"
echo "Linked $LINK -> $(readlink "$LINK")"
