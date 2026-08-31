#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="$HOME/.local/bin"
RAW_URL="https://raw.githubusercontent.com/offby1n/SpeedTest/main/speedtest"

if ! command -v python3 >/dev/null 2>&1; then
    echo "Error: python3 is not installed. Install it first, then re-run." >&2
    exit 1
fi

mkdir -p "$INSTALL_DIR"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/speedtest" ]; then
    cp "$SCRIPT_DIR/speedtest" "$INSTALL_DIR/speedtest"
    echo "Installed from local copy."
else
    echo "Downloading speedtest..."
    if ! curl -fsSL "$RAW_URL" -o "$INSTALL_DIR/speedtest"; then
        echo "Error: download failed. Check your connection or the repo URL." >&2
        exit 1
    fi
fi

chmod +x "$INSTALL_DIR/speedtest"

case ":$PATH:" in
    *":$INSTALL_DIR:"*)
        ;;
    *)
        SHELL_RC="$HOME/.bashrc"
        [ -n "${ZSH_VERSION:-}" ] && SHELL_RC="$HOME/.zshrc"
        [ "$(basename "${SHELL:-}")" = "zsh" ] && SHELL_RC="$HOME/.zshrc"
        if ! grep -q 'HOME/.local/bin' "$SHELL_RC" 2>/dev/null; then
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$SHELL_RC"
            echo "Added $INSTALL_DIR to PATH in $SHELL_RC"
        fi
        echo "Run 'source $SHELL_RC' or open a new terminal, then use: speedtest"
        ;;
esac

echo ""
echo "SpeedTest installed. Run 'speedtest -h' to get started."