cask "mac-scroll-inverter" do
  version "1.0.0"
  sha256 "f7587d09f4ec3b1b66809a08225713840f24d0ee7aeed2d043d92683f0db6d2e"

  url "https://github.com/adamskas/mac-scroll-inverter/releases/download/v#{version}/MacScrollInverter-#{version}.dmg"
  name "Mac Scroll Inverter"
  desc "Reverse scroll direction only for external mice while keeping trackpad native"
  homepage "https://github.com/adamskas/mac-scroll-inverter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "MacScrollInverter.app"

  uninstall quit: "dev.skasu.MacScrollInverter"

  zap trash: [
    "~/Library/Caches/dev.skasu.MacScrollInverter",
    "~/Library/Preferences/dev.skasu.MacScrollInverter.plist",
  ]

  caveats <<~EOS
    Mac Scroll Inverter is ad-hoc signed (with Hardened Runtime) and not notarized by Apple.
    If macOS Gatekeeper blocks launching it on first open, run:
      xattr -dr com.apple.quarantine /Applications/MacScrollInverter.app

    Then grant Accessibility permission in:
      System Settings -> Privacy & Security -> Accessibility
    (Because ad-hoc signatures change on each release, re-enable Accessibility after upgrades.)
  EOS
end
