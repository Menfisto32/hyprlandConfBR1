#!/bin/bash
# -----------------------------------------------------
# Rofi birač pozadina za Hyprland (hyprpaper)
# Fix za 'eDP-1 has no target'
# -----------------------------------------------------

WALL_DIR="$HOME/Pictures/walls"
THEME="$HOME/.config/rofi/launchers/wallpaper.rasi"
CONF="$HOME/.config/hypr/hyprpaper.conf"
CACHE_DIR="$HOME/.cache/wallpaper"
THUMBS="$HOME/.cache/wallpaper-thumbs"

notify() {
    command -v notify-send >/dev/null 2>&1 && notify-send -a "Wallpaper" "$@"
}

set_wallpaper() {
    local img="$1"

    if [ ! -f "$img" ]; then
        notify "Greška" "Fajl ne postoji: $img"
        return 1
    fi

    # 1. Priprema keš fajla sa očuvanom ekstenzijom
    local ext="${img##*.}"
    mkdir -p "$CACHE_DIR"
    rm -f "$CACHE_DIR/current_wallpaper".*
    local target="$CACHE_DIR/current_wallpaper.${ext}"

    cp -f "$img" "$target"

    # 2. Detekcija aktivnih monitora (eDP-1, DP-1...)
    local monitors
    monitors=$(hyprctl monitors | grep "^Monitor" | awk '{print $2}')

    # Ako detekcija vrati prazno, podrazumevani je eDP-1
    if [ -z "$monitors" ]; then
        monitors="eDP-1"
    fi

    # 3. Upisivanje eksplicitnih pravila za svaki monitor u hyprpaper.conf
    mkdir -p "$(dirname "$CONF")"
    {
        echo "preload = $target"
        for mon in $monitors; do
            echo "wallpaper = $mon,$target"
        done
        echo "splash = false"
    } > "$CONF"

    # 4. Postavljanje u letu ili pokretanje procesa
    if pgrep -x hyprpaper >/dev/null 2>&1; then
        hyprctl hyprpaper preload "$target" >/dev/null 2>&1
        for mon in $monitors; do
            hyprctl hyprpaper wallpaper "$mon,$target" >/dev/null 2>&1
        done
        hyprctl hyprpaper unload unused >/dev/null 2>&1
    else
        nohup hyprpaper >/dev/null 2>&1 &
        disown
    fi

    notify "Pozadina promenjena" "${img##*/}"
}

# Generisanje thumbnail-a za Rofi
thumb_for() {
    local f="$1" key t im

    if command -v magick >/dev/null 2>&1; then
        im="magick"
    elif command -v convert >/dev/null 2>&1; then
        im="convert"
    else
        printf '%s' "$f"
        return
    fi

    key=$(printf '%s' "$f" | md5sum | cut -d' ' -f1)
    t="$THUMBS/$key.png"
    mkdir -p "$THUMBS"

    if [ ! -f "$t" ] || [ "$f" -nt "$t" ]; then
        $im "${f}[0]" -thumbnail 600x340^ -gravity center -extent 600x340 "$t" 2>/dev/null \
            || { printf '%s' "$f"; return; }
    fi
    printf '%s' "$t"
}

# Glavni deo skripte
if [ -n "${1:-}" ] && [ -f "$1" ]; then
    set_wallpaper "$(realpath "$1")"
    exit $?
fi

mapfile -d '' FILES < <(find "$WALL_DIR" -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.jxl' \) \
    -print0 | sort -z)

if [ "${#FILES[@]}" -eq 0 ]; then
    notify "Nema slika" "Slike nisu pronađene u: $WALL_DIR"
    exit 1
fi

if [ "${1:-}" = "random" ]; then
    set_wallpaper "${FILES[RANDOM % ${#FILES[@]}]}"
    exit $?
fi

ROFI_CMD=(rofi -dmenu -i -show-icons -format i -p "Wallpaper")
if [ -f "$THEME" ]; then
    ROFI_CMD+=(-theme "$THEME")
fi

idx=$(
    for i in "${!FILES[@]}"; do
        f="${FILES[$i]}"
        rel_path="${f#$WALL_DIR/}"
        rel_path="${rel_path%.*}"
        display_name=$(echo "$rel_path" | sed 's/\// \/ /g')
        printf '%s\0icon\x1f%s\n' "$display_name" "$(thumb_for "$f")"
    done | "${ROFI_CMD[@]}"
)

if [ -n "$idx" ] && [[ "$idx" =~ ^[0-9]+$ ]]; then
    set_wallpaper "${FILES[$idx]}"
fi
