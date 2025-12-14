
### **File 2: `install.sh`** (Installer Otomatis)
```bash
#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Function to display header
show_header() {
    clear
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════╗"
    echo "║          TERMUX TOOLS INSTALLER              ║"
    echo "║    Username & Password Generator             ║"
    echo "╚══════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "${YELLOW}Creator: Dizz Not Dev${NC}"
    echo -e "${BLUE}GitHub: https://github.com/Dizzstore/termux-tools${NC}"
    echo ""
}

# Main installation
main_install() {
    show_header
    
    echo -e "${YELLOW}[*] Memulai instalasi...${NC}"
    echo ""
    
    # Update packages
    echo -e "${BLUE}[1]${NC} Updating packages..."
    pkg update -y && pkg upgrade -y
    echo ""
    
    # Install dependencies
    echo -e "${BLUE}[2]${NC} Installing dependencies..."
    pkg install git -y
    pkg install bash -y
    echo ""
    
    # Clone repository
    echo -e "${BLUE}[3]${NC} Downloading tools..."
    if [ -d "termux-tools" ]; then
        echo -e "${YELLOW}[!] Folder termux-tools sudah ada, menghapus...${NC}"
        rm -rf termux-tools
    fi
    
    git clone https://github.com/[USERNAME]/termux-tools.git
    echo ""
    
    # Navigate to directory
    cd termux-tools
    
    # Make scripts executable
    echo -e "${BLUE}[4]${NC} Setting up permissions..."
    chmod +x userpass_tool.sh
    chmod +x install.sh
    chmod +x uninstall.sh
    echo ""
    
    # Create global command
    echo -e "${BLUE}[5]${NC} Creating global command..."
    cat > $PREFIX/bin/userpass-tool << EOF
#!/bin/bash
cd ~/termux-tools
./userpass_tool.sh
EOF
    
    chmod +x $PREFIX/bin/userpass-tool
    
    # Create alias
    echo "alias userpass='cd ~/termux-tools && ./userpass_tool.sh'" >> ~/.bashrc
    source ~/.bashrc
    
    echo ""
    echo -e "${GREEN}════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}✅ INSTALASI BERHASIL!${NC}"
    echo -e "${GREEN}════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "${CYAN}🎯 CARA MENGGUNAKAN:${NC}"
    echo ""
    echo -e "${YELLOW}1. Cepat:${NC} Ketik di mana saja:"
    echo -e "   ${GREEN}userpass-tool${NC}"
    echo ""
    echo -e "${YELLOW}2. Dengan alias:${NC}"
    echo -e "   ${GREEN}userpass${NC}"
    echo ""
    echo -e "${YELLOW}3. Manual:${NC}"
    echo -e "   ${GREEN}cd ~/termux-tools && ./userpass_tool.sh${NC}"
    echo ""
    echo -e "${CYAN}📂 Data akan disimpan di:${NC}"
    echo -e "   ${YELLOW}~/termux-tools/userpass_data.txt${NC}"
    echo ""
    echo -e "${PURPLE}💡 Tips:${NC}"
    echo -e "• Gunakan menu 3 untuk buat username & password sekaligus"
    echo -e "• Gunakan menu 4 untuk simpan ke file"
    echo -e "• Gunakan menu 6 untuk enkripsi sederhana"
    echo ""
    echo -e "${CYAN}❓ Bantuan:${NC}"
    echo -e "Kunjungi: ${BLUE}https://github.com/[USERNAME]/termux-tools${NC}"
    echo ""
    
    # Ask to run now
    read -p "Jalankan tools sekarang? (y/n): " run_now
    if [[ "$run_now" == "y" || "$run_now" == "Y" ]]; then
        ./userpass_tool.sh
    else
        echo ""
        echo -e "${GREEN}Instalasi selesai! Ketik 'userpass-tool' untuk memulai.${NC}"
    fi
}

# Check if running as root
if [[ $EUID -eq 0 ]]; then
    echo -e "${RED}[!] Jangan jalankan sebagai root!${NC}"
    exit 1
fi

# Run installation
main_install