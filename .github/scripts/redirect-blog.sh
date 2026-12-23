#!/usr/bin/env bash
# Il blog prima stava in /blog/. Per ogni pagina del sito crea in /blog/...
# una paginetta che rimanda al nuovo indirizzo, cosi' i vecchi link funzionano.
set -euo pipefail

out="$1"
base="${2%/}"

(cd "$out" && find . -path ./blog -prune -o -name index.html -print0) |
while IFS= read -r -d '' f; do
  dir="${f#./}"
  dir="${dir%index.html}"
  url="$base/$dir"
  mkdir -p "$out/blog/$dir"
  cat > "$out/blog/${dir}index.html" <<HTML
<!DOCTYPE html>
<html lang="it">
<head>
<meta charset="utf-8">
<title>Pagina spostata</title>
<link rel="canonical" href="$url">
<meta http-equiv="refresh" content="0; url=$url">
</head>
<body><p>Pagina spostata: <a href="$url">$url</a></p></body>
</html>
HTML
done

# Chi segue il feed RSS dal vecchio indirizzo continua a riceverlo
if [ -f "$out/index.xml" ]; then cp "$out/index.xml" "$out/blog/index.xml"; fi
