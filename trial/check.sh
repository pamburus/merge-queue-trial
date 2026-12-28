#!/usr/bin/env bash
# Stands for a slow check of hl. The file trial/behaviour.txt says how a check ends, with lines such as "Test / Nix=fail".
set -euo pipefail
name="$1"
behaviour="$(sed -n "s|^${name}=||p" trial/behaviour.txt | tail -n 1)"
echo "$name at $GITHUB_SHA by $GITHUB_EVENT_NAME: ${behaviour:-pass}"
case "$behaviour" in
  '') sleep 3 ;;
  fail) exit 1 ;;
  slow) sleep 180 ;;
  hang) sleep 17000 ;;
  *) echo "::error::Unknown behaviour $behaviour"; exit 1 ;;
esac
