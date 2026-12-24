#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Part I: FULL Edition (High-Capacity Devices + FFmpeg + YTDLnis + u-threads)
# Project: Threads Direct Video Downloader for Android
# Maintainer: Mrs My | GitHub: msrhy131-lab
# License: Free & Open-Source Charity Project
# ==============================================================================

echo "========================================================"
echo "[Part I] Installing Threads Direct Downloader (FULL)"
echo "Maintainer: Mrs My | GitHub: msrhy131-lab"
echo "========================================================"

# 1. Update packages and install Python & FFmpeg
pkg update -y && pkg upgrade -y
pkg install -y python ffmpeg

# 2. Install yt-dlp and Threads extractor plugin
pip install -U yt-dlp yt-dlp-threads

# 3. Setup storage permissions and target directories
termux-setup-storage
sleep 2
mkdir -p ~/storage/downloads/Threads
mkdir -p ~/bin

# 4. Link Threads plugin to YTDLnis (if installed)
PLUGIN_SRC=$(python -c "import yt_dlp_plugins.extractor.threads as t, os; print(os.path.dirname(t.__file__))" 2>/dev/null)
if [ -n "$PLUGIN_SRC" ]; then
    mkdir -p ~/storage/shared/YTDLnis/plugins/yt_dlp_plugins/extractor
    cp -r "$PLUGIN_SRC"/* ~/storage/shared/YTDLnis/plugins/yt_dlp_plugins/extractor/
    echo "[OK] Threads plugin linked to YTDLnis."
fi

# 5. Create quick-update command: u-threads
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

# 6. Configure Android Share menu integration (Share -> Termux)
cat << 'EOF' > ~/bin/termux-url-opener
#!/data/data/com.termux/files/usr/bin/bash
URL="$1"
if [[ "$URL" == *"threads.net"* || "$URL" == *"threads.com"* ]]; then
    DEST="$HOME/storage/downloads/Threads"
else
    DEST="$HOME/storage/downloads"
fi
mkdir -p "$DEST"
echo "[FULL] Downloading best quality to: $DEST"
yt-dlp -P "$DEST" "$URL"
echo "[SUCCESS] Saved to Gallery (Download/Threads)!"
sleep 2
EOF
chmod +x ~/bin/termux-url-opener

echo "========================================================"
echo "[SUCCESS] FULL Edition setup completed!"
echo "[HOW TO USE] Open Threads -> Share -> Select Termux"
echo "[SAVE PATH] Internal Storage / Download / Threads"
echo "[UPDATE CMD] Type 'u-threads' anytime in Termux"
echo "========================================================"
