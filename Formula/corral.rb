# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.29/corral-1.0.29-aarch64-apple-darwin.tar.gz"
      sha256 "bcc4bba803479211f9468e86b1bb4794bf6cc116c09a05cf7afb428cfe4e1a8b"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.29/corral-1.0.29-x86_64-apple-darwin.tar.gz"
      sha256 "147d7f4ba9a4da0886cde8666cb4ae846ae2ed423f489a5b456483b1ae641f44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.29/corral-1.0.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f70d42272a4eea0d508ad0731532b5c45dae11e7be0b0dd78bb21477baa1a8e"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.29/corral-1.0.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a874e9806f83bc6c345e0571f1d9cd92ac8e7088378032470ca709fe078c9326"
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
