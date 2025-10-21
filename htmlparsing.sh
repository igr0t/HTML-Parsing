#!/bin/bash


RED="\e[31m"
GREEN="\e[32m"
CYAN="\e[36m"
YELLOW="\e[33m"
RESET="\e[0m"

LINE="${CYAN}==============================================${RESET}"

if [ "$1" == "" ]
then
    echo -e "${RED}+----+-----------------+----------------------------------+${RESET}"
    echo -e "${RED}|                HTML PARSING BY IGR0T                   |${RESET}"
    echo -e "${RED}+----+-----------------+----------------------------------+${RESET}"

    echo -e "${RED}MODO CORRETO DE USO:${RESET} ./htmlparsing.sh host"
    echo -e "${YELLOW}BY IGR0T${RESET}"
else
    echo -e "${RED}+----+-----------------+----------------------------------+${RESET}"
    echo -e "${RED}|                HTML PARSING BY IGR0T                   |${RESET}"
    echo -e "${RED}+----+-----------------+----------------------------------+${RESET}"

    echo -e "$LINE"
    echo -e "${GREEN}[+] Resolvendo URLs em:${RESET} ${CYAN}$1${RESET}"
    echo -e "$LINE"

    wget -q -O "${1}.txt" "$1"
    echo -e "${RED}[+] Concluído:${RESET} Salvando os resultados em: ${CYAN}${1}.txt${RESET}"

    
    echo -e "${CYAN}+----+-----------------+----------------------------------+${RESET}"
    echo -e "${CYAN}|Line|       IP        |             ADDRESS              |${RESET}"
    echo -e "${CYAN}+----+-----------------+----------------------------------+${RESET}"

    i=1
    cat "${1}.txt" | grep href | cut -d "/" -f 3 | grep "\." | cut -d '"' -f 1 | grep -v "<l" | sort -u | while read url; do
        ip=$(host $url 2>/dev/null | grep "has address" | head -n1 | awk '{print $4}')
        if [ -n "$ip" ]; then
            printf "${CYAN}|${RESET} %-2s ${CYAN}|${RESET} %-15s ${CYAN}|${RESET} %-32s ${CYAN}|${RESET}\n" "$i" "$ip" "$url"
            i=$((i+1))
        fi
    done

    echo -e "${CYAN}+----+-----------------+----------------------------------+${RESET}"
fi




