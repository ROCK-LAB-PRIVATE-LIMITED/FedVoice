#!/usr/bin/env bash
set -euo pipefail
umask 077

# A function keeps the bootstrap from running before a piped download finishes.
main() {
    local repo=https://github.com/ROCK-LAB-PRIVATE-LIMITED/FedVoice.git
    local destination=${FEDVOICE_INSTALL_DIR:-${XDG_DATA_HOME:-"$HOME/.local/share"}/fedvoice/source}
    if [[ -e "$destination" ]]; then
        printf 'Install folder already exists: %s\nRun its install.sh to resume, or set FEDVOICE_INSTALL_DIR to a new folder.\n' "$destination" >&2
        return 1
    fi
    mkdir -p -- "$(dirname -- "$destination")"
    git clone --depth 1 --branch main -- "$repo" "$destination"
    exec bash "$destination/install.sh" "$@"
}

main "$@"
