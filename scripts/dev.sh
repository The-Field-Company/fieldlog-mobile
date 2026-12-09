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

# Print the device ID of a running mobile device (android/ios).
# When an argument is given, only match a device whose id or emulatorId matches it.
find_mobile_device() {
  local wanted="${1:-}"
  local json
  json="$(flutter devices --machine 2>/dev/null || true)"
  [ -n "${json}" ] || return 1

  if command -v python3 >/dev/null 2>&1; then
    printf '%s' "${json}" | python3 -c '
import json, sys

wanted = sys.argv[1]
try:
    devices = json.loads(sys.stdin.read())
except Exception:
    sys.exit(1)

mobile = [
    d for d in devices
    if str(d.get("targetPlatform", "")).startswith(("android", "ios"))
]

if wanted:
    for d in mobile:
        if d.get("id") == wanted or d.get("emulatorId") == wanted:
            print(d["id"])
            sys.exit(0)
        if wanted == "apple_ios_simulator" and d.get("emulator") and str(d.get("targetPlatform", "")).startswith("ios"):
            print(d["id"])
            sys.exit(0)
    sys.exit(1)

if mobile:
    print(mobile[0]["id"])
    sys.exit(0)

sys.exit(1)
' "${wanted}"
    return $?
  fi

  # Fallback without python3: POSIX-compatible check for any android/ios device.
  if printf '%s\n' "${json}" | grep -Eq '"targetPlatform":[[:space:]]*"(android|ios)'; then
    return 0
  fi
  return 1
}

wait_for_android_boot() {
  local device_id="$1"
  # Only wait for Android emulators when adb is available.
  case "${device_id}" in
    emulator-*)
      if command -v adb >/dev/null 2>&1; then
        echo "Waiting for Android emulator '${device_id}' to finish booting ..."
        for _ in $(seq 1 30); do
          if [ "$(adb -s "${device_id}" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; then
            return 0
          fi
          sleep 2
        done
        echo "Error: Android emulator '${device_id}' did not finish booting within 60s." >&2
        exit 1
      fi
      ;;
  esac
}

run_macos() {
  if ! command -v flutter >/dev/null 2>&1; then
    echo "Error: 'flutter' not found in PATH." >&2
    echo "Docker on macOS cannot run the KVM Android emulator, so 'make dev' uses your native emulator/simulator." >&2
    echo "Install Flutter 3.38.7 (https://docs.flutter.dev/get-started/install/macos) and retry." >&2
    exit 1
  fi

  ensure_env

  local wanted_emulator="${EMULATOR:-}"
  local device_id=""

  if [ -n "${wanted_emulator}" ]; then
    # Honor explicit EMULATOR even if another mobile device is already connected.
    device_id="$(find_mobile_device "${wanted_emulator}" || true)"
    if [ -z "${device_id}" ]; then
      echo "Launching emulator '${wanted_emulator}' ..."
      flutter emulators --launch "${wanted_emulator}"
      echo "Waiting for emulator '${wanted_emulator}' to appear in 'flutter devices' ..."
      for _ in $(seq 1 30); do
        device_id="$(find_mobile_device "${wanted_emulator}" || true)"
        if [ -n "${device_id}" ]; then
          break
        fi
        sleep 2
      done
      if [ -z "${device_id}" ]; then
        echo "Error: Emulator '${wanted_emulator}' did not appear in 'flutter devices' within 60s." >&2
        exit 1
      fi
    fi
  else
    # Reuse any already-connected mobile device/emulator, otherwise launch the first available emulator.
    if ! device_id="$(find_mobile_device)"; then
      local target_emulator
      target_emulator="$(flutter emulators 2>/dev/null | awk -F '•' 'NF >= 2 { gsub(/^[ \t]+|[ \t]+$/, "", $1); if ($1 != "Id") { print $1; exit } }')"
      if [ -z "${target_emulator}" ]; then
        echo "No running device or configured emulator found." >&2
        echo "Create an Android AVD in Android Studio, or open the iOS Simulator ('open -a Simulator'), then re-run 'make dev'." >&2
        exit 1
      fi

      echo "Launching emulator '${target_emulator}' ..."
      flutter emulators --launch "${target_emulator}"
      echo "Waiting for emulator '${target_emulator}' to appear in 'flutter devices' ..."
      for _ in $(seq 1 30); do
        if device_id="$(find_mobile_device "${target_emulator}")" || device_id="$(find_mobile_device)"; then
          break
        fi
        sleep 2
      done
      if [ -z "${device_id}" ] && ! find_mobile_device >/dev/null 2>&1; then
        echo "Error: Emulator '${target_emulator}' did not appear in 'flutter devices' within 60s." >&2
        exit 1
      fi
    fi
  fi

  if [ -n "${device_id}" ]; then
    wait_for_android_boot "${device_id}"
  fi

  flutter pub get
  if [ -n "${device_id}" ]; then
    exec flutter run --dart-define-from-file=.env.json -d "${device_id}"
  else
    exec flutter run --dart-define-from-file=.env.json
  fi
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
