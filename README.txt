SEER UI-ONLY THEOS PROJECT

For your own test iOS app only. This is a visual UI demo: it does not contain
game cheats, memory editing, bypasses, anti-ban functions, or third-party game
targeting.

Features:
- Key login screen
- Demo key: SEER-2026
- After unlock, double-tap to show/hide the menu
- Black + purple design
- @Seercheatz72 branding
- Switches are visual only

Before building:
1. Open SEERUIDemo.plist.
2. Replace com.example.ownapp with the bundle ID of YOUR OWN test app.
3. Build on a supported Theos environment with: make package

The hard-coded demo key is not secure authentication. This source may need
minor adjustments for the target app's scene/window setup and toolchain.
