[[ -n "${_LIB_BACKUP_LOADED:-}" ]] && return || _LIB_BACKUP_LOADED=1

backup_dir() {
  local backups="${1%/}-backup"
  local timestamp=$(date +%Y%m%d-%H%M%S)

  mkdir -p -- "$backups"
  mv -- "$1" "${backups}/${timestamp}"
}
