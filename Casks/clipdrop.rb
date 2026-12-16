cask "clipdrop" do
  arch arm: "arm64", intel: "x86_64"

  version "3.1.0"
  sha256 arm:   "1ef6d066a272f60c630b140b74f58ce859fbff832fa473b16e654b361756e1a6",
         intel: "eef7890273afe4e543efbf5f7df1a15817acc63bf3c305c239d935828dfbdfa0"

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
