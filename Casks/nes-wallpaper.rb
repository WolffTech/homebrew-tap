cask "nes-wallpaper" do
  version "1.4.1"
  sha256 "2690bc77fc66496e18fd442d0b05677060100b94ea520b319bb88e9a7cb90b20"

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
