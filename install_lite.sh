#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Part II: LITE Edition (Low-Storage Devices + No-Cache + u-threads)
# Project: Threads Direct Video Downloader for Android
# Maintainer: Mrs My | GitHub: msrhy131-lab
# License: Free & Open-Source Charity Project
# ==============================================================================

echo "========================================================"
echo "[Part II] Installing Threads Direct Downloader (LITE)"
echo "Maintainer: Mrs My | GitHub: msrhy131-lab"
echo "========================================================"

# 1. Install Python only (lightweight setup without heavy packages)
pkg update -y
pkg install -y python

# 2. Install yt-dlp and Threads plugin without cache files
pip install --no-cache-dir -U yt-dlp yt-dlp-threads

# 3. Setup storage permissions and target directories
termux-setup-storage
sleep 2
mkdir -p ~/storage/downloads/Threads
mkdir -p ~/bin

# 4. Create lightweight quick-update command: u-threads
cat << 'EOF' > ~/bin/u-threads
#!/data/data/com.termux/files/usr/bin/bash
echo "[UPDATE - LITE] Updating yt-dlp and Threads plugin..."
pip install --no-cache-dir -U yt-dlp yt-dlp-threads
echo "[DONE] Update completed successfully!"
EOF
chmod +x ~/bin/u-threads

# 5. Configure Android Share menu integration (Direct MP4 without FFmpeg)
cat << 'EOF' > ~/bin/termux-url-opener
#!/data/data/com.termux/files/usr/bin/bash
URL="$1"
if [[ "$URL" == *"threads.net"* || "$URL" == *"threads.com"* ]]; then
    DEST="$HOME/storage/downloads/Threads"
else
    DEST="$HOME/storage/downloads"
fi
mkdir -p "$DEST"
echo "[LITE] Fast downloading MP4 to: $DEST"
yt-dlp -f "b[ext=mp4]/b" -P "$DEST" "$URL"
echo "[SUCCESS] Saved to Gallery (Download/Threads)!"
sleep 2
EOF
chmod +x ~/bin/termux-url-opener

echo "========================================================"
echo "[SUCCESS] LITE Edition setup completed (< 35MB)!"
echo "[HOW TO USE] Open Threads -> Share -> Select Termux"
echo "[SAVE PATH] Internal Storage / Download / Threads"
echo "[UPDATE CMD] Type 'u-threads' anytime in Termux"
echo "========================================================"
