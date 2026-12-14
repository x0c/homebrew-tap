# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.32"
  license "MIT"

  on_macos do
    url "https://github.com/corral-dev/corral-tui/archive/refs/tags/v1.0.32.tar.gz"
    sha256 "ae67255d6afa82c0ae1199f3283329cc4e9bc88adfcfeea28f671b221d8e4952"
    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.32/corral-1.0.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "264201fd8c6af4686b111db1bfcf6e0a728b942f5a986b77d13802f2d0ba4623"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.32/corral-1.0.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97642abc0b659dcef36f468ce1b52c80fe0b78a4e194432e32811b4577dbfdb5"
    end
  end

  depends_on "tmux"

  def install
    if File.exist?("corral") && !File.symlink?("corral") && File.exist?("corral-tui-rs")
      bin.install "corral"
      bin.install "corral-tui-rs"
    elsif File.exist?("corral-rs") && File.exist?("corral-tui-rs")
      bin.install "corral-rs" => "corral"
      bin.install "corral-tui-rs"
    else
      system "cargo", "build", "--release", "--manifest-path", "corral-rs/Cargo.toml", "--bin", "corral-rs", "--bin", "corral-tui-rs"
      bin.install "corral-rs/target/release/corral-rs" => "corral"
      bin.install "corral-rs/target/release/corral-tui-rs"
    end
    bin.install_symlink "corral" => "corral-rs"
    pkgshare.install "plugins" if File.directory?("plugins")
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
