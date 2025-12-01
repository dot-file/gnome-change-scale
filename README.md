# gnome-change-scale
A simple bash script to change screen scaling on GNOME 47+. Uses gdctl under the hood.

Please note that using this script with multiple monitors has not been tested.
Also, for some weird reason the scaling gets reset after reboot, even though the new value is set system-wide and is displayed, for example, in GNOME settings.

## Usage

`gnome-change-scale <MONITOR_NAME> <STEPS_INTEGER>`

The script was primarily developed to be used in keybinds like Alt+Up and Alt+Down, so instead of precise scaling value the second argument indicates how many steps in the range of possible scales the current scale should be changed.
If the range of possible scales is `[1.0, 1.25, 1.5, 1.75, 2.0]` and the current value is `1.5`, `gnome-change-scale <MONITOR_NAME> +2` will change it to `2.0` and `gnome-change-scale <MONITOR_NAME> -2` will change it to `1.0` respectively.
