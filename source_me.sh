
linktohere () {
  local target="${1%/}"
  local name="${target##*/}"
  echo $name >> ./setup_config/names.txt
  echo $target >> ./setup_config/target_path.txt
  sudo mv "$target" .
  sudo ln -s "$PWD/$name" "$target"
}

install_configs () {
  mapfile -t name < ./setup_config/names.txt
  mapfile -t target < ./setup_config/target_path.txt

  for ((i = 0; i < ${#name[@]}; i++)); do
    sudo ln -sf "$PWD/${name[i]}" "${target[i]}"
    echo "creating symlink: '${target[i]}' -> '$PWD/${name[i]}'"
  done
}
