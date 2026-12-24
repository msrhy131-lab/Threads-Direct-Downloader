#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Part II: LITE Edition (Low-Storage Devices: Video MP4 + Images/Mute Video)
# Project: Threads Direct Media Extractor for Android
# Maintainer: Mrs My | GitHub: msrhy131-lab
# License: Free & Open-Source Charity Project
# ==============================================================================

echo "========================================================"
echo "[Part II] Installing Threads Media Extractor (LITE)"
echo "Maintainer: Mrs My | GitHub: msrhy131-lab"
echo "========================================================"

# 1. Install Python only (lightweight setup < 35MB)
pkg update -y
pkg install -y python

# 2. Install yt-dlp and Threads plugin without cache files
pip install --no-cache-dir -U yt-dlp yt-dlp-threads

# 3. Setup storage permissions and organized directories
termux-setup-storage
sleep 2
mkdir -p ~/storage/downloads/Threads/Video
mkdir -p ~/storage/downloads/Threads/Images
mkdir -p ~/bin

# 4. Ensure ~/bin is in PATH permanently
grep -q 'HOME/bin' ~/.bashrc || echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc

# 5. Create lightweight quick-update command: u-threads
cat << 'EOF' > ~/bin/u-threads
#!/data/data/com.termux/files/usr/bin/bash
echo "[UPDATE - LITE] Updating yt-dlp and Threads plugin..."
pip install --no-cache-dir -U yt-dlp yt-dlp-threads
echo "[DONE] Update completed successfully!"
EOF
chmod +x ~/bin/u-threads

# 6. Create Interactive Menu for Android Share (Lite Mode)
cat << 'EOF' > ~/bin/termux-url-opener
#!/data/data/com.termux/files/usr/bin/bash
URL="$1"
BASE_DIR="$HOME/storage/downloads/Threads"
mkdir -p "$BASE_DIR/Video" "$BASE_DIR/Images"

echo "========================================================"
echo "  Threads Media Extractor (LITE) - By Mrs My"
echo "========================================================"
echo "  [1] Video (Direct MP4)"
echo "  [2] Images / Mute Video (No Audio)"
echo "========================================================"
read -p "Choose option (1 / 2) [Default=1]: " CHOICE
CHOICE=${CHOICE:-1}

case "$CHOICE" in
    1)
        echo "[1] Downloading MP4 Video to: $BASE_DIR/Video"
        yt-dlp -f "b[ext=mp4]/b" -P "$BASE_DIR/Video" "$URL"
        ;;
    2)
        echo "[2] Extracting Images / Mute Video to: $BASE_DIR/Images"
        yt-dlp --write-thumbnail -f "bv[ext=mp4]/bv" -P "$BASE_DIR/Images" "$URL"
        ;;
    *)
        echo "[1] Downloading MP4 Video to: $BASE_DIR/Video"
        yt-dlp -f "b[ext=mp4]/b" -P "$BASE_DIR/Video" "$URL"
        ;;
esac

echo "[SUCCESS] Saved to Gallery (Download/Threads)!"
sleep 2
EOF
chmod +x ~/bin/termux-url-opener

echo "========================================================"
echo "[SUCCESS] LITE Edition setup completed (< 35MB)!"
echo "[MODES] 1: Video MP4 | 2: Images/Mute Video"
echo "[SAVE PATH] Internal Storage / Download / Threads"
echo "[UPDATE CMD] Type 'u-threads' anytime in Termux"
echo "========================================================"
