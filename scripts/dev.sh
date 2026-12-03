#!/usr/bin/env bash
set -euo pipefail

ensure_env() {
  if [ ! -f .env.json ]; then
    echo "Creating .env.json from .env.json.example ..."
    cp .env.json.example .env.json
    echo "NOTE: Update .env.json with reachable backend URLs (e.g. http://10.0.2.2:<port> for Android emulator)."
  fi
}

run_linux() {
  if [ ! -e /dev/kvm ]; then
    echo "Error: /dev/kvm not found. The Docker Android emulator requires KVM on Linux." >&2
    exit 1
  fi

  ensure_env
  docker compose up -d
  echo ""
  echo "Android emulator noVNC UI: http://localhost:6080 (or http://<host>:6080)"
  echo "Following flutter-run logs (Ctrl+C to detach; containers keep running — use 'make down' to stop)..."
  exec docker compose logs -f flutter-run
}

run_macos() {
  if ! command -v flutter >/dev/null 2>&1; then
    echo "Error: 'flutter' not found in PATH." >&2
    echo "Docker on macOS cannot run the KVM Android emulator, so 'make dev' uses your native emulator/simulator." >&2
    echo "Install Flutter 3.38.7 (https://docs.flutter.dev/get-started/install/macos) and retry." >&2
    exit 1
  fi

  ensure_env

  # Launch an emulator if no mobile device/emulator/simulator is currently running.
  if ! flutter devices --machine 2>/dev/null | grep -Eq '"targetPlatform":\s*"(android|ios)'; then
    local target_emulator="${EMULATOR:-}"
    if [ -z "${target_emulator}" ]; then
      target_emulator="$(flutter emulators 2>/dev/null | awk -F '•' 'NF >= 2 { gsub(/^[ \t]+|[ \t]+$/, "", $1); if ($1 != "Id") { print $1; exit } }')"
    fi

    if [ -n "${target_emulator}" ]; then
      echo "Launching emulator '${target_emulator}' ..."
      flutter emulators --launch "${target_emulator}"
      echo "Waiting for emulator to appear in 'flutter devices' ..."
      for _ in $(seq 1 30); do
        if flutter devices --machine 2>/dev/null | grep -Eq '"targetPlatform":\s*"(android|ios)'; then
          break
        fi
        sleep 2
      done
    else
      echo "No running device or configured emulator found." >&2
      echo "Create an Android AVD in Android Studio, or open the iOS Simulator ('open -a Simulator'), then re-run 'make dev'." >&2
      exit 1
    fi
  fi

  flutter pub get
  exec flutter run --dart-define-from-file=.env.json
}

case "$(uname -s)" in
  Linux)
    run_linux
    ;;
  Darwin)
    run_macos
    ;;
  *)
    echo "Unsupported OS '$(uname -s)'. Run 'flutter run --dart-define-from-file=.env.json' manually." >&2
    exit 1
    ;;
esac
