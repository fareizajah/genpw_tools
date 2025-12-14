#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}"
echo "╔════════════════════════════════════════╗"
echo "║          UNINSTALL TERMUX TOOLS        ║"
echo "╚════════════════════════════════════════╝"
echo -e "${NC}"
echo ""

# Konfirmasi
echo -e "${RED}[!] PERINGATAN!${NC}"
echo "Ini akan menghapus:"
echo "1. Folder termux-tools"
echo "2. Command 'userpass-tool'"
echo "3. Alias 'userpass'"
echo "4. Semua data yang tersimpan"
echo ""
read -p "Yakin ingin uninstall? (y/n): " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo -e "${YELLOW}[*] Uninstall dibatalkan${NC}"
    exit 0
fi

echo ""
echo -e "${YELLOW}[*] Memulai uninstall...${NC}"
echo ""

# Hapus global command
if [ -f "$PREFIX/bin/userpass-tool" ]; then
    echo "[1] Menghapus global command..."
    rm $PREFIX/bin/userpass-tool
    echo -e "${GREEN}✓ Command dihapus${NC}"
else
    echo "[1] Global command tidak ditemukan"
fi

# Hapus folder tools
if [ -d "$HOME/termux-tools" ]; then
    echo "[2] Menghapus folder tools..."
    rm -rf $HOME/termux-tools
    echo -e "${GREEN}✓ Folder dihapus${NC}"
else
    echo "[2] Folder tools tidak ditemukan"
fi

# Hapus dari .bashrc
echo "[3] Membersihkan .bashrc..."
sed -i '/alias userpass=/d' ~/.bashrc
source ~/.bashrc
echo -e "${GREEN}✓ Alias dihapus${NC}"

echo ""
echo -e "${GREEN}════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ UNINSTALL BERHASIL!${NC}"
echo -e "${GREEN}════════════════════════════════════════════════${NC}"
echo ""
echo -e "${YELLOW}Semua komponen tools telah dihapus.${NC}"
echo ""