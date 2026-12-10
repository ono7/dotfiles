#!/bin/bash

set -euox pipefail

log() {
  printf '\n%s - %s\n\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"
}

log "$0"

# Disable prompting to use new exteral drives as Time Machine volume
# defaults write com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true

# Hide external hard drives on desktop
# defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool false

# Hide hard drives on desktop
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool false

# Hide removable media hard drives on desktop
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool false

# Hide mounted servers on desktop
defaults write com.apple.finder ShowMountedServersOnDesktop -bool false

# Hide icons on desktop
# defaults write com.apple.finder CreateDesktop -bool false

# Avoid creating .DS_Store files on network volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Group windows by application in Mission Control
defaults write com.apple.dock expose-group-apps -bool true

# Show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Show hidden files inside the finder
defaults write com.apple.finder "AppleShowAllFiles" -bool true

# Show Status Bar
defaults write com.apple.finder "ShowStatusBar" -bool true

# Do not show warning when changing the file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Set search scope to current folder
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Save screenshots in PNG format (other options: BMP, GIF, JPG, PDF, TIFF)
defaults write com.apple.screencapture type -string "png"

# Set fast key repeat rate (smaller number = faster repeat)
defaults write -g KeyRepeat -int 1
#
## Set short delay until key repeat (smaller number = shorter delay)
defaults write -g InitialKeyRepeat -int 10

# Disable Finder animations
# defaults write com.apple.finder DisableAllAnimations -bool true
killall Finder

# Disable Dock autohide delay and animation
# defaults write com.apple.Dock autohide-delay -float 0
# defaults write com.apple.dock autohide-time-modifier -int 0

# Disable Slow Keys accessibility feature (can cause delay)
defaults write com.apple.universalaccess slowKeys -bool false || echo "DONE"

# Set weekly software update checks
# defaults write com.apple.SoftwareUpdate ScheduleFrequency -int 7

# Set Desktop as the default location for new Finder windows
# For other paths, use `PfLo` and `file:///full/path/here/`
defaults write com.apple.finder NewWindowTarget -string "PfHm"
defaults write com.apple.finder NewWindowTargetPath -string "file:///${HOME}/"

# Enable the Develop menu and the Web Inspector in Safari
# defaults write com.apple.Safari IncludeDevelopMenu -bool true
# defaults write com.apple.Safari WebKitDeveloperExtrasEnabledPreferenceKey -bool true
# defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled -bool true

# Add a context menu item for showing the Web Inspector in web views
defaults write NSGlobalDomain WebKitDeveloperExtras -bool true

# Have the Dock show only active apps
defaults write com.apple.dock static-only -bool false
# defaults write com.apple.dock static-only -bool false

# Set Dock autohide
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock largesize -float 74
defaults write com.apple.dock "minimize-to-application" -int 1
defaults write com.apple.dock tilesize -float 54

# finder, default to list view
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# save screenshots to desktop
mkdir -p ~/screenshots
defaults write com.apple.screencapture location ~/screenshots

# Secondary click in external mouse
# defaults write com.apple.AppleMultitouchMouse MouseButtonMode -string "TwoButton"

# trackpad tap-to-click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# safari full url
# TODO(jlima): fix this does not work on some builds
# defaults write com.apple.Safari ShowFullURLInSmartSearchField -bool true

# faster input
defaults write -g KeyRepeat -int 1
defaults write -g InitialKeyRepeat -int 10

# disable press and hold
defaults write -g ApplePressAndHoldEnabled -bool false

# disable press and hold characters
defaults write -g ApplePressAndHoldEnabled -bool false

# disable font smoothing, makes text more blurry on macos
defaults -currentHost write -g AppleFontSmoothing -int 0

# remove all pinned apps
defaults write com.apple.dock persistent-apps -array && killall Dock

# Disable startup sound
# sudo nvram SystemAudioVolume=%01

# prevent macos from becoming a airplay target
# and fix latency network latency over wifi
defaults write com.apple.sharingd DiscoverableMode -string "Off"
defaults write com.apple.NetworkBrowser DisableAirDrop -bool true
defaults write com.apple.coreservices.useractivityd ActivityAdvertisingAllowed -bool false
defaults write com.apple.coreservices.useractivityd ActivityReceivingAllowed -bool false
defaults -currentHost write com.apple.controlcenter AirplayReceiverEnabled -bool false

# disable click desktop to show windows
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false

# fast dock
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.5
defaults write com.apple.dock no-bouncing -bool false
#defaults write com.apple.dock expose-animation-duration -float 0.1

# move dock to the righs
defaults write com.apple.dock orientation -string "bottom"

# faster dock effect
defaults write com.apple.dock mineffect -string "scale"

# search current folder by default in finder
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# prevent DS_Store pollution
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Disable smart quotes, smart dashes, and auto-capitalization: Prevents macOS
# from silently corrupting code snippets, JSON, or CLI flags pasted into notes
# or messaging apps.
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# enable raw mouse support, for gaming
defaults write -g com.apple.mouse.scaling -float -1

# menu bar icon spacing
defaults -currentHost write -globalDomain NSStatusItemSpacing -int 6
defaults -currentHost write -globalDomain NSStatusItemSelectionPadding -int 6

# undo menu bar icon spacing
# defaults -currentHost delete -globalDomain NSStatusItemSpacing
# defaults -currentHost delete -globalDomain NSStatusItemSelectionPadding

# Disable automatic Spaces rearrangement: Stops macOS from shuffling your
# virtual desktops based on most recent usage.
# defaults write com.apple.dock mru-spaces -bool false
killall sharingd useractivityd rapportd Dock 2>/dev/null || echo "Done"


# you can test this with
# sudo ping -f -c 500 198.18.0.10

