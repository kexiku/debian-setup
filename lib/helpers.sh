[[ -n "${_LIB_HELPERS_LOADED:-}" ]] && return || _LIB_HELPERS_LOADED=1

source "${ROOT_DIR}/lib/config.sh"

backup_dir() {
  local backups="${1%/}-backup"
  local timestamp=$(date +%Y%m%d-%H%M%S)

  mkdir -p -- "$backups"
  mv -- "$1" "${backups}/${timestamp}"
}

welcome() {
  printf '=== %s%s%s ===\n\n' "$BOLD_RED" "Debian Setup" "$RESET"
}

header() {
  printf '\n%s%s%s\n' "$BOLD" "$1" "$RESET"
}

finished() {
  printf 'Done!\n'
}

error() {
  printf '%s%s%s\n' "$BOLD_RED" "$1" "$RESET" >&2
}
