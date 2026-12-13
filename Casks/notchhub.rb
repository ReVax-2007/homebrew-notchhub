cask "notchhub" do
  version "0.4.0"
  sha256 "720f50b831b653082f4ea4d6e51f3dcf5606714096761ae7dc4cd63362bf4498"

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
