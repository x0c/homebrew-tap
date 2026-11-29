cask "handy-switch" do
  version "1.0.23"
  sha256 "54f5f811eb35ed932c9f1af969bc81744dd70e460796c9baba21e16db04b51fa"

  url "https://github.com/NeatMacApps/NeatSwitch/releases/download/v#{version}/NeatSwitch-#{version}.dmg"
  name "NeatSwitch"
  desc "Minimal macOS menu bar toggles for everyday Mac habits"
  homepage "https://github.com/NeatMacApps/NeatSwitch"

  depends_on macos: :sonoma

  app "NeatSwitch.app"

  zap trash: [
    "~/Library/Preferences/top.caozc.HandySwitch.plist",
  ]
end
