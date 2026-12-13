#!/usr/bin/env bash

# Set up preferences

GIT_DIR="$HOME/git"
BOOTSTRAP_REPO_NAME="bootstrap"

# MAC PREFERENCES

# Disable the Character Accent Menu and Enable Key Repeat
defaults write -globalDomain ApplePressAndHoldEnabled -bool false

# Keep the input shortcuts available unless Caps Lock can switch languages.
if osascript -l JavaScript <<'JS'
ObjC.import('Carbon')
ObjC.bindFunction('TISIsRomanSwitchAllowed', ['bool', []])
ObjC.bindFunction('TISIsRomanSwitchEnabled', ['bool', []])
if (!$.TISIsRomanSwitchAllowed()) throw Error('Add ABC and Chinese Pinyin first')
if (!$.TISIsRomanSwitchEnabled()) {
    ObjC.bindFunction('TISSetRomanSwitchState', ['void', ['bool']])
    $.TISSetRomanSwitchState(true)
}
if (!$.TISIsRomanSwitchEnabled()) throw Error('Caps Lock switching is unavailable')
JS
then
    # Disable Ctrl+Space (60) and Ctrl+Option+Space (61) switching input sources
    defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 60 \
        "<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>262144</integer></array><key>type</key><string>standard</string></dict></dict>"
    defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 61 \
        "<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>786432</integer></array><key>type</key><string>standard</string></dict></dict>"
else
    echo "WARNING: Caps Lock switching unavailable. Keeping input shortcuts." >&2
fi

# Expand save panel by default
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true

# Show all file extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Set the keyboard repeat delay and interval
defaults write NSGlobalDomain InitialKeyRepeat -int 25
defaults write NSGlobalDomain KeyRepeat -int 3

# Full Keyboard Access
# In windows and dialogs, press Tab to move keyboard focus between:
# 1 : Text boxes and lists only
# 3 : All controls
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# Don't use smart quotes
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false

# Disable automatic period substitution
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# Disable automatic capitalization
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false

# Disable auto-correct
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Enable tap to click for the trackpad
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Open notification center with the trackpad (3 = yes, 0 = no)
defaults write com.apple.AppleMultitouchTrackpad TrackpadTwoFingerFromRightEdgeSwipeGesture -int 3
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadTwoFingerFromRightEdgeSwipeGesture -int 3

# Trackpad haptic feedback
# 0: Light
# 1: Medium
# 2: Firm
defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 0
defaults write com.apple.AppleMultitouchTrackpad SecondClickThreshold -int 0

# Use three fingers for dragging and four for switching Spaces and Mission Control
for pad in com.apple.AppleMultitouchTrackpad com.apple.driver.AppleBluetoothMultitouch.trackpad; do
    defaults write "$pad" Dragging -bool false
    defaults write "$pad" DragLock -bool false
    defaults write "$pad" TrackpadThreeFingerDrag -bool true
    for axis in Horiz Vert; do
        defaults write "$pad" "TrackpadThreeFinger${axis}SwipeGesture" -int 0
        defaults write "$pad" "TrackpadFourFinger${axis}SwipeGesture" -int 2
    done
done

# Enable Force Click, set trackpad speed and disable natural scrolling
defaults write -g com.apple.trackpad.forceClick -bool true
defaults write -g com.apple.swipescrolldirection -bool false
defaults write -globalDomain com.apple.trackpad.scaling -float 1.0

# Move spaces when opening an App
defaults write -g AppleSpacesSwitchOnActivate -bool true

# Set 'home' as the default location for new Finder windows
# For other paths, use `PfLo` and `file:///full/path/here/`
defaults write com.apple.finder NewWindowTarget -string "PfLo"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME"

# Avoid .DS_Store on network and USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Remove items from the trash after 30 days
defaults write com.apple.finder FXRemoveOldTrashItems -bool true

# Save screenshots to Downloads to keep the Desktop clean
mkdir -p "$HOME/Downloads"
defaults write com.apple.screencapture disable-shadow -bool true
defaults write com.apple.screencapture location -string "$HOME/Downloads"
defaults write com.apple.screencapture location-screenshot -string "$HOME/Downloads"
defaults write com.apple.screencapture location-screenrecording -string "$HOME/Downloads"

# When doing a search, search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Disable the warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Use list view in all Finder windows by default
# Four-letter codes for the other view modes: `icnv`, `clmv`, `Flwv`
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Show the status bar in Finder
defaults write com.apple.finder ShowStatusBar -bool true

# Show the path bar in Finder
defaults write com.apple.finder ShowPathbar -bool true

# Show folders at the top
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Hide widgets
defaults write com.apple.WindowManager StandardHideWidgets -bool true
defaults write com.apple.WindowManager StageManagerHideWidgets -bool true

# Only reveal the desktop on wallpaper clicks in Stage Manager
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false

# Switch appearance automatically and save new documents locally
defaults write -g AppleInterfaceStyleSwitchesAutomatically -bool true
defaults write -g NSDocumentSaveNewDocumentsToCloud -bool false

# Show battery percentage, date, weekday and 24-hour time
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true
defaults write -g AppleICUForce24HourTime -bool true
defaults write com.apple.menuextra.clock Show24Hour -bool true
defaults write com.apple.menuextra.clock ShowAMPM -bool false
defaults write com.apple.menuextra.clock ShowDate -int 1
defaults write com.apple.menuextra.clock ShowDayOfWeek -bool true
defaults write com.apple.menuextra.clock ShowSeconds -bool false


# APP PREFERENCES

# Use plain text for TextEdit app
textedit="$HOME/Library/Containers/com.apple.TextEdit/Data/Library/Preferences/com.apple.TextEdit.plist"
if [ ! -f "$textedit" ]; then textedit=com.apple.TextEdit; fi
if ! defaults write "$textedit" RichText -bool false 2> /dev/null; then
    echo "WARNING: could not set TextEdit to plain text, the terminal needs" >&2
    echo "Full Disk Access (System Settings > Privacy & Security)" >&2
fi

# Enable login startup only when creating the first AeroSpace configuration
template="/Applications/AeroSpace.app/Contents/Resources/default-config.toml"
aero="${XDG_CONFIG_HOME:-$HOME/.config}/aerospace/aerospace.toml"
if [ -f "$template" ] && [ ! -e "$HOME/.aerospace.toml" ] && [ ! -e "$aero" ] && [ ! -L "$aero" ]; then
    mkdir -p "$(dirname "$aero")"
    sed 's/^start-at-login = false$/start-at-login = true/' "$template" > "$aero"
fi

# Restore terminal settings on a fresh machine. Never replace local edits.
base="${1:-$GIT_DIR/$BOOTSTRAP_REPO_NAME}"
for config in kitty/kitty.conf fish/config.fish; do
    dest="$HOME/.config/$config"
    if [ ! -e "$dest" ] && [ ! -L "$dest" ]; then
        mkdir -p "$(dirname "$dest")"
        cp "$base/$config" "$dest"
    fi
done

# Generate presets without changing kitty.conf or leaving partial downloads.
generate_theme() {
    local dest="$HOME/.config/$1" tmp
    shift
    if [ -e "$dest" ] || [ -L "$dest" ]; then return 0; fi
    tmp="$(mktemp "$dest.XXXXXX")" || return 1
    if "$@" > "$tmp" && [ -s "$tmp" ]; then
        mv -n "$tmp" "$dest"
    else
        rm "$tmp"
        echo "Could not generate $dest. Check installed tools and connectivity, then rerun preferences.sh." >&2
    fi
}
generate_theme starship.toml starship preset catppuccin-powerline
generate_theme kitty/current-theme.conf kitten themes --dump-theme Catppuccin-Mocha


# APPLY

/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

for app in Finder SystemUIServer WindowManager; do
    killall "$app" 2> /dev/null || true
done
