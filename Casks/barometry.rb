cask "barometry" do
  version "1.3.1"
  sha256 "559779d80a42b59744169fa8b0b2004de423fd1c061435363e36e435005159f0"

  url "https://github.com/WolffTech/barometry/releases/download/v#{version}/Barometry-#{version}.dmg"
  name "Barometry"
  desc "Live system stats in the menu bar with a detailed dashboard"
  homepage "https://github.com/WolffTech/barometry"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Barometry.app"

  uninstall quit: "tech.wolff.barometry"

  zap trash: "~/Library/Preferences/tech.wolff.barometry.plist"
end
