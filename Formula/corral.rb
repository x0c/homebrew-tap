# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.34"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.34/corral-1.0.34-aarch64-apple-darwin.tar.gz"
      sha256 "a6184f06bdfd25d4f3e2e147a486573f5ace0435ebfc933292300ddf607d1fea"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.34/corral-1.0.34-x86_64-apple-darwin.tar.gz"
      sha256 "cf96bbaf9eb506691e632b327e2f6f33b4bf6419976912ef628e06a027ecdb25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.34/corral-1.0.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e130b46993b34703af9a6baf453abe353e172b125bc84c4aa0e1170f937bb02"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.34/corral-1.0.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19e7c65a2d32402381e468498c742a1a1bdc5983e1cf99ba1648c8055d12f8af"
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
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
