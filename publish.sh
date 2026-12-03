#!/bin/zsh
# Publish the page: stamp a new grout-version (open tabs reload themselves), commit, push.
set -e
cd "${0:A:h}"
v=$(date +%Y%m%d%H%M%S)
sed -i '' -E "s/^(<meta name=\"grout-version\" content=\")[0-9]*(\">)$/\1$v\2/" index.html
[ "$(grep -c "content=\"$v\"" index.html)" = "1" ] || { echo "version stamp didn't apply cleanly"; exit 1; }
# never publish a page whose script doesn't parse
tmp=$(mktemp -t grout).js
python3 -c 'import re,sys;t=open("index.html").read();print("\n".join(re.findall(r"<script>(.*?)</script>",t,re.S)))' > "$tmp"
node --check "$tmp" || { echo "script has a syntax error; not publishing"; rm -f "$tmp"; exit 1; }
rm -f "$tmp"
git add index.html grout.png publish.sh
git -c user.name="Mukul Bhutiani" commit -q -m "${1:-Update page}"
git push -q
echo "published grout-version $v"
