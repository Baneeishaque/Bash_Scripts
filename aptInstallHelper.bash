#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=utils.bash
source "$SCRIPT_DIR/utils.bash"

# Usage: validate_platform_support <tool>
validate_platform_support() {

    local tool="$1"

    if is_macos; then

        todo_msg "Install $tool on macOS (use brew or manual download)."

    elif is_windows; then

        todo_msg "Install $tool on Windows (use official installer)."

    elif is_linux; then

        if ! is_apt_based; then

            todo_msg "Install $tool on non-apt Linux (use manual download or other package manager)."
        fi
        return 0

    else

        require_echo
        echo "Unsupported OS."
        exit 1

    fi
}

# Function to install packages using apt
# Args:
#   $1: Package name(s) to install (space-separated)
#   $2: (Optional) If "true", skips the initial platform check and message (Default: false)
# Returns:
#   0: Installation successful
#   1: Installation failed
aptInstall() {

    local skip_check="${2:-false}"

    require_echo
    if [ -z "$1" ]; then

        echo "Error: No package name(s) provided."
        return 1

    fi

    local SCRIPT_DIR
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    # shellcheck source=utils.bash
    source "$SCRIPT_DIR/utils.bash"

    if [[ "$skip_check" != "true" ]]; then
        validate_platform_support "$1"
    fi

    require_bash
    bash "$SCRIPT_DIR/$SCRIPT_UPDATE_PACKAGE_INDEX"

    require_apt
    require_sudo
    echo "Installing package(s): $1"

    # shellcheck disable=SC2086
    if sudo apt install -y $1; then

        echo "Package(s) $1 installed successfully."
        return 0

    else

        echo "Error: Failed to install package(s) $1"
        return 1
    fi
}
