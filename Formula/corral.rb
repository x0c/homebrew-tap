# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.21/corral-1.0.21-aarch64-apple-darwin.tar.gz"
      sha256 "ca4ff370ece10ca04f9c10fae20aeb7c40a0b80235ea000808cf4e57941cc909"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.21/corral-1.0.21-x86_64-apple-darwin.tar.gz"
      sha256 "5c21782d62093675ca41f361686a4cc8c7a0efded704cf8eba62ac3bbfb0abd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.21/corral-1.0.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9217e5d9e2cabe8eaa92dc8eb6bf833d31bd20e7f5776cfe806dda69e02956f"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.21/corral-1.0.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9859af842a50f3108451ad6e8f12603cbce5061622baab603c6a8e849b7137a4"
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
