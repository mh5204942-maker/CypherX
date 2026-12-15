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
	echo -e "${Nc}${Bold} [ Encryption | Steganography | Hash & Entropy ]${Nc}"
	echo -e "${Yellow}=================================================${Nc}"
}
show_banner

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
