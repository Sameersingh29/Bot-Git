#!/usr/bin/env bash
set -euo pipefail

YEAR="${1:-$(date +%Y)}"
MAX_COMMITS=6
SKIP_CHANCE=20
TZ='Asia/Kolkata'

start=$(date -d "$YEAR-01-01 00:00:00" +%s)
end=$(date -d "$YEAR-12-31 00:00:00" +%s)
now=$(date +%s)
if (( end > now )); then
  end=$now
fi

total=0
for (( d=start; d<=end; d+=86400 )); do
  if (( RANDOM % 100 < SKIP_CHANCE )); then
    continue
  fi
  count=$((RANDOM % MAX_COMMITS + 1))
  offsets=$(for _ in $(seq 1 "$count"); do echo $((RANDOM * 86400 / 32768)); done | sort -nu)
  for t in $offsets; do
    ts=$(date -d "@$((d + t))" +%Y-%m-%dT%H:%M:%S%:z)
    printf '{"date":"%s"}\n' "$ts" > data.json
    git add data.json
    GIT_AUTHOR_DATE="$ts" GIT_COMMITTER_DATE="$ts" git commit -q -m "$ts"
    total=$((total + 1))
  done
done

echo "Created $total commits for $YEAR"
git push
