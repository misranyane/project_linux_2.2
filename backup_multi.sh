#!/bin/bash

# Warna hijau
GREEN="\033[0;32m"
NC="\033[0m"

echo -e "${GREEN}Backup dimulai...${NC}"

# Folder project 1
PROJECT="$HOME/Desktop/project2.1"

# Tempat menyimpan backup
BACKUP_DIR="$HOME/Desktop/project2.2/backup_2.1"
mkdir -p "$BACKUP_DIR"

# Nama file backup
TIMESTAMP=$(date +"%d-%m-%Y_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Proses backup
echo -e "${GREEN}Mengemas folder project...${NC}"
tar -czf "$BACKUP_FILE" "$PROJECT"
STATUS=$?

# Hasil
if [ $STATUS -eq 0 ]; then
    echo -e "${GREEN}Backup selesai saatnya bersantai karena bapak zidan pasti senang jangan lupa minum matchaaaaa.${NC}"
    echo "File tersimpan di: $BACKUP_FILE"
else
    echo "Backup gagal. Coba cek lagi folder project-nya."
fi 
