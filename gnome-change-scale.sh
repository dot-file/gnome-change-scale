#!/usr/bin/env bash

print_help() {
	printf "This script alters GNOME scaling. It takes two arguments: monitor name and an integer indicating by how many steps in the range of possible values the scale should be altered.\nFor example:\n - increase scaling on DP-1 by one step:\n   $0 DP-2 +1\n - decrease scaling on eDP-1 by two steps:\n   $0 eDP-1 -2\n"
}

if [[ $1 = --help ]]; then
	print_help
	exit 0
fi

if (($# != 2)); then
	echo "Not enough or too many arguments." >&2
	print_help
	exit 1
fi

monitor=$1
delta=$2

re='^[+-]?[0-9]+$'
if ! [[ $delta =~ $re ]] ; then
   echo "error: Argument is not a number" >&2
   exit 1
fi

current_scale=$(gdctl show -p | sed -n "/Logical monitors/,/$monitor/p" | sed -n 's/^.*Scale: //p' | tail -1)

scales_str=$(gdctl show -p | sed -n "/$monitor/,$ p" | sed -n 's/^.*Supported scales: //p')
scales_str_clean=$(echo $scales_str | sed -e 's/[][,]//g')
scales=(${scales_str_clean})

scales_length=${#scales[@]}

index=-1
for i in "${!scales[@]}"; do
	if [[ "${scales[$i]}" = "${current_scale}" ]]; then
		index=$i
	fi
done

if ((index == -1)); then
	echo "error: Can't get the index of the current scale in possible scales array" >&2
	exit 1
fi

((index += delta))

if ((index < 0)); then
	index=0
fi

if ((index >= scales_length)); then
	index=$((scales_length - 1))
fi

new_scale=${scales[$index]}

if [[ $new_scale = $current_scale ]]; then
	echo "The current scale is at the boundary of the range of possible values. Not doing anything."
	exit 0
fi

echo "Changing from $current_scale to $new_scale."
gdctl set --logical-monitor --primary --monitor $monitor -s $new_scale
