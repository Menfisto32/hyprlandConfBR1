-- Rofi meni (Apps / Run / Files / Windows)
hl.bind(mainMod .. " + d", hl.dsp.exec_cmd("rofi -show drun -replace -i -theme ~/.config/rofi/launchers/type-1/style-6.rasi"))

-- Odmah otvori samo "Run" (upisivanje komandi)
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show run -replace -i -theme ~/.config/rofi/launchers/type-1/style-6.rasi"))

hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/.config/scripts/wallpaper.sh"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("~/.config/scripts/wallpaper.sh random"))