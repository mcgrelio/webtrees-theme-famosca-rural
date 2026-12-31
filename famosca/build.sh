#!/usr/bin/env bash
# Build the Famosca theme from an official release of the Rural theme.
# Usage: famosca/build.sh <rural-release>     e.g. famosca/build.sh 2.2.6-v.2
set -euo pipefail

release=${1:?Usage: famosca/build.sh <rural-release>, e.g. 2.2.6-v.2}
background='#413a20'

here=$(cd "$(dirname "$0")" && pwd)
out=$here/../build
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
fail() { echo "ERROR: $1" >&2; exit 1; }

# 2.2.6-v.2 is published as rural-webtrees-2_2_6_2.zip
asset=rural-webtrees-$(sed 's/-v\././; s/\./_/g' <<<"$release").zip
curl -fsSL -o "$work/rural.zip" "https://github.com/jon48/webtrees-theme-rural/releases/download/$release/$asset"
unzip -q "$work/rural.zip" -d "$work"

theme=$work/famosca-theme
mv "$work/myartjaub_ruraltheme" "$theme"
module=$theme/module.php
css=$theme/resources/css/famosca.min.css

# 1. Header image
[ -f "$here/header.png" ] || fail "famosca/header.png is missing"
cp "$here/header.png" "$theme/resources/images/header.png"

# 2. Page background
mv "$theme/resources/css/rural.min.css" "$css"
sed -i "s/\[dir\] body{background-color:var(--bs-body-bg)/[dir] body{background-color:$background/" "$css"
grep -q "body{background-color:$background" "$css" || fail "body background rule not found: Rural changed its stylesheet"

# 3. Own class, name and stylesheet, so that both themes can be installed; no update check against Rural
sed -i "s/RuralTheme/FamoscaTheme/g
        s/translate('Rural')/translate('Famosca')/
        s#css/rural.min.css#css/famosca.min.css#
        s#^\( *\)return 'https://apps.jaubart.com.*#\1return ''; // local theme: no update check#
        /^ *http_build_query(\[/,/^ *\]);/d" "$module"
for text in 'class FamoscaTheme' "translate('Famosca')" 'css/famosca.min.css' "return ''; // local theme"; do
  grep -qF "$text" "$module" || fail "'$text' not applied: Rural changed module.php"
done
if command -v php >/dev/null; then php -l "$module" >/dev/null || fail "module.php has a syntax error"; fi

chmod -R u=rwX,go=rX "$theme"
mkdir -p "$out"
rm -f "$out/famosca-theme.zip"
(cd "$work" && zip -qr famosca-theme.zip famosca-theme)
mv "$work/famosca-theme.zip" "$out/famosca-theme.zip"
echo "Built build/famosca-theme.zip from Rural $release"
