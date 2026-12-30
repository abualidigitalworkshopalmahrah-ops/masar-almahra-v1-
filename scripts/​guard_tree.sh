#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-check}" # check | heal | watch
LIST_FILE="scripts/expected_files.txt"

run_check() {
  local missing=0
  if [ -f ".pubspec.yaml" ] && [ ! -f "pubspec.yaml" ]; then
    echo "AUTO-FIX: renaming .pubspec.yaml -> pubspec.yaml"
    if [ "$MODE" = "heal" ]; then
      git mv .pubspec.yaml pubspec.yaml || mv .pubspec.yaml pubspec.yaml
    fi
  fi

  while IFS= read -r path || [ -n "$path" ]; do
    path="${path%$'\r'}"
    [ -z "$path" ] && continue
    if [ ! -e "$path" ]; then
      echo "MISSING: $path"
      missing=$((missing + 1))
      if [ "$MODE" = "heal" ]; then
        mkdir -p "$(dirname "$path")"
        : > "$path"
        echo "  -> CREATED placeholder: $path"
      fi
    fi
  done < "$LIST_FILE"

  # فحص تعارضات الدمج (شكوى مستعصية تتطلب تدخل بشري)
  if git grep -nE '^(<<<<<<<|=======|>>>>>>>)' -- ':!scripts/guard_tree.sh' >/dev/null 2>&1; then
    echo "ESCALATE: Merge conflict markers detected! Manual review required."
    return 2
  fi

  echo "SUMMARY: missing=$missing (mode=$MODE)"
  [ "$missing" -eq 0 ] && return 0 || return 1
}

case "$MODE" in
  check|heal)
    run_check
    ;;
  watch)
    echo "Watching tree every 10s (Ctrl+C to stop)..."
    while true; do
      set +e
      run_check
      rc=$?
      set -e
      if [ "$rc" -eq 2 ]; then
        echo "STOPPED WATCH: Escalation required."
        exit 2
      fi
      sleep 10
    done
    ;;
  *)
    echo "Usage: $0 [check|heal|watch]"
    exit 1
    ;;
esac
