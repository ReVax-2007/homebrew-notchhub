cask "notchhub" do
  version "0.4.3"
  sha256 "e23eef2f21d13efffbac23b0bb863c5f078890abda55077426915642fdc42567"

  url "https://github.com/ReVax-2007/NotchHub/releases/download/v#{version}/NotchHub-#{version}.dmg"
  name "NotchHub"
  desc "Tray in the camera notch for AI limits, menu bar items, media and calendar"
  homepage "https://github.com/ReVax-2007/NotchHub"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NotchHub.app"

  # Quitting brings back the menu bar items NotchHub was hiding.
  uninstall quit: "dev.notchhub.NotchHub"

  zap trash: [
    "~/Library/Application Support/NotchHub",
    "~/Library/Preferences/dev.notchhub.NotchHub.plist",
  ]

  caveats <<~EOS
    NotchHub isn't notarized, so macOS blocks its first launch. To open it:
      https://github.com/ReVax-2007/homebrew-notchhub#first-launch

    To remove everything, including its Claude Code and Codex hooks and its
    privacy permissions, use Settings > General > Uninstall NotchHub before
    `brew uninstall --cask --zap notchhub`.
  EOS
end
