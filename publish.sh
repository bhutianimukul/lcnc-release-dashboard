#!/bin/zsh
# Publish the page: stamp a new grout-version (open tabs reload themselves), commit, push.
set -e
cd "${0:A:h}"
v=$(date +%Y%m%d%H%M%S)
sed -i '' -E "s/(name=\"grout-version\" content=\")[^\"]*/\1$v/" index.html
git add index.html grout.png publish.sh
git -c user.name="Mukul Bhutiani" commit -q -m "${1:-Update page}"
git push -q
echo "published grout-version $v"
