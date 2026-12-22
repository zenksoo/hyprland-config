install_deps () {
  sudo pacman -S --needed \
    hyprland hyprpaper hyprlock hypridle \
    xdg-desktop-portal-hyprland xorg-xwayland \
    pipewire pipewire-pulse wireplumber polkit-kde-agent \
    waybar wlogout rofi kitty nvim \
    satty grim slurp wl-clipboard btop playerctl \
    neovim lsd yazi dolphin qt6ct \
    git nodejs ripgrep fd fzf tree-sitter \
    mako libnotify sound-theme-freedesktop pipewire-audio
}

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
