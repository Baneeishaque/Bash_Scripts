#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/utils.bash"

# shellcheck source=aptInstallHelper.bash
source "$SCRIPT_DIR/$SCRIPT_APT_INSTALL_HELPER"
validate_platform_support "$TOOL_APT"

sudo apt update
