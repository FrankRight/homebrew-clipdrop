cask "clipdrop" do
  arch arm: "arm64", intel: "x86_64"

  version "3.0.0"
  sha256 arm:   "32df467d4833708b0567584a5d9931fd743b96f79c16d25b8a2ac26046f11de6",
         intel: "11d8ca1f782cda19f53b976389d0e5b95d9b98709300625ffc696d8772825d2e"

  url "https://github.com/FrankRight/clipdrop-releases/releases/download/v#{version}/ClipDrop-#{version}-macOS-#{arch}.dmg",
      verified: "github.com/FrankRight/clipdrop-releases/"
  name "ClipDrop"
  desc "Save videos and music from YouTube, TikTok, Instagram, Facebook and X"
  homepage "https://clip-drop.xyz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "ClipDrop.app"

  zap trash: [
    "~/Library/Application Support/ClipDrop",
    "~/Library/Preferences/com.clipdrop.app.plist",
  ]

  caveats <<~EOS
    ClipDrop isn't notarized by Apple yet, so macOS asks the first time it opens. On macOS 15 and later,
    open ClipDrop, then click Open Anyway in System Settings > Privacy & Security. On earlier versions,
    right-click ClipDrop in Applications, choose Open, then Open again.
  EOS
end
