# Pocket Test

A tiny iPhone app that checks the build-from-Windows route: touch, vibration,
motion sensors and saved data.

## Build

1. Push this folder to a **public** GitHub repository (standard Mac runners are free there).
2. Open the **Actions** tab and wait for "Build iOS app" to finish.
3. Open the finished run and download **PocketTest-ipa**. Unzip it to get `PocketTest.ipa`.

## Install from Windows

1. Install Sideloadly from sideloadly.io, plus iTunes and iCloud from Apple's
   website (not the Microsoft Store versions).
2. Plug in the iPhone, unlock it and tap **Trust**.
3. Drag `PocketTest.ipa` into Sideloadly, enter your Apple ID and press **Start**.
4. On the iPhone, open Settings > General > VPN & Device Management and trust your Apple ID.
5. Turn on Settings > Privacy & Security > Developer Mode, then restart the phone.

With a free Apple ID the app stops opening after 7 days. Install it again to renew it.
