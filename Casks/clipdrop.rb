cask "clipdrop" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.8"
  sha256 arm:   "7823eb693ff583d9efc24d68d8cae391903b90009b2777828b4168dbe77cdd82",
         intel: "5b1e888aa0508b841840b56c946a6c3c73da6d396ae03506882da5b8e74c5e2f"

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
  depends_on macos: ">= :monterey"

  app "ClipDrop.app"

  caveats <<~EOS
    ClipDrop isn't notarized by Apple yet, so macOS asks the first time it opens. On macOS 15 and later,
    open ClipDrop, then click Open Anyway in System Settings > Privacy & Security. On earlier versions,
    right-click ClipDrop in Applications, choose Open, then Open again.
  EOS

  zap trash: [
    "~/Library/Application Support/ClipDrop",
    "~/Library/Preferences/com.clipdrop.app.plist",
  ]
end
