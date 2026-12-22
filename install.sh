#!/usr/bin/env bash
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST_SKILLS="${HOME}/workspace/custom-skills"
DEST_FOTO="${HOME}/workspace/nara-foto-referensi"
mkdir -p "$DEST_SKILLS" "$DEST_FOTO"
cp -r "$SRC"/custom-skills/* "$DEST_SKILLS"/
for f in "$SRC"/foto-referensi-b64/*.b64; do
  base64 -d "$f" > "$DEST_FOTO/$(basename "${f%.b64}")"
done
cp "$SRC/paket-skill-qc-affiliate-lengkap.txt" "$DEST_FOTO/" 2>/dev/null || true
echo "Terinstall: $(ls "$DEST_SKILLS" | wc -l) skill di $DEST_SKILLS"
echo "Foto referensi: $(ls "$DEST_FOTO" | wc -l) file di $DEST_FOTO"
