#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=utils.bash
source "$SCRIPT_DIR/utils.bash"

require_echo
if is_installed "$TOOL_GH"; then

    echo "GitHub CLI ($TOOL_GH) is already installed."

else
    # shellcheck source=aptInstallHelper.bash
    source "$SCRIPT_DIR/$SCRIPT_APT_INSTALL_HELPER"
    # Validates platform support and dispatches installation instructions if necessary.
    # Exits early if the OS/distro is not supported for automated installation.
    validate_platform_support "$TOOL_GH"

    require_curl
    require_sudo
    require_dd
    require_chmod
    require_dpkg
    require_tee
    require_bash

    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    # Note: No manual update call here. aptInstall (below) handles the update.

    aptInstall "$TOOL_GH" "true"
fi
