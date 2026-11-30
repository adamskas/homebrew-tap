# Homebrew Tap (`adamskas/tap`)

Homebrew casks for [skasu.dev](https://skasu.dev) macOS utilities.

## Available Casks

### Mac Scroll Inverter

Reverse scroll direction only for external mice while keeping your MacBook trackpad native. Free, Apache-2.0 licensed, 100% local & offline.

```bash
brew install --cask adamskas/tap/mac-scroll-inverter
```

> **Gatekeeper note (ad-hoc signed):** Prebuilt releases are ad-hoc signed with Hardened Runtime (not notarized with an Apple Developer ID). If macOS blocks launching the app on first open, run:
> ```bash
> xattr -dr com.apple.quarantine /Applications/MacScrollInverter.app
> ```

Repository: https://github.com/adamskas/mac-scroll-inverter
