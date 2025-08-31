#!/usr/bin/env bash
clear

roda=("|" "/" "-" "\\")

echo -en "\033[?25l"

trap 'echo -en "\033[?25h"; exit' SIGINT

while true; do
	for (( i=0; $i<${#roda[@]}; i++ )); do
		giro=$(echo -e -n "${roda[$i]}")
		echo -en "\033[H"
		echo -e " ____"
		echo -e "/    \\__"
		echo -e "l$giro --- $giro|"
		sleep 0.05
		clear
	done
done

