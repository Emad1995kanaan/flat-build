#!/bin/bash
# بيجيب الكود من مكانه الخاص لمجلد مؤقت بينمسح بالآخر.
set -e
APP=$(jq -r .app pc.json | tr -d '\r'); REF=$(jq -r .ref pc.json | tr -d '\r')
T=$(curl -sSf -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=kanaani-source" | jq -r .value | tr -d '\r'); echo "::add-mask::$T"
R="$RUNNER_TEMP"; command -v cygpath >/dev/null && R=$(cygpath -u "$R"); W="$R/work"; mkdir -p "$W"
code=$(curl -sS -o "$R/src.tgz" -w '%{http_code}' -H "Authorization: Bearer $T" "$PANEL/api/source/$APP?ref=$REF")
[ "$code" = 200 ] || { echo "::error::source $code"; exit 1; }
tar xzf "$R/src.tgz" -C "$W" --strip-components=1; rm "$R/src.tgz"
echo "WORK=$W" >> "$GITHUB_ENV"
