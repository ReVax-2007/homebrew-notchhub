cask "notchhub" do
  version "0.3.0"
  sha256 "37257eb0441ce53a1a529e77a146154e3c47a43f0d8c1089621447c2ae1455fc"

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
