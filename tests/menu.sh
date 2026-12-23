#!/usr/bin/env bash
# tests/menu.sh: walks through the menu with typed answers and compares what it prints.
# It has a home folder and a PATH of its own, so nothing is scanned and your notes stay as they are.
# Usage: bash tests/menu.sh

SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/alenezi.sh"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir "$T/bin"
for p in bash sed tr cat cut date wc seq touch clear grep head base64 python3; do ln -s "$(command -v "$p")" "$T/bin/$p"; done
printf '#!/usr/bin/env bash\necho "no answer"; exit 3\n' > "$T/bin/dirb"; chmod +x "$T/bin/dirb"   # a program that fails

PASSED=0; FAILED=0
walk() { OUT=$(printf "$1" | PATH="$T/bin" HOME="$T" TERM=xterm bash "$SCRIPT" 2>&1 | tr -d '\033' | sed 's/\[[0-9;]*[mHJ]//g'); }
has() { if [[ "$OUT" == *"$2"* ]]; then PASSED=$((PASSED+1)); else FAILED=$((FAILED+1)); echo "FAILED  $1: \"$2\" is missing"; fi; }

walk 'c\n\nq\n'
has "check of programs" "ROPgadget"; has "check of programs" "Installed: 3   Missing: 43"; has "check of programs" "signing off"
has "address" "github.com/SiteQ8"

walk '1\n2\n127.0.0.1\n\n0\nq\n'
has "a missing program" "is not installed"; has "a missing program" "signing off"
walk '2\n2\nhttp://127.0.0.1\n\n0\nq\n'
has "a program that fails" "ended with code 3"; has "a program that fails" "signing off"

walk '3\n19\nXYZ abc\n\n0\nq\n'
has "Caesar, all shifts" "ROT-1 : YZA bcd"; has "Caesar, all shifts" "ROT-3 : ABC def"; has "Caesar, all shifts" "ROT-25: WXY zab"
walk '3\n6\nXYZ abc\n3\n\n0\nq\n'; has "Caesar, one shift" "ABC def"
walk '3\n13\nXYZ abc\n\n0\nq\n'; has "Atbash" "CBA zyx"
walk '3\n1\ne\nKuwait\n\n0\nq\n'; has "Base64" "S3V3YWl0"
walk '3\n12\nLXFOPV EFRNHR\nLEMON\n\n0\nq\n'; has "Vigenere" "ATTACK ATDAWN"
walk '3\n9\neyJhbGciOiJub25lIn0.eyJ1c2VyIjoic2FyYT8-fn4ifQ.\n\n0\nq\n'; has "JWT with a dash in it" '"user": "sara?>~~"'

echo "$PASSED passed, $FAILED failed"
[[ $FAILED -eq 0 ]]
