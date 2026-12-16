royaltsx)
    name="Royal TSX"
    type="dmg"
    sparkleData=$(curl -fsL "https://royaltsx-v6.royalapps.com/updates_stable")
    # printf, not echo: zsh's echo stops at a backslash sequence in the feed's release notes.
    # The first item can announce a newer major version with no download (Royal TSX 26,
    # 2026-12-11), so read the version and download from the first item that has a download.
    downloadURL=$(printf '%s' "$sparkleData" | xpath '(//rss/channel/item[enclosure/@url])[1]/enclosure/@url' 2>/dev/null | cut -d '"' -f 2)
    appNewVersion=$(printf '%s' "$sparkleData" | xpath '(//rss/channel/item[enclosure/@url])[1]/enclosure/@sparkle:shortVersionString' 2>/dev/null | cut -d '"' -f 2)
    expectedTeamID="VXP8K9EDP6"
    ;;
