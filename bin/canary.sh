#!/bin/sh
# Log Loss Detector emitter for Linux/Unix Universal Forwarders (no Python on the UF).
# Emits COUNT numbered events per minute; Log Loss Detector for Splunk measures what arrives.
COUNT=10
NOW=$(date -u +%s)
MINUTE=$((NOW / 60))
STAMP=$(date -u +%Y-%m-%dT%H:%M:%S)
HOST=$(hostname 2>/dev/null || uname -n)
i=0
while [ "$i" -lt "$COUNT" ]; do
  echo "${STAMP}.000+0000 canary_version=1 canary_host=${HOST} canary_path=forwarder_unix canary_minute=${MINUTE} canary_idx=${i} canary_count=${COUNT} canary_ts=${NOW}.000"
  i=$((i + 1))
done
