#!/bin/bash
set -euo pipefail

for lib in "${ROOT_DIR}"/lib/*.sh; do
  source "$lib"
done

validate_object dotfiles

repo=$(jq -er '.dotfiles.repo' "$MANIFEST")
target="${HOME}/.dotfiles"
setup_script="${target}/setup.sh"

setup_dotfiles() {
  [[ -d "$target" ]] && backup_dir "$target"

  git clone -- "$repo" "$target"
  (cd "$target" && bash "$setup_script")
}

print_header "The script is about to clone the following GitHub repository:"
printf '* %s%s%s\n' "$GREEN" "${repo%.git}" "$RESET"
printf '\nAfter that, the dotfiles setup script (%s) will be executed.\n' "$setup_script"

read -rp $'\nContinue? [Y/n] ' ans
if [[ "${ans:-y}" =~ ^[Yy]$ ]]; then
  setup_dotfiles
else
  echo "Cancelled."
  exit 0
fi

echo "Done!"
