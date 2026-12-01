#!/bin/bash
ARCHIVO="$1"
FECHA=$(date +%Y%m%d)
if [ -z "$ARCHIVO" ] || [ ! -f "$ARCHIVO" ]; then
  echo "Uso: $0 <ruta_a_Lista_Animales.txt>" >&2
  exit 1
fi
mkdir -p /tmp/Animales/{Agua,Tierra/{Mamiferos,Oviparos}}
> /tmp/animales.txt
grep -v '^[[:space:]]*#' "$ARCHIVO" | grep -v '^[[:space:]]*$' | while read -r ANIMAL HABITAT; do
  LINEA="$FECHA - Animal: $ANIMAL - Habitat: $HABITAT"
  echo "$LINEA" >> /tmp/animales.txt
  case "$HABITAT" in
    AG) CARPETA="/tmp/Animales/Agua" ;;
    TM) CARPETA="/tmp/Animales/Tierra/Mamiferos" ;;
    TO) CARPETA="/tmp/Animales/Tierra/Oviparos" ;;
    *)  echo "Habitat desconocido: $HABITAT" >&2; continue ;;
  esac

  echo "$LINEA" > "$CARPETA/${ANIMAL}.txt"
done
