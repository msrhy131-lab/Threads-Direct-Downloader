#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Part I: FULL Edition (Video MP4 + Audio MP3 + Images/Mute Video + YTDLnis)
# Project: Threads Direct Media Extractor for Android
# Maintainer: Mrs My | GitHub: msrhy131-lab
# License: Free & Open-Source Charity Project
# ==============================================================================

echo "========================================================"
echo "[Part I] Installing Threads Media Extractor (FULL)"
echo "Maintainer: Mrs My | GitHub: msrhy131-lab"
echo "========================================================"

# 1. Update packages and install Python & FFmpeg
pkg update -y && pkg upgrade -y
pkg install -y python ffmpeg

# 2. Install yt-dlp and Threads extractor plugin
pip install -U yt-dlp yt-dlp-threads

# 3. Setup storage permissions and organized directories
termux-setup-storage
sleep 2
mkdir -p ~/storage/downloads/Threads/Video
mkdir -p ~/storage/downloads/Threads/Audio
mkdir -p ~/storage/downloads/Threads/Images
mkdir -p ~/bin

# 4. Ensure ~/bin is in PATH permanently
grep -q 'HOME/bin' ~/.bashrc || echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc

# 5. Link Threads plugin to YTDLnis (if installed)
PLUGIN_SRC=$(python -c "import yt_dlp_plugins.extractor.threads as t, os; print(os.path.dirname(t.__file__))" 2>/dev/null)
if [ -n "$PLUGIN_SRC" ]; then
    mkdir -p ~/storage/shared/YTDLnis/plugins/yt_dlp_plugins/extractor
    cp -r "$PLUGIN_SRC"/* ~/storage/shared/YTDLnis/plugins/yt_dlp_plugins/extractor/
    echo "[OK] Threads plugin linked to YTDLnis."
fi

# 6. Create quick-update command: u-threads
cat << 'EOF' > ~/bin/u-threads
#!/data/data/com.termux/files/usr/bin/bash
echo "[UPDATE] Updating yt-dlp and Threads plugin..."
pip install -U yt-dlp yt-dlp-threads
PLUGIN_SRC=$(python -c "import yt_dlp_plugins.extractor.threads as t, os; print(os.path.dirname(t.__file__))" 2>/dev/null)
if [ -n "$PLUGIN_SRC" ]; then
    mkdir -p ~/storage/shared/YTDLnis/plugins/yt_dlp_plugins/extractor
    cp -r "$PLUGIN_SRC"/* ~/storage/shared/YTDLnis/plugins/yt_dlp_plugins/extractor/
fi
echo "[DONE] Update completed successfully!"
EOF
chmod +x ~/bin/u-threads

# 7. Create Interactive Menu for Android Share (Video / Audio MP3 / Mute-Images)
cat << 'EOF' > ~/bin/termux-url-opener
#!/data/data/com.termux/files/usr/bin/bash
URL="$1"
BASE_DIR="$HOME/storage/downloads/Threads"
mkdir -p "$BASE_DIR/Video" "$BASE_DIR/Audio" "$BASE_DIR/Images"

echo "========================================================"
echo "  Threads Media Extractor - By Mrs My"
echo "========================================================"
echo "  [1] Video (MP4 - Best Quality)"
echo "  [2] Audio Only (MP3 - Quran / Poetry / Lectures)"
echo "  [3] Images / Mute Video (No Audio - For Editing)"
echo "========================================================"
read -p "Choose option (1 / 2 / 3) [Default=1]: " CHOICE
CHOICE=${CHOICE:-1}

case "$CHOICE" in
    1)
        echo "[1] Downloading Video to: $BASE_DIR/Video"
        yt-dlp -P "$BASE_DIR/Video" "$URL"
        ;;
    2)
        echo "[2] Extracting MP3 Audio to: $BASE_DIR/Audio"
        yt-dlp -x --audio-format mp3 --audio-quality 0 -P "$BASE_DIR/Audio" "$URL"
        ;;
    3)
        echo "[3] Extracting Images / Mute Video to: $BASE_DIR/Images"
        yt-dlp --write-thumbnail --convert-thumbnails jpg -f "bv" -P "$BASE_DIR/Images" "$URL"
        ;;
    *)
        echo "[1] Downloading Video to: $BASE_DIR/Video"
        yt-dlp -P "$BASE_DIR/Video" "$URL"
        ;;
esac

echo "[SUCCESS] Saved to Gallery (Download/Threads)!"
sleep 2
EOF
chmod +x ~/bin/termux-url-opener

echo "========================================================"
echo "[SUCCESS] FULL Edition setup completed!"
echo "[MODES] 1: Video | 2: Audio MP3 | 3: Images/Mute Video"
echo "[SAVE PATH] Internal Storage / Download / Threads"
echo "[UPDATE CMD] Type 'u-threads' anytime in Termux"
echo "========================================================"
