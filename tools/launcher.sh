#!/bin/bash
# ==============================================================================
#  Application Launcher @@VERSION@@ (@@DATE@@)
#  Boot-time menu for the mclocks Pi: pick yt-news, mclocks, reboot or quit.
# ==============================================================================

# Stamped by release.yml on tag push. An unstamped copy (run from the repo)
# still holds the placeholders, so show "dev" instead. The case patterns use
# "@@*" rather than the full placeholder, so the release sed leaves them alone.
VERSION="@@VERSION@@"
DATE="@@DATE@@"
case "$VERSION" in @@*) VERSION="dev" ;; esac
case "$DATE"    in @@*) DATE="unreleased" ;; esac

# Version of the mclocks that is actually installed. install.sh can update it
# independently of this launcher, so read it from the installed file.
mclocks_version() {
    sed -n 's/^VERSION = "\(.*\)"$/\1/p' /usr/local/lib/mclocks/mclocks.py 2>/dev/null
}

while true; do

MCLOCKS_VER=$(mclocks_version)

# Version goes in --backtitle (top-left of the screen): whiptail has no
# footer option, and the title stays short and readable.
CHOICE=$(whiptail \
    --backtitle "Application Launcher $VERSION ($DATE)" \
    --title "Application Launcher" \
    --menu "Select application" \
    15 56 6 \
    yt-news "    YouTube New Channel Player" \
    mclocks "    Multi-timezone World Clock ${MCLOCKS_VER:-?}" \
    Reboot  "    Reboot the System" \
    Quit    "    Exit Launcher" \
    3>&1 1>&2 2>&3)

clear

case "$CHOICE" in
    yt-news)
        /usr/local/bin/yt-news
        ;;
    mclocks)
        /usr/local/bin/mclocks
        ;;
    Reboot)
        sudo reboot now
        ;;
    Quit)
        exit 0
        ;;
esac

done
