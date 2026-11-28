#!/bin/bash

# Putanja do foldera gde držiš pozadine
DIR="$HOME/Pictures/pozadine "

# Provera da li folder postoji, ako ne postoji traži u glavnom Pictures
if [ ! -d "$DIR" ]; then
    DIR="$HOME/Pictures/pozadine"
fi

# Pronalaženje svih slika (jpg, png, jpeg) i biranje jedne nasumične
PICS=$(find "$DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \))
RANDOM_PIC=$(echo "$PICS" | shuf -n 1)

# Slanje izabrane slike awww daemonu
if [ -n "$RANDOM_PIC" ]; then
    awww img "$RANDOM_PIC"
else
    notify-send "Greška" "Nijedna slika nije pronađena u $DIR"
fi

# Slanje slike sa animacijom kruga iz centra
awww img "$RANDOM_PIC" --transition-type grow --transition-pos center --transition-duration 2 --transition-fps 60
