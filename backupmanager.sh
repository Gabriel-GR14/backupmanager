#!/bin/bash

# Colours
blackColour="\e[0;30m\033[1m"
greenColour="\e[0;32m\033[1m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"
whiteColour="\e[1;37m\033[1m"
orangeColour="\e[38;5;208m\033[1m"
pinkColour="\e[38;5;205m\033[1m"
lightBlueColour="\e[38;5;117m\033[1m"
lightGreenColour="\e[38;5;120m\033[1m"
brownColour="\e[38;5;94m\033[1m"
endColour="\033[0m\e[0m"

function ctrl_c(){
  echo -e "\n\n${redColour}[!] Saliendo...${endColour}\n"
  exit 1 && tput cnorm
}

# Ctrl+C 
trap ctrl_c INT

# Indicadores 
let parameter_counter=0 

while getopts "arlh" arg; do 
  case $arg in
    a) let parameter_counter+=1;;
    l) let parameter_counter+=2;;
    r) let parameter_counter+=3;;
    h) ;;
  esac  
done

function helPanel(){
echo -e "\n${grayColour}Uso:${endColour}${orangeColour} $0${endColour}\n"
echo -e "\t${blueColour}[-a]${endColour}${grayColour} Generar una nueva copia de seguridad (archivo o carpeta)${endColour}"
echo -e "\t${blueColour}[-l]${endColour}${grayColour} Listar copias de seguridad de un directorio${endColour}"
echo -e "\t${blueColour}[-r]${endColour}${grayColour} Eliminar copia de seguridad existente${endColour}"
echo -e "\t${blueColour}[-h]${endColour}${grayColour} Mostrar panel de ayuda${endColour}"
}

# Agregar una copia de seguridad
function addBackup(){
  echo -ne "\n${yellowColour}[+]${endColour}${grayColour} ¿Qué Archivo o Carpeta deseas respladar? (coloque la ruta correspondiente) -> ${endColour}"
  read ruta 

if [ -f "$ruta" ] || [ -d "$ruta" ]; then
  tput civis
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Creando copia de seguridad de ${endColour}${orangeColour}$ruta${endColour}"
  sleep 2
  fecha=$(date +%Y-%m-%d_%H-%M-%S)
  backup_nombre="backup_$fecha.tar.gz"
  tar -czf "$backup_nombre" -C "$(dirname "$ruta")" "$(basename "$ruta")"
  echo -e "\n${greenColour}[+] Copia de seguridad creada correctamente: ${backup_nombre}${endColour}"
else
  echo -e "\n${redColour}[!] La ruta seleccionada no existe${endColour}"
  exit 1 
fi
  tput cnorm
  echo -ne "\n${yellowColour}[+]${endColour}${grayColour} ¿Deseas guardar la copia de seguridad en algún destino en específico? (s/n) -> ${endColour}"
  read confirm

  if [[ "$confirm" != "s" ]]; then
    tput civis
    echo -e "\n${blueColour}[!] Cancelado...${endColour}"
    sleep 1 
    echo -e "\n${greenColour}[+] Copia de seguridad creada correctamente en:${endColour}"
    echo -e "\t${grayColour} |${endColour}"
    echo -e "\t${grayColour} v${endColour}"
    destino_backup=$(pwd)
    echo -e "${purpleColour}$destino_backup${endColour}"
    tput cnorm
    return 0
  fi
  
  echo -ne "\n${yellowColour}[+]${endColour}${grayColour} Coloque el destino donde se guardará su copia de seguridad -> ${endColour}"
  read destino

  if [ ! -d "$destino" ]; then
    tput civis
    mkdir $destino 
    mv backup_$fecha.tar.gz $destino
    sleep 1
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Destino creado...${endColour}"
    sleep 1
    echo -e "\n${greenColour}[+] Exportado a su destino correctamente${endColour}"
    tput cnorm
  else 
    tput civis
    mv backup_$fecha.tar.gz $destino
    echo -e "\n${greenColour}[+] Exportado a su destino correctamente${endColour}"
    tput cnorm
  fi 
}

# Listar copias de seguridad
function listBackup(){
  echo -ne "\n${yellowColour}[+]${endColour}${grayColour} Indica la ruta donde deseas listar las copias de seguridad -> ${endColour}"
  read ruta_listar
  
  if [ -d "$ruta_listar" ]; then
    tput civis
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Listando copias de seguridad en: ${endColour}${purpleColour}$ruta_listar${endColour}${endColour}\n"
    sleep 1
    list=$(ls -lh "$ruta_listar"/*.tar.gz 2>/dev/null)
    echo -e "${grayColour}$list${endColour}"
    tput cnorm
    if [ $? -ne 0 ]; then
      tput civis
      echo -e "${redColour}No hay copias de seguridad en esa ruta.${endColour}"
      tput cnorm
    fi
  else
    tput civis
    echo -e "\n${redColour}[!] La ruta no existe.${endColour}"
    tput cnorm
    exit 1
  fi
}

# Eliminar copia de seguridad
function removeBackup(){
  echo -ne "\n${yellowColour}[+]${endColour}${grayColour} ¿Qué copia de seguridad deseas eliminar? (coloque la ruta correspondiente) -> ${endColour}"
  read ruta

  echo -ne "\n${yellowColour}[+]${endColour}${grayColour} ¿Estás seguro de eliminar la copia de seguridad${endColour}${purpleColour} $ruta${endColour}${grayColour}? (s/n) -> ${endColour}"
  read confirm

  if [[ "$confirm" != "s" ]]; then
    tput civis
    echo -e "\n${blueColour}[!] Cancelado.${endColour}"
    tput cnorm
    return 0
  fi

  if [ -f "$ruta" ] || [ -d "$ruta" ]; then
    if [[ "$ruta" != *.tar.gz ]]; then
      echo -e "\n${redColour}[!] El archivo no parece ser una copia de seguridad válida (.tar.gz).${endColour}"
      return 1
    fi
    tput civis
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Eliminado copia de seguridad ${endColour}${orangeColour}$ruta${endColour}"
    sleep 2
    rm -rf "$ruta" 
    echo -e "\n${greenColour}[+] Copia de seguridad eliminada correctamente${endColour}"
    tput cnorm
  else 
    tput civis
    echo -e "\n${redColour}[!] La copia de seguridad no ha podido ser eliminada.${endColour}"
    tput cnorm
  fi
}

if [ $parameter_counter -eq 1 ]; then
  addBackup
elif [ $parameter_counter -eq 2 ]; then 
  listBackup
elif [ $parameter_counter -eq 3 ]; then 
  removeBackup
else
  helPanel
fi  
