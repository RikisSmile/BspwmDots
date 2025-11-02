#!/bin/bash
COLORS_CONF_FILE="/home/raima/.config/kitty/colors.conf"
CSS_FILE="/home/raima/.cache/wal/colors.css"
BASH_FILE="/home/raima/.config/bspwm/themes/My/theme.bash"
POLYBAR_FILE="/home/raima/.config/bspwm/themes/My/polybar/colors.ini"

# Define the path to the nitrogen configuration file
NITROGEN_CFG="/home/raima/.config/nitrogen/bg-saved.cfg"

# Extract the wallpaper path from the :0.0 section
wallpaper=$(grep -A 1 "^\[:0.0\]" "$NITROGEN_CFG" | grep "file=" | cut -d'=' -f2)

# Check if the wallpaper path is found
if [[ -n "$wallpaper" ]]; then
    echo "Wallpaper found: $wallpaper"

    # Optionally, set the wallpaper using wal if needed
    wal -i "$wallpaper"
else
    echo "No wallpaper found in the :0.0 section of the configuration."
fi

# Read the color values from the CSS file
background=$(grep -oP '(?<=--background: ).*?(?=;)' "$CSS_FILE")
foreground=$(grep -oP '(?<=--foreground: ).*?(?=;)' "$CSS_FILE")
color0=$(grep -oP '(?<=--color0: ).*?(?=;)' "$CSS_FILE")
color1=$(grep -oP '(?<=--color1: ).*?(?=;)' "$CSS_FILE")
color2=$(grep -oP '(?<=--color2: ).*?(?=;)' "$CSS_FILE")
color3=$(grep -oP '(?<=--color3: ).*?(?=;)' "$CSS_FILE")
color4=$(grep -oP '(?<=--color4: ).*?(?=;)' "$CSS_FILE")
color5=$(grep -oP '(?<=--color5: ).*?(?=;)' "$CSS_FILE")
color6=$(grep -oP '(?<=--color6: ).*?(?=;)' "$CSS_FILE")
color7=$(grep -oP '(?<=--color7: ).*?(?=;)' "$CSS_FILE")
color8=$(grep -oP '(?<=--color8: ).*?(?=;)' "$CSS_FILE")
color9=$(grep -oP '(?<=--color9: ).*?(?=;)' "$CSS_FILE")
color10=$(grep -oP '(?<=--color10: ).*?(?=;)' "$CSS_FILE")
color11=$(grep -oP '(?<=--color11: ).*?(?=;)' "$CSS_FILE")
color12=$(grep -oP '(?<=--color12: ).*?(?=;)' "$CSS_FILE")
color13=$(grep -oP '(?<=--color13: ).*?(?=;)' "$CSS_FILE")
color14=$(grep -oP '(?<=--color14: ).*?(?=;)' "$CSS_FILE")
color15=$(grep -oP '(?<=--color15: ).*?(?=;)' "$CSS_FILE")

echo $background

# Update Kitty colors.conf
sed -i "s/^background .*/background $background/" "$COLORS_CONF_FILE"
sed -i "s/^foreground .*/foreground $foreground/" "$COLORS_CONF_FILE"
sed -i "s/^color0 .*/color0 $color0/" "$COLORS_CONF_FILE"
sed -i "s/^color8 .*/color8 $color8/" "$COLORS_CONF_FILE"
sed -i "s/^color1 .*/color1 $color1/" "$COLORS_CONF_FILE"
sed -i "s/^color9 .*/color9 $color9/" "$COLORS_CONF_FILE"
sed -i "s/^color2 .*/color2 $color2/" "$COLORS_CONF_FILE"
sed -i "s/^color10 .*/color10 $color10/" "$COLORS_CONF_FILE"
sed -i "s/^color3 .*/color3 $color3/" "$COLORS_CONF_FILE"
sed -i "s/^color11 .*/color11 $color11/" "$COLORS_CONF_FILE"
sed -i "s/^color4 .*/color4 $color4/" "$COLORS_CONF_FILE"
sed -i "s/^color12 .*/color12 $color12/" "$COLORS_CONF_FILE"
sed -i "s/^color5 .*/color5 $color5/" "$COLORS_CONF_FILE"
sed -i "s/^color13 .*/color13 $color13/" "$COLORS_CONF_FILE"
sed -i "s/^color6 .*/color6 $color6/" "$COLORS_CONF_FILE"
sed -i "s/^color14 .*/color14 $color14/" "$COLORS_CONF_FILE"
sed -i "s/^color7 .*/color7 $color7/" "$COLORS_CONF_FILE"
sed -i "s/^color15 .*/color15 $color15/" "$COLORS_CONF_FILE"
echo "Colors written to $COLORS_CONF_FILE"




# Replace colors in the My cat theme.bash file
sed -i "s/^background='#.*'/background='$background'/" "$BASH_FILE"
sed -i "s/^foreground='#.*'/foreground='$foreground'/" "$BASH_FILE"
sed -i "s/^color0='#.*'/color0='$color0'/" "$BASH_FILE"
sed -i "s/^color1='#.*'/color1='$color1'/" "$BASH_FILE"
sed -i "s/^color2='#.*'/color2='$color2'/" "$BASH_FILE"
sed -i "s/^color3='#.*'/color3='$color3'/" "$BASH_FILE"
sed -i "s/^color4='#.*'/color4='$color4'/" "$BASH_FILE"
sed -i "s/^color5='#.*'/color5='$color5'/" "$BASH_FILE"
sed -i "s/^color6='#.*'/color6='$color6'/" "$BASH_FILE"
sed -i "s/^color7='#.*'/color7='$color7'/" "$BASH_FILE"
sed -i "s/^color8='#.*'/color8='$color8'/" "$BASH_FILE"
sed -i "s/^color9='#.*'/color9='$color9'/" "$BASH_FILE"
sed -i "s/^color10='#.*'/color10='$color10'/" "$BASH_FILE"
sed -i "s/^color11='#.*'/color11='$color11'/" "$BASH_FILE"
sed -i "s/^color12='#.*'/color12='$color12'/" "$BASH_FILE"
sed -i "s/^color13='#.*'/color13='$color13'/" "$BASH_FILE"
sed -i "s/^color14='#.*'/color14='$color14'/" "$BASH_FILE"
sed -i "s/^color15='#.*'/color15='$color15'/" "$BASH_FILE"

echo "Theme colors updated successfully!"


# Replace colors in the polybar colors.ini file
sed -i "s/^BACKGROUND = .*/BACKGROUND = $background/" "$POLYBAR_FILE"
sed -i "s/^FOREGROUND = .*/FOREGROUND = $foreground/" "$POLYBAR_FILE"
sed -i "s/^BLACK = .*/BLACK = $color0/" "$POLYBAR_FILE"
sed -i "s/^RED = .*/RED = $color1/" "$POLYBAR_FILE"
sed -i "s/^GREEN = .*/GREEN = $color2/" "$POLYBAR_FILE"
sed -i "s/^YELLOW = .*/YELLOW = $color3/" "$POLYBAR_FILE"
sed -i "s/^BLUE = .*/BLUE = $color4/" "$POLYBAR_FILE"
sed -i "s/^MAGENTA = .*/MAGENTA = $color5/" "$POLYBAR_FILE"
sed -i "s/^CYAN = .*/CYAN = $color6/" "$POLYBAR_FILE"
sed -i "s/^WHITE = .*/WHITE = $color7/" "$POLYBAR_FILE"
sed -i "s/^ALTBLACK = .*/ALTBLACK = $color8/" "$POLYBAR_FILE"
sed -i "s/^ALTRED = .*/ALTRED = $color9/" "$POLYBAR_FILE"
sed -i "s/^ALTCYAN = .*/ALTCYAN = $color10/" "$POLYBAR_FILE"
sed -i "s/^ALTGREEN = .*/ALTGREEN = $color11/" "$POLYBAR_FILE"
sed -i "s/^ALTYELLOW = .*/ALTYELLOW = $color12/" "$POLYBAR_FILE"
sed -i "s/^ALTBLUE = .*/ALTBLUE = $color13/" "$POLYBAR_FILE"
sed -i "s/^ALTMAGENTA = .*/ALTMAGENTA = $color14/" "$POLYBAR_FILE"
sed -i "s/^ALTWHITE = .*/ALTWHITE = $color15/" "$POLYBAR_FILE"

echo "Polybar theme colors updated successfully!"

pkill polybar

bash /home/raima/.config/bspwm/themes/My/polybar/launch.sh


