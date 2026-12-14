#!/usr/bin/env bash
cd $HOME/.config/wallpapers/lockScreen/ || exit 1          # your wallpapers directory
shopt -s nullglob nocaseglob extglob

images=(*.@(png|jpg|jpeg|webp|gif|bmp))
(( ${#images[@]} )) || exit 1

current=$(basename -- "$(readlink wallpaper)")
next=${images[0]}

for i in "${!images[@]}"; do
    if [[ ${images[i]} == "$current" ]]; then
        next=${images[(i + 1) % ${#images[@]}]}
        break
    fi
done

ln -sfn -- "$next" wallpaper       # move the pointer
