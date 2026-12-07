# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.26/corral-1.0.26-aarch64-apple-darwin.tar.gz"
      sha256 "d1550b2a580a30ed7039f03ffa846ee472af863b0c98b32349722fa452793e7f"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.26/corral-1.0.26-x86_64-apple-darwin.tar.gz"
      sha256 "dcc72847bc9c3c2a69da7151454d021af227d34b0a3bf09fccc3a89ae71d3953"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.26/corral-1.0.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac76fb6c1da40b9f24b87f71b32433dafa8c92cd1d475143985fac215b097ce2"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.26/corral-1.0.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25452689cb796f164fde49da70604c7a99100c4936be2d9c585885b51778bad6"
    end
  end

  depends_on "tmux"

  def install
    bin.install "corral-rs"
    bin.install "corral-tui-rs"
    bin.install_symlink "corral-rs" => "corral"
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
