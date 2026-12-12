cask "nes-wallpaper" do
  version "1.4.0"
  sha256 "c51eb668eb68d119158286611534ae4d10d6e426995f9d3dd1026e49d7280d91"

  url "https://github.com/WolffTech/nes-wallpaper/releases/download/v#{version}/NES-Wallpaper-#{version}.dmg"
  name "NES Wallpaper"
  desc "Animated NES gameplay wallpaper and companion screensaver"
  homepage "https://github.com/WolffTech/nes-wallpaper"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NES Wallpaper.app"

  uninstall quit: "com.ubernes.wallpaper"

  zap trash: [
    "~/Library/Application Support/nes-wallpaper",
    "~/Library/Preferences/com.ubernes.wallpaper.plist",
    "~/Library/Screen Savers/NES Wallpaper.saver",
  ]
end
