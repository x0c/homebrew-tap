# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.4/corral-1.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "62d9d2dfc948217be310a3be9311c66535e68dbf1eeb76a45f4764d071c31d5e"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.4/corral-1.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "d834be8cf8212521ac30f52301f9ed9e520f5caf8b9e421bedb802249aced2d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.4/corral-1.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "282157fe367d8484e3d07ef1add926d5df37a8d47677600b3f2f1835bf6dcbe2"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.4/corral-1.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf649fe3870e169011a3fda1042923c38f2a126f593a6915a169708c3fc1f2b2"
    end
  end

  depends_on "tmux"

  def install
    if File.exist?("corral") && !File.symlink?("corral")
      bin.install "corral"
    else
      bin.install "corral-rs" => "corral"
    end
    bin.install "corral-tui-rs"
    bin.install_symlink "corral" => "corral-rs"
    pkgshare.install "plugins" if File.directory?("plugins")
    if OS.mac?
      system "/usr/bin/codesign", "--verify", "--strict",
        "-R=identifier \"com.caozc.corral.cli\" and anchor apple generic and certificate leaf[field.1.2.840.113635.100.6.1.13] exists",
        (bin/"corral").to_s
    end
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
