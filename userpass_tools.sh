#!/bin/bash

# Warna
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Variabel global
username=""
password=""

# Fungsi untuk tampilan header
header() {
    clear
    echo -e "${CYAN}"
    echo "╔════════════════════════════════════════╗"
    echo "║    TOOLS USERNAME & PASSWORD GENERATOR ║"
    echo "║           TERMUX SIMPLE TOOL           ║"
    echo "╚════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "${YELLOW}Version 1.0 | GitHub: Dizzstore/termux-tools${NC}"
    echo ""
}

# Fungsi untuk generate username
generate_username() {
    echo -e "${YELLOW}[*]${NC} Pilih jenis username:"
    echo "  ${GREEN}1.${NC} Nama + Angka (contoh: john123)"
    echo "  ${GREEN}2.${NC} Random karakter (8 karakter)"
    echo "  ${GREEN}3.${NC} Kombinasi nama dan random"
    echo "  ${GREEN}4.${NC} Custom username"
    echo "  ${GREEN}5.${NC} Kembali ke menu"
    echo ""
    
    while true; do
        read -p "Pilih [1-5]: " choice
        
        case $choice in
            1)
                read -p "Masukkan nama dasar: " base_name
                random_num=$((100 + RANDOM % 900))
                username="${base_name}${random_num}"
                echo -e "${GREEN}[+]${NC} Username: ${GREEN}$username${NC}"
                break
                ;;
            2)
                length=8
                username=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w $length | head -n 1)
                echo -e "${GREEN}[+]${NC} Username: ${GREEN}$username${NC}"
                break
                ;;
            3)
                read -p "Masukkan nama dasar: " base_name
                length=4
                random_part=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w $length | head -n 1)
                username="${base_name}_${random_part}"
                echo -e "${GREEN}[+]${NC} Username: ${GREEN}$username${NC}"
                break
                ;;
            4)
                read -p "Masukkan username custom: " username
                echo -e "${GREEN}[+]${NC} Username: ${GREEN}$username${NC}"
                break
                ;;
            5)
                return 1
                ;;
            *)
                echo -e "${RED}[!] Pilihan tidak valid${NC}"
                ;;
        esac
    done
    echo ""
}

# Fungsi untuk generate password
generate_password() {
    echo -e "${YELLOW}[*]${NC} Pilih jenis password:"
    echo "  ${GREEN}1.${NC} Password kuat (12 karakter)"
    echo "  ${GREEN}2.${NC} Password sangat kuat (16 karakter)"
    echo "  ${GREEN}3.${NC} Password dengan spesial karakter"
    echo "  ${GREEN}4.${NC} Custom length"
    echo "  ${GREEN}5.${NC} Password mudah diingat"
    echo "  ${GREEN}6.${NC} Kembali ke menu"
    echo ""
    
    while true; do
        read -p "Pilih [1-6]: " choice
        
        case $choice in
            1)
                password=$(cat /dev/urandom | tr -dc 'A-Za-z0-9' | fold -w 12 | head -n 1)
                echo -e "${GREEN}[+]${NC} Password: ${GREEN}$password${NC}"
                break
                ;;
            2)
                password=$(cat /dev/urandom | tr -dc 'A-Za-z0-9' | fold -w 16 | head -n 1)
                echo -e "${GREEN}[+]${NC} Password: ${GREEN}$password${NC}"
                break
                ;;
            3)
                password=$(cat /dev/urandom | tr -dc 'A-Za-z0-9!@#$%^&*' | fold -w 12 | head -n 1)
                echo -e "${GREEN}[+]${NC} Password: ${GREEN}$password${NC}"
                break
                ;;
            4)
                read -p "Masukkan panjang password (min 8): " length
                if [[ $length -lt 8 ]]; then
                    echo -e "${RED}[!] Minimum 8 karakter${NC}"
                    continue
                fi
                password=$(cat /dev/urandom | tr -dc 'A-Za-z0-9' | fold -w $length | head -n 1)
                echo -e "${GREEN}[+]${NC} Password: ${GREEN}$password${NC}"
                break
                ;;
            5)
                words=("mountain" "sunset" "river" "forest" "ocean" "sky" "star" "moon" "cloud" "rain")
                random_word=${words[$RANDOM % ${#words[@]}]}
                random_num=$((100 + RANDOM % 900))
                special_chars=("!" "@" "#" "$" "%")
                random_char=${special_chars[$RANDOM % ${#special_chars[@]}]}
                password="${random_word}${random_num}${random_char}"
                echo -e "${GREEN}[+]${NC} Password: ${GREEN}$password${NC}"
                break
                ;;
            6)
                return 1
                ;;
            *)
                echo -e "${RED}[!] Pilihan tidak valid${NC}"
                ;;
        esac
    done
    echo ""
}

# Fungsi untuk save ke file
save_to_file() {
    if [ -z "$username" ] || [ -z "$password" ]; then
        echo -e "${RED}[!] Username atau password belum dibuat${NC}"
        echo -e "${YELLOW}[!] Gunakan menu 1 dan 2 terlebih dahulu${NC}"
        return 1
    fi
    
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo -e "${YELLOW}[*]${NC} Simpan data ke file"
    read -p "Masukkan nama platform/situs: " platform
    
    # Buat file jika belum ada
    if [ ! -f "userpass_data.txt" ]; then
        echo "# Data Username & Password" > userpass_data.txt
        echo "# Dibuat pada: $(date '+%Y-%m-%d')" >> userpass_data.txt
        echo "#" >> userpass_data.txt
    fi
    
    echo "==========================================" >> userpass_data.txt
    echo "Platform: $platform" >> userpass_data.txt
    echo "Waktu: $timestamp" >> userpass_data.txt
    echo "Username: $username" >> userpass_data.txt
    echo "Password: $password" >> userpass_data.txt
    echo "==========================================" >> userpass_data.txt
    
    echo -e "${GREEN}[+]${NC} Data berhasil disimpan ke ${GREEN}userpass_data.txt${NC}"
    echo ""
}

# Fungsi untuk view data
view_data() {
    echo -e "${YELLOW}[*]${NC} Membaca data tersimpan..."
    echo ""
    
    if [ -f "userpass_data.txt" ] && [ -s "userpass_data.txt" ]; then
        echo -e "${CYAN}════════════ DATA TERSIMPAN ═════════════${NC}"
        echo ""
        cat userpass_data.txt
        echo ""
        echo -e "${CYAN}══════════════════════════════════════════${NC}"
        
        # Hitung jumlah entri
        entries=$(grep -c "Platform:" userpass_data.txt || echo "0")
        echo -e "${GREEN}[+]${NC} Total entri: $entries"
    else
        echo -e "${YELLOW}[!] Belum ada data yang tersimpan${NC}"
        echo -e "${YELLOW}[!] Gunakan menu 4 untuk menyimpan data${NC}"
    fi
    echo ""
}

# Fungsi untuk encrypt password
simple_encrypt() {
    if [ -z "$password" ]; then
        echo -e "${RED}[!] Password belum dibuat${NC}"
        return 1
    fi
    
    echo -e "${YELLOW}[*]${NC} Pilih metode enkripsi:"
    echo "  ${GREEN}1.${NC} Caesar cipher (shift 3)"
    echo "  ${GREEN}2.${NC} Reverse text"
    echo "  ${GREEN}3.${NC} Base64 encode"
    echo ""
    
    read -p "Pilih [1-3]: " enc_choice
    
    case $enc_choice in
        1)
            # Caesar cipher shift 3
            encrypted=$(echo "$password" | tr 'a-zA-Z' 'd-za-cD-ZA-C')
            method="Caesar Cipher (shift 3)"
            ;;
        2)
            # Reverse
            encrypted=$(echo "$password" | rev)
            method="Reverse Text"
            ;;
        3)
            # Base64
            encrypted=$(echo "$password" | base64)
            method="Base64 Encode"
            ;;
        *)
            echo -e "${RED}[!] Pilihan tidak valid${NC}"
            return 1
            ;;
    esac
    
    echo ""
    echo -e "${CYAN}════════════ HASIL ENKRIPSI ═════════════${NC}"
    echo -e "${GREEN}Metode:${NC} $method"
    echo -e "${GREEN}Original:${NC} $password"
    echo -e "${GREEN}Terenkripsi:${NC} $encrypted"
    echo -e "${CYAN}══════════════════════════════════════════${NC}"
    echo ""
}

# Fungsi untuk clear data
clear_data() {
    if [ -f "userpass_data.txt" ]; then
        echo -e "${RED}[!] PERINGATAN!${NC}"
        echo -e "${YELLOW}Anda akan menghapus semua data yang tersimpan.${NC}"
        read -p "Yakin ingin menghapus? (y/n): " confirm
        
        if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
            rm userpass_data.txt
            echo -e "${GREEN}[+]${NC} File userpass_data.txt berhasil dihapus"
        else
            echo -e "${YELLOW}[*] Penghapusan dibatalkan${NC}"
        fi
    else
        echo -e "${YELLOW}[!] File tidak ditemukan${NC}"
    fi
    echo ""
}

# Fungsi untuk menampilkan informasi
show_info() {
    header
    echo -e "${CYAN}📚 INFORMASI TOOL:${NC}"
    echo ""
    echo -e "${GREEN}Versi:${NC} 1.0"
    echo -e "${GREEN}Author:${NC} Your Name"
    echo -e "${GREEN}GitHub:${NC} https://github.com/[USERNAME]/termux-tools"
    echo ""
    echo -e "${CYAN}📖 Deskripsi:${NC}"
    echo "Tool sederhana untuk membuat username dan password"
    echo "dengan berbagai pilihan dan fitur penyimpanan."
    echo ""
    echo -e "${CYAN}⚙️ Fitur:${NC}"
    echo "• Generate username (4 metode)"
    echo "• Generate password (5 tingkat keamanan)"
    echo "• Simpan data ke file"
    echo "• Enkripsi sederhana"
    echo "• Interface berwarna"
    echo ""
    echo -e "${YELLOW}⚠️ Catatan:${NC}"
    echo "• Tool ini untuk pembelajaran"
    echo "• Simpan file data di tempat aman"
    echo "• Gunakan password manager untuk keamanan ekstra"
    echo ""
}

# Main program
main() {
    while true; do
        header
        
        # Tampilkan username/password terakhir jika ada
        if [ ! -z "$username" ] || [ ! -z "$password" ]; then
            echo -e "${BLUE}📝 Data Terakhir:${NC}"
            if [ ! -z "$username" ]; then
                echo -e "Username: ${GREEN}$username${NC}"
            fi
            if [ ! -z "$password" ]; then
                echo -e "Password: ${GREEN}$password${NC}"
            fi
            echo ""
        fi
        
        echo -e "${PURPLE}📋 MENU UTAMA:${NC}"
        echo "  ${GREEN}1.${NC} Generate Username"
        echo "  ${GREEN}2.${NC} Generate Password"
        echo "  ${GREEN}3.${NC} Generate Username & Password"
        echo "  ${GREEN}4.${NC} Simpan ke File"
        echo "  ${GREEN}5.${NC} Lihat Data Tersimpan"
        echo "  ${GREEN}6.${NC} Enkripsi Password"
        echo "  ${GREEN}7.${NC} Hapus Data Tersimpan"
        echo "  ${GREEN}8.${NC} Informasi Tool"
        echo "  ${GREEN}9.${NC} Keluar"
        echo ""
        
        read -p "Pilih menu [1-9]: " menu_choice
        
        case $menu_choice in
            1)
                generate_username
                ;;
            2)
                generate_password
                ;;
            3)
                generate_username
                if [ $? -ne 1 ]; then
                    generate_password
                fi
                ;;
            4)
                save_to_file
                ;;
            5)
                view_data
                ;;
            6)
                simple_encrypt
                ;;
            7)
                clear_data
                ;;
            8)
                show_info
                ;;
            9)
                echo ""
                echo -e "${GREEN}[+]${NC} Terima kasih telah menggunakan tool ini!"
                echo -e "${BLUE}[*]${NC} Kunjungi GitHub: https://github.com/[USERNAME]/termux-tools"
                echo ""
                exit 0
                ;;
            *)
                echo -e "${RED}[!] Pilihan tidak valid${NC}"
                ;;
        esac
        
        if [ $menu_choice -ne 8 ]; then
            echo -e "${YELLOW}----------------------------------------${NC}"
            read -p "Tekan Enter untuk melanjutkan..."
        fi
    done
}

# Menjalankan program
main