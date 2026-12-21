#!/usr/bin/env bash
# Check that every skill has a SKILL.md whose frontmatter name matches its folder and has a description.
set -u
cd "$(dirname "$0")/../skills" || exit 1
status=0
for dir in */; do
  name="${dir%/}"
  file="$name/SKILL.md"
  if [ ! -f "$file" ]; then echo "FAIL $name: missing SKILL.md"; status=1; continue; fi
  fm=$(awk 'NR==1&&$0!="---"{exit} NR>1&&$0=="---"{exit} NR>1{print}' "$file")
  declared=$(printf '%s\n' "$fm" | sed -n 's/^name:[[:space:]]*//p' | head -1 | tr -d "\"'")
  printf '%s\n' "$fm" | grep -q '^description:' || { echo "FAIL $name: no description"; status=1; }
  [ "$declared" = "$name" ] || { echo "FAIL $name: frontmatter name is '$declared'"; status=1; }
done
[ $status -eq 0 ] && echo "OK: all skills valid"
exit $status
