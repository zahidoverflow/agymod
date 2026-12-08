#!/usr/bin/env bash
# agymod installer - Userspace one-liner installer (no sudo required)
set -euo pipefail

REPO_RAW_URL="https://raw.githubusercontent.com/zahidoverflow/agymod/main/agymod"
INSTALL_DIR="${AGYMOD_INSTALL_DIR:-${HOME}/.local/bin}"
TARGET_PATH="${INSTALL_DIR}/agymod"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}[agymod] Installing to ${TARGET_PATH}...${NC}"

if ! command -v curl >/dev/null 2>&1; then
  echo -e "${RED}[ERR] 'curl' is required to install agymod.${NC}" >&2
  exit 1
fi

mkdir -p "$INSTALL_DIR"

TMP_FILE="$(mktemp "${INSTALL_DIR}/.agymod.tmp.XXXXXX")"
trap 'rm -f "$TMP_FILE"' EXIT

if ! curl -fsSL --proto '=https' --tlsv1.2 "$REPO_RAW_URL" -o "$TMP_FILE" || [ ! -s "$TMP_FILE" ]; then
  echo -e "${RED}[ERR] Failed to download agymod from ${REPO_RAW_URL}${NC}" >&2
  exit 1
fi

# Verify downloaded file is a valid bash script before installing
if ! head -n 1 "$TMP_FILE" | grep -q '^#!/bin/bash' || ! bash -n "$TMP_FILE" 2>/dev/null; then
  echo -e "${RED}[ERR] Downloaded file failed syntax verification. Aborting.${NC}" >&2
  exit 1
fi

chmod 755 "$TMP_FILE"
mv "$TMP_FILE" "$TARGET_PATH"

echo -e "${GREEN}[OK] Installed agymod to ${TARGET_PATH}${NC}"

# Warn if INSTALL_DIR is not in PATH
case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) ;;
  *)
    echo ""
    echo -e "${YELLOW}[!] ${INSTALL_DIR} is not in your PATH.${NC}"
    echo "Add it to your shell config (~/.bashrc, ~/.zshrc, or fish config):"
    echo -e "  ${CYAN}export PATH=\"${INSTALL_DIR}:\$PATH\"${NC}"
    ;;
esac

echo ""
echo -e "Run ${GREEN}agymod --accounts${NC} or ${GREEN}agymod --help${NC} to get started."
