cask "neatmonitor" do
  version "1.1.12"
  sha256 "68c1f5383ba7b5afc2952c83a39cc9ee44a538a8016a29e7a27dd6425c407069"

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
