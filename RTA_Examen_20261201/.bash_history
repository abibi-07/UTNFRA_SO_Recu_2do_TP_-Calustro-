sudo apt update && sudo apt install -y git tree
git --version
tree --version
grep -rnwi "docker" ~/UTN-FRA_SO_Examenes/202411
grep -rnwi "docker" ~/UTN-FRA_SO_Examenes/202411/
cd ~
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
ls -la ~/UTN-FRA_SO_Examenes/
chmod +x ~/UTN-FRA_SO_Examenes/script_Precondicion.sh
~/UTN-FRA_SO_Examenes/script_Precondicion.sh
source ~/.bashrc
source  ~/.bashrc  && history -a
sudo apt-get update && sudo apt-get install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update && sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
groups
docker --version
systemctl is-active docker
docker ps
ls -ld ~/RTA_examen_$(date +%Y%m%d)
ls -ld ~/RTA_Examen_$(date +%Y%m%d)
ls -la ~
cd ~
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
ls -ld ~/RTA_Examen_$(date +%Y%m%d)
lsblk -f
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT
sudo fdisk /dev/sdc
sudo fdisk /dev/sdd
sudo fdisk -l /dev/sdd /dev/sdc
sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdd1
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkdir -p /var/lib/docker /Multimedia
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
sudo systemctl restart docker
sudo mkswap /dev/sdc1
sudo swapon /dev/sdc1
sudo lvs
swapon --show
echo "/dev/vg_datos/lv_docker /var/lib/docker ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_multimedia /Multimedia ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/sdc1 none swap sw 0 0" | sudo tee -a /etc/fstab
sudo mount -a
df -h /var/lib/docker /Multimedia
cat <<'EOF' > ~/RTA_Examen_20261130/Punto_A.sh
#!/bin/bash
sudo fdisk /dev/sdd <<PART_LVM
n
p
1


t
8e
w
PART_LVM

sudo fdisk /dev/sdc <<PART_SWAP
n
p
1

+512M
t
82
w
PART_SWAP

sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdd1
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos

sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkdir -p /var/lib/docker /Multimedia
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
sudo systemctl restart docker

sudo mkswap /dev/sdc1
sudo swapon /dev/sdc1

echo "/dev/vg_datos/lv_docker /var/lib/docker ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_multimedia /Multimedia ext4 defaults 0 0" | sudo tee -a /etc/fstab
echo "/dev/sdc1 none swap sw 0 0" | sudo tee -a /etc/fstab
EOF

chmod +x ~/RTA_Examen_20261130/Punto_A.sh
ls -l ~/RTA_Examen_20261130/Punto_A.sh
cd ~
git remote add origin https://github.com/abibi-07/UTNFRA_SO_Recu_2do_TP_-Calustro-.git
cd ~
git init
git branch -M main
git remote add origin https://github.com/abibi-07/UTNFRA_SO_Recu_2do_TP_-Calustro-.git
git pull origin main --allow-unrelated-histories
cat <<'EOF' > ~/README.md
Nombre = Morena Calustro | Comision = 111 | Turno = Mañana 
EOF

git add README.md RTA_Examen_20261130/
git commit -m "Punto_A.sh"
git config --global user.name "Morena Calustro"
git config --global user.email "abicalustro07@gmail.com"
git commit -m "Punto_A.sh"
git push -u origin main 
cat ~/.ssh/id_ed25519.pub 2>/dev/null || cat ~/.ssh/id_rsa.pub 2>/dev/null
ssh-keygen -t ed25519 -C "abibi-07"
cat ~/.ssh/id_ed25519.pub
git remote set-url origin git@github.com:abibi-07/UTNFRA_SO_Recu_2do_TP_-Calustro-.git
git push -u origin main
git push
lsblk
pvs; vgs; lvs
sudo pvs; sudo vgs; sudo lvs
cat /etc/fstab
sudo mount -a
sudo systemctl status docker --no-pager
cat ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
mkdir -p /tmp/Animales/{Agua,Tierra/{Mamiferos,Oviparos}}
tree /tmp/Animales
ARCHIVO=~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
grep -v '^[[:space:]]*#' "$ARCHIVO" | grep -v '^[[:space:]]*$' | while read -r ANIMAL HABITAT; do echo "Animal: [$ANIMAL] | Habitat: [$HABITAT]"; done
FECHA=$(date +%Y%m%d)
> /tmp/animales.txt
ARCHIVO=~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
FECHA=$(date +%Y%m%d)
mkdir -p /tmp/Animales/{Agua,Tierra/{Mamiferos,Oviparos}}
> /tmp/animales.txt
grep -v '^[[:space:]]*#' "$ARCHIVO" | grep -v '^[[:space:]]*$' | while read -r ANIMAL HABITAT; do LINEA="$FECHA - Animal: $ANIMAL - Habitat: $HABITAT"; echo "$LINEA" >> /tmp/animales.txt case "$HABITAT" in   AG) CARPETA="/tmp/Animales/Agua" ;;   TM) CARPETA="/tmp/Animales/Tierra/Mamiferos" ;;   TO) CARPETA="/tmp/Animales/Tierra/Oviparos" ;;   *)  echo "Habitat desconocido: $HABITAT" >&2; continue ;; esac echo "$LINEA" > "$CARPETA/${ANIMAL}.txt"; done
cat /tmp/animales.txt
tree /tmp/Animales
sudo tee /usr/local/bin/calustro_clasif_animales.sh << 'EOF'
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
EOF

sudo chmod +x /usr/local/bin/calustro_clasif_animales.sh
/usr/local/bin/calustro_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
ls -la ~ | grep RTA_Examen_
cp /usr/local/bin/calustro_clasif_animales.sh ~/RTA_Examen_20261130/
cp /tmp/animales.txt ~/RTA_Examen_20261130/
cp -r /tmp/Animales ~/RTA_Examen_20261130/
tree ~/RTA_Examen_20261130
ls -l /usr/local/bin/calustro_clasif_animales.sh
cat /tmp/animales.txt
head -n 5 /tmp/Animales/*/*.txt /tmp/Animales/*/*/*.txt
ls -la ~/RTA_Examen_20261130
git status
cd ~/RTA_Examen_20261130
mkdir -p tmp
rm -rf Animales animales.txt
cp /tmp/animales.txt tmp/
cp -r /tmp/Animales tmp/
cp /usr/local/bin/calustro_clasif_animales.sh .
cat > Punto_B.sh << 'EOF'
#!/bin/bash
sudo cp ~/RTA_Examen_20261130/calustro_clasif_animales.sh /usr/local/bin/calustro_clasif_animales.sh
sudo chmod +x /usr/local/bin/calustro_clasif_animales.sh
/usr/local/bin/calustro_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
cp /usr/local/bin/calustro_clasif_animales.sh ~/RTA_Examen_20261130/
mkdir -p ~/RTA_Examen_20261130/tmp
cp /tmp/animales.txt ~/RTA_Examen_20261130/tmp/
cp -r /tmp/Animales ~/RTA_Examen_20261130/tmp/
EOF

chmod +x Punto_B.sh
tree ~/RTA_Examen_20261130
cd ~
add RTA_Examen_20261130/
git add RTA_Examen_20261130/
git commit -m "Punto_B.sh"
git push
docker ps
cd ~/UTN-FRA_SO_Examenes/202411/docker
ls -la
ls -la web/ 2>/dev/null
cat web/index.html 2>/dev/null
cd ~/UTN-FRA_SO_Examenes/202411/docker
cat docker-compose.yml
cd ~/UTN-FRA_SO_Examenes/202411/docker
sed -i 's/Tu-Nombre Tu-Apellido/Morena Calustro/' web/index.html
sed -i 's/Tu-Division/111/' web/index.html
grep -n -C 1 "Morena Calustro\|División:" web/index.html
cat << 'EOF' > Dockerfile
FROM nginx:latest
COPY web/ /usr/share/nginx/html/
EOF

cat Dockerfile
docker build -t web2-calustro .
docker images | grep web2-calustro
docker login
docker tag web2-calustro:latest abigailci/web2-calustro:latest
docker push abigailci/web2-calustro:latest
docker push
cat << 'EOF' > docker-compose.yml
version: '3'

services:
  web:
  image: abigailci/web2-calustro:latest
  ports:
    - "8080:80"
  volumes:
    - ./web:/usr/share/nginx/html
EOF

cat docker-compose.yml
cat << 'EOF' > docker-compose.yml
version: '3'

services:
  web:
    image: abigailci/web2-calustro:latest
    ports:
      - "8080:80"
    volumes:
      - ./web:/usr/share/nginx/html
EOF

cat docker-compose.yml
cat << 'EOF' > docker-compose.yml
version: '3'

services:
  web:
    image: abigailci/web2-calustro:latest
    ports:
      - "8080:80"
    volumes:
      - ./web:/usr/share/nginx/html
EOF

cat docker-compose.yml
cat << 'EOF' > docker-compose.yml
version: '3'

services:
  web:
    image: abigailci/web2-calustro:latest
    ports:
      - "8080:80"
    volumes:
     - ./web:/usr/share/nginx/html
eof
EOF

cat << 'EOF' > docker-compose.yml
version: '3'

services:
  web:
    image: abigailci/web2-calustro:latest
    ports:
      - "8080:80"
    volumes:
      - ./web:/usr/share/nginx/html
EOF

Cat docker-compose.yml
cat docker-compose.yml
nano docker-compose.yml
docker compose config
docker compose up -d
docker compose ps
curl -i http://localhost:8080
id mcalustro
sudo grep '^mcalustro:' /etc/shadow
cat web/file/info.txt 2>/dev/null || echo "No existe web/file/info.txt"
cat << 'EOF' > web/file/info.txt
Nombre de tu usuario: mcalustro
ID de tu usuario: 1002
Hash pass de tu usuario: $y$j9T$PmGbaOAAeYpwLeOQuaHha0$IgKe6heir/0wp8lDcAv3kw2ezmStqLC3iQCdhmUdbr7
EOF

cat web/file/info.txt
docker compose down
cat << 'EOF' > docker-compose.yml
version: '3'

services:
  web:
    image: abigailci/web2-calustro:latest
    ports:
      - "81:80"
    volumes:
      - ./web/file:/usr/share/nginx/html/file/
EOF

docker compose up -d
docker compose ps
curl -s http://localhost:81 | grep -i "Morena Calustro" || true
curl -i http://localhost:81/file/info.txt
cd ~/UTN-FRA_SO_Examenes/202411/ansible && pwd && ls -la
find . -maxdepth 3 -not -path '*/.*'
cat ansible.cfg
cat playbook.yml
echo "--- inventory/hosts ---"
cat inventory/hosts
echo "--- README.md ---"
cat README.md
echo "--- archivos en roles/2PRecuperatorio ---"
find roles/2PRecuperatorio -type f -exec head -n 50 {} +
ls -la ~/UTN-FRA_SO_Examenes/
cat ~/UTN-FRA_SO_Examenes/script_Precondicion.sh
mkdir -p ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201
sed -i 's|^roles_path =.*|roles_path = ./roles:/tmp:../|' ansible.cfg
cat << 'EOF' > inventory/hosts
[all:children]
testing
produccion

[testing]
127.0.0.1 ansible_connection=local

[produccion]
localhost ansible_connection=local
EOF

grep '^roles_path' ansible.cfg
cat inventory/hosts
rm -rf ~/UTN-FRA_SO_Examenes/RTA_Examen_2026120161201
mkdir -p ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201
ls -d ~/UTN-FRA_SO_Examenes/RTA_Examen_*
ansible-galaxy init roles/Crea_Carpetas_calustro
ansible-galaxy init roles/Cambia_Propiedad_calustro
ansible-galaxy init roles/Sudoers_calustro
cat << 'EOF' > roles/2PRecuperatorio/tasks/main.yml
# tasks file for 2PRecuperatorio

- name: "Rol: 2PRecuperatorio"
  debug:
    msg: "Inicio de tareas dentro del Rol: 2PRecuperatorio"

- name: "Crear grupos GProfesores y GAlumnos"
  group:
    name: "{{ item }}"
    state: present
  loop:
    - GProfesores
    - GAlumnos

- name: "Crear usuario profesor en grupo GProfesores"
  user:
    name: profesor
    group: GProfesores
    shell: /bin/bash
    create_home: yes
    state: present

- name: "Crear usuario alumno en grupo GAlumnos"
  user:
    name: alumno
    group: GAlumnos
    shell: /bin/bash
    create_home: yes
    state: present
EOF

cat << 'EOF' > roles/Crea_Carpetas_calustro/tasks/main.yml
# tasks file for Crea_Carpetas_calustro

- name: "Crear estructura de directorios /UTN/Alumno y /UTN/Profesor"
  file:
    path: "{{ item }}"
    state: directory
    mode: '0755'
  loop:
    - /UTN
    - /UTN/Alumno
    - /UTN/Profesor
EOF

cat << 'EOF' > roles/Cambia_Propiedad_calustro/tasks/main.yml
# tasks file for Cambia_Propiedad_calustro

- name: "Asignar propietario alumno a /UTN/Alumno"
  file:
    path: /UTN/Alumno
    owner: alumno
    state: directory

- name: "Asignar propietario profesor a /UTN/Profesor"
  file:
    path: /UTN/Profesor
    owner: profesor
    state: directory
EOF

cat << 'EOF' > roles/Sudoers_calustro/tasks/main.yml
# tasks file for Sudoers_calustro

- name: "Permitir sudo sin clave al grupo GProfesores"
  lineinfile:
    path: /etc/sudoers.d/gprofesores
    line: "%GProfesores ALL=(ALL) NOPASSWD: ALL"
    create: yes
    mode: '0440'
    validate: 'visudo -cf %s'
    state: present
EOF

cat << 'EOF' > playbook.yml
- hosts: all
  become: yes

  tasks:
    - include_role:
        name: 2PRecuperatorio

    - include_role:
        name: Crea_Carpetas_calustro

    - include_role:
        name: Cambia_Propiedad_calustro

    - include_role:
        name: Sudoers_calustro

    - name: "Otra tarea"
      debug:
        msg: "Despues de la ejecucion de los roles"
EOF

ansible-playbook -i inventory/hosts playbook.yml --syntax-check
ansible-playbook -i inventory/hosts playbook.yml -K
cat << 'EOF' > ~/UTN-FRA_SO_Examenes/202411/ansible/inventory/hosts
[all:children]
testing
produccion

[testing]

[produccion]
localhost ansible_connection=local
EOF

cat ~/UTN-FRA_SO_Examenes/202411/ansible/inventory/hosts
ansible-playbook -i inventory/hosts playbook.yml -K
cat << 'EOF' > ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201/Punto_D.sh
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202411/ansible
ansible-playbook -i inventory/hosts playbook.yml -K
EOF

chmod +x ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201/Punto_D.sh
id profesor alumno
ls -ld /UTN /UTN/Alumno /UTN/Profesor
sudo visudo -cf /etc/sudoers.d/gprofesores
ls -la ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201/Punto_D.sh
cd ~/UTN-FRA_SO_Examenes && git status
git diff script_Precondicion.sh
git checkout -- script_Precondicion.sh
git add 202411/ansible/ 202411/docker/ RTA_Examen_20261201/
git status
git commir -m "Punto_D.sh"
git commit -m"Punto_D.sh"
ls -la ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201/
cat ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201/Punto_D.sh
cd ~/UTN-FRA_SO_Examenes
git status
git push origin main
cd ~/UTN-FRA_SO_Examenes && git status
git push origin main
git remote -v
git config --list | grep -E "credential|user\.|remote\."
ls -la ~/.ssh
git remote set-url origin git@github.com:abibi-07/UTN-FRA_SO_Examenes.git
git push origin main
git remote set-url origin git@github.com:abibi-07/UTNFRA_SO_Recu_2do_TP_-Calustro-.git
git push origin main
git pull --rebase origin main
cd ~/UTN-FRA_SO_Examenes
git status
git add 202411/ansible/ 202411/docker/
git rebase --continue
git push origin main
git log --oneline -n 3
git status
cd ~/UTN-FRA_SO_Examenes
git reset HEAD~1
git status
git add 202411/docker/
git commit -m "Punto_C.sh"
git status
git add RTA_Examen_20261201/ 202411/ansible/
git commit -m "Punto_D.sh"
git log --oneline -n 4
git push --force-with-lease origin main
git status
git log --oneline -n 4
ansible-inventory -i inventory/hosts --graph
cd ~/UTN-FRA_SO_Examenes/202411/ansible
ls -la inventory/
cat inventory/hosts
ansible-inventory -i inventory/hosts --graph
ansible produccion -i inventory/hosts -m ping
history -a
grep -E "useradd|adduser|passwd|usermod|Punto_|docker|ansible" ~/.bash_history | tail -n 30
grep -n -E "useradd|adduser|passwd|usermod|mcalustro" ~/.bash_history
ls -la ~/UTN-FRA_SO_Examenes/RTA_Examen_20261201/
history -a
