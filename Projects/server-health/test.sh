#!/usr/bin/env bash
# Run in isolation with predictable operating system and HTTP results.
set -eu
cd "$(dirname "$0")"
lab=$(mktemp -d)
trap 'rm -rf "$lab"' EXIT
cp -R scripts health_monitor.sh "$lab/"
cd "$lab"
mkdir bin logs
export PATH="$lab/bin:$PATH"
printf 'PORT=8080\n' > config.txt
echo INFO > logs/app.log
stub() {
  printf '#!/bin/bash\n%s\n' "$2" > "bin/$1"
  chmod +x "bin/$1"
}
stub df 'echo Filesystem; echo "root 100 42 58 42% /"'
stub free 'echo "Mem: 100 20 60 0 20 80"'
stub pgrep 'exit 0'
stub curl 'echo 200'
check() {
  rc=0
  bash health_monitor.sh > result || rc=$?
  test "$rc" = "$1"
  grep -Fx "Healthy: $2" result
  grep -Fx "Warnings: $3" result
  grep -Fx "Failed: $4" result
}
check 0 6 0 0
cmp config.txt backups/config_*.txt
echo 'ERROR timeout' >> logs/app.log
check 1 5 1 0
rm config.txt
check 2 4 1 1
echo 'All scenarios passed'
