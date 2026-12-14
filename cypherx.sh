#!/bin/bash
Red='\033[0;31m'
Green='\033[0;32m'
Yellow='\033[0;33m'
Cyan='\033[0;36m'
Bold='\033[1m'
Nc='\033[0m'

show_banner() {
	clear
	echo -e "${Cyan}${Bold}"
	cat << "EOF"

   ______            __             _  __
  / ____/_  ______  / /_  ___  ____| |/ /
 / /   / / / / __ \/ __ \/ _ \/ ___/   / 
/ /___/ /_/ / /_/ / / / /  __/ /  /   |  
\____/\__, / .___/_/ /_/\___/_/  /_/|_|  
     /____/_/                
EOF
	echo -e "${Nc}${Bold} [ Encryption | Steganography | Hash & Entropy ]${Nc}"
	echo -e "${Yellow}====================================================================${Nc}"
}

show_banner
