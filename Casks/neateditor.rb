cask "neateditor" do
  version "1.0.38"
  sha256 "643eae3513a252fa9107155965b58c189e506cd02785f6f29cc7d29dbf9e8968"

  url "https://github.com/NeatMacApps/NeatEditor/releases/download/v#{version}/NeatEditor-#{version}.dmg"
  name "NeatEditor"
  desc "Fast, native plain-text and Markdown notepad for Mac"
  homepage "https://github.com/NeatMacApps/NeatEditor"

  auto_updates true
  depends_on macos: :tahoe

  app "NeatEditor.app"

  uninstall quit: "com.x0c.NeatEditor"
end
