cask "mac-resource-monitor" do
  version "1.1.11"
  sha256 "994298e54af3e98645e3de8041e94197d5a90d1d4b100ede6edb769133a1b6e0"

  url "https://github.com/NeatMacApps/NeatMonitor/releases/download/v#{version}/NeatMonitor-#{version}.dmg"
  name "NeatMonitor"
  desc "Menu bar resource table: see CPU, memory, and network use, then end apps"
  homepage "https://github.com/NeatMacApps/NeatMonitor"

  depends_on macos: :tahoe

  app "NeatMonitor.app"

  # 包内自带的 mrm 命令行：brew 安装/升级时自动链到 PATH，无需手动装。
  binary "#{appdir}/NeatMonitor.app/Contents/MacOS/mrm", target: "mrm"

  zap trash: [
    "~/Library/Preferences/top.caozc.MacResourceMonitor.plist",
    "~/.local/bin/mrm",
  ]
end
