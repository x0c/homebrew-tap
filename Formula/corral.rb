# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.30/corral-1.0.30-aarch64-apple-darwin.tar.gz"
      sha256 "f4e9329cd7380ae66abb2a1ada368a0356778fcd5afa46b402a0839cee804f83"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.30/corral-1.0.30-x86_64-apple-darwin.tar.gz"
      sha256 "ec2ebe9a80561a31c0404219d347090acb332c69e186c646627481147cb22de0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.30/corral-1.0.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54b72c7ed8ee5c46679ca0f0bb40bd1e37f81698df689b5928e52f495ef7520b"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.30/corral-1.0.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca673e1d607dc57805363c0a010645c359888facc76353049317b4e3fba40b8e"
    end
  end

  depends_on "tmux"

  def install
    bin.install "corral-rs"
    bin.install "corral-tui-rs"
    bin.install_symlink "corral-rs" => "corral"
    pkgshare.install "plugins" if File.directory?("plugins")
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
