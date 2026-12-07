# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.25/corral-1.0.25-aarch64-apple-darwin.tar.gz"
      sha256 "57f7bb7c9b45fb429978dacc620fbaedca62e70fcc3035a5f1184d8404b624c2"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.25/corral-1.0.25-x86_64-apple-darwin.tar.gz"
      sha256 "87255fe445c570ba98d674550d3a88bdf1bc89efba9a5521109f52027dea58de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.25/corral-1.0.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "854d23971efd1badc29e2f791b15c6945aafa9414f6da33894e079174c2357a9"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.25/corral-1.0.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25d244fd888ef4a3a8f171d1153438d6cec9b052fb5542c941d174e648342cd8"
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
