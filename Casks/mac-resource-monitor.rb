cask "mac-resource-monitor" do
  version "1.1.10"
  sha256 "67bf75df9d080853d236c1eaad2c346e44ee3db466c2fc1955d43a479a9ac174"

  url "https://github.com/NeatMacApps/NeatMonitor/releases/download/v#{version}/Mac-Resource-Monitor-#{version}.dmg"
  name "NeatMonitor"
  desc "Menu bar resource table: see CPU, memory, and network use, then end apps"
  homepage "https://github.com/NeatMacApps/NeatMonitor"

  depends_on macos: :tahoe

  app "Mac Resource Monitor.app"

  # 包内自带的 mrm 命令行：brew 安装/升级时自动链到 PATH，无需手动装。
  binary "#{appdir}/Mac Resource Monitor.app/Contents/MacOS/mrm", target: "mrm"

  zap trash: [
    "~/Library/Preferences/top.caozc.MacResourceMonitor.plist",
    "~/.local/bin/mrm",
  ]
end
