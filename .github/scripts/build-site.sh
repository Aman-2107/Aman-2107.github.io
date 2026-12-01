#!/usr/bin/env bash
# Builds the site that GitHub Pages serves, into the directory given (default: _site).
#
#  1. Copies the files tracked in git (nothing else from the checkout), minus build-only files.
#  2. Stamps each sitemap <lastmod> with the date of the last commit to that file.
#
# The pages carry their own CSS inline, so there is nothing to compile: what is in the repo is
# what visitors get, whether Pages deploys through this script or straight from the branch.
#
# Run by .github/workflows/pages.yml. Locally: bash .github/scripts/build-site.sh /tmp/site
set -euo pipefail

OUT=${1:-_site}
cd "$(git rev-parse --show-toplevel)"

rm -rf "$OUT"
mkdir -p "$OUT"
git ls-files -z | tar --null -T - -cf - | tar -xf - -C "$OUT"
rm -rf "$OUT/.github" "$OUT/_config.yml" "$OUT/README.md"

python3 - "$OUT" <<'PY'
import pathlib, re, subprocess, sys

out = pathlib.Path(sys.argv[1])

# Sitemap: each URL's lastmod is the last commit that changed the file it points at.
sitemap = out / 'sitemap.xml'
if sitemap.exists():
    xml = sitemap.read_text(encoding='utf-8')
    def stamp(m):
        loc = m.group(1)
        path = re.sub(r'^https://amanjaiswal\.co\.uk/', '', loc) or 'index.html'
        if path.endswith('/'):
            path += 'index.html'
        date = subprocess.run(['git', 'log', '-1', '--format=%cs', '--', path],
                              capture_output=True, text=True).stdout.strip()
        return m.group(0) if not date else re.sub(r'<lastmod>[^<]*</lastmod>', f'<lastmod>{date}</lastmod>', m.group(0))
    xml = re.sub(r'<url>\s*<loc>([^<]+)</loc>\s*<lastmod>[^<]*</lastmod>\s*</url>', stamp, xml)
    sitemap.write_text(xml, encoding='utf-8')
PY

test -s "$OUT/index.html"
echo "Built $OUT"
