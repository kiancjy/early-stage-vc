#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="early-stage-vc"
REPO="kiancjy/early-stage-vc"
INSTALL_DIR="${HOME}/.agents/skills/${SKILL_NAME}"

echo "Installing ${SKILL_NAME} into ${INSTALL_DIR}..."

mkdir -p "${INSTALL_DIR}"

curl -fsSL "https://github.com/${REPO}/archive/main.tar.gz" \
  | tar xz -C "${INSTALL_DIR}" --strip-components=1

echo ""
echo "✓ Installed."
echo ""
echo "Try it: open Craft Agent or Claude Code and type"
echo ""
echo "    /${SKILL_NAME}"
echo ""
