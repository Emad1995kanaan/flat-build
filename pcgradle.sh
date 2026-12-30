#!/bin/bash
# سجل البناء بيضل بملف، وبيطلع منه الأخطاء بس.
L="$RUNNER_TEMP/gradle.log"
gradle "$@" --console=plain > "$L" 2>&1 && exit 0
grep -E "^e: |FAILED|> Could not|Could not (find|resolve)" "$L" | sed "s#file:/*[^ ]*/rae/flat/##; s#file:/*[^ ]*/kotlin/##" | sort -u | head -70; grep -A6 "What went wrong" "$L" | head -14; exit 1
