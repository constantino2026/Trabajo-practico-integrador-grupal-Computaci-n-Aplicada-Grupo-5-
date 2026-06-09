#!/bin/bash

fecha=$(date +%Y%m%d)

if [ "$1" == "-help" ]; then
    echo "El script se utiliza de la siguiente manera $0 [origen] hasta [destino]"
    echo "Ejemplo: $0 /var/log /backup_dir"
    exit 0
fi

origen=$1
while [ -z "$origen" ]; do
    echo "Error no se a registrado el ORIGEN"
    read -p "Ingrese el directorio: " origen
done

destino=$2
while [ -z "$destino" ]; do
    echo "Error no se a registrado el DESTINO"
    read -p "Ingrese el directorio: " destino
done

if [ ! -d "$origen" ]; then
    echo "Error el directorio de origen '$origen' no existe"
    exit 1
fi

if [ ! -d "$destino" ]; then
    echo "Error el directorio de destino '$destino' no existe"
    exit 1
fi

nombre_base=$(basename "$origen")

destino_final="$destino/${nombre_base}_bkp_$fecha.tar.gz"

if [ "$origen" == "/var" ] || [ "$origen" == "/var/" ]; then
    tar -cf "$destino_final" -L 102400 -M --new-volume-script='echo "n $TAR_ARCHIVE-$TAR_VOLUME"' "$origen" 2>/dev/null
    gzip "$destino_final"* 2>/dev/null
else

tar -czf "$destino_final" "$origen" 2>/dev/null

fi
