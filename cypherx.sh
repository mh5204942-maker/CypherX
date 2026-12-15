#!/bin/bash
Red='\033[0;31m'
Green='\033[0;32m'
Blue='\033[1;94m'
Yellow='\033[0;33m'
Cyan='\033[0;36m'
Bold='\033[1m'
Nc='\033[0m'

show_banner() {
	clear
	echo -e "${Cyan}${Bold}"
	cat << 'EOF'

   ______            __             _  __
  / ____/_  ______  / /_  ___  ____| |/ /
 / /   / / / / __ \/ __ \/ _ \/ ___/   / 
/ /___/ /_/ / /_/ / / / /  __/ /  /   |  
\____/\__, / .___/_/ /_/\___/_/  /_/|_|  
     /____/_/                
EOF
	echo -e "${Yellow}==========================================================${Nc}"
	echo -e "${Nc}${Bold} [ Encryption | Steganography | Hash & Entropy ]${Nc}"
	echo -e "${Yellow}==========================================================${Nc}"
}

dependencies_cheack() {

	missing=""

	for tool in openssl sha256sum md5sum xxd dd awk grep; do
		if ! command -v "$tool" >/dev/null 2>&1; then
			missing="$missing $tool"
		fi
	done

	if  [ -n "$missing" ]; then
		echo -e "${Red}[*] Some tools are missing: ${Yellow}$missing${Nc}"
		echo -e "${Red} Some featurs or options will not work until you install them.So please install them: ${Green}Thank You.${Nc}"
	else
		echo -e "${Green}[**] All the libraries and tools were found.${Nc}"
		echo -e "${Blue} Running....................${Nc}"
		sleep 2
	fi
}
dependencies_cheack

while true; do

	show_banner
	echo -e "${Cyan} Your current diractory is: [$(pwd)]${Nc}"
	echo "-----------------------------------------------------"
	echo -e "${Red}Currently working on these cases.....${Nc}"
	echo -e "1)option 1"
	echo -e "2)option 2"
	echo -e "3)option 3"
	echo -e "4)option 4"
	echo -e "5)option 5"
	echo -e "6)option 6"
	echo -e "7)option 7"
	echo -e "0)option 0"

echo "----------------------------------------------"

read -rp "Chose option between [0-7]: " choice

echo "----------------------------------------------"

case "$choice" in

	1)
		echo "Working...."
		sleep 2
	;;


	2)
		echo "Working....."
		sleep 2
	;;

	3)
		echo "Working......"
		sleep 2
	;;

	4)
		echo "working....."
		sleep 2
	;;

	5)
		echo "Working....."
		sleep 2
	;;

	6)
		echo "Working......"
		sleep 2
	;;

	7)
		echo "Working....."
		sleep 2
	;;

	0)
		echo "==============================================="
		echo -e "${Yellow}[*]Exitting..............${Nc}"
		echo "==============================================="
		sleep 2
		exit 0
	;;
esac
done
