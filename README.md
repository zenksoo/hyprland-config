Hyprland Config

This repository contains a simple Hyprland desktop setup with:

    Hyprland window manager
    Waybar status bar
    SwayNC notification center
    Rofi app launcher
    Hyprlock lock screen
    Matching Neovim and Zsh config files

Install

    Clone this repo.
    source ./source_me.sh file this bash script give you two helpfull function
    `install_configs`: read the `./setup_config/names.txt` and `./setup_config/target_path.txt`
that contain the current configuration folders an files each on in single line
the function reading them as list and loop throw them and then create symlink
    
    `linktohere`: this functino accept path to config that you need to add them and it move the to this ropo and create symlik for it
    
    `install_deps`: this function install all dependencies that you need to run hyprland and his configuration on your computer
      Note: hyprpaper, hyprlock, hypridle are in the official extra repo (not AUR) as of 2025+, so plain pacman works. If for any reason they're not found, fall back to yay -S hyprpaper hyprlock hypridle.


