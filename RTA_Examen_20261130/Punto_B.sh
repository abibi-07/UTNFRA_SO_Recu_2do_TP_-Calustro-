#!/bin/bash
sudo cp ~/RTA_Examen_20261130/calustro_clasif_animales.sh /usr/local/bin/calustro_clasif_animales.sh
sudo chmod +x /usr/local/bin/calustro_clasif_animales.sh
/usr/local/bin/calustro_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
cp /usr/local/bin/calustro_clasif_animales.sh ~/RTA_Examen_20261130/
mkdir -p ~/RTA_Examen_20261130/tmp
cp /tmp/animales.txt ~/RTA_Examen_20261130/tmp/
cp -r /tmp/Animales ~/RTA_Examen_20261130/tmp/
