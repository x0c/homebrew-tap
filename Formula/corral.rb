# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.2/corral-1.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "1cac24724a0227b6ce4bbfc4866e583b7d0a97c6d1d3448f446de6fdda75f90f"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.2/corral-1.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "464b16a1230044b5a1c2e353ab521963d7ea1831f7cabb5915a7383b20d8bcf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.2/corral-1.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bcccbc6cfe3a86f1077888bb69001d068aa54b10964d46f158648aab11e4717c"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.2/corral-1.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e909c4315ce95223799085b5f7576b9d2d3f9cd9b82813e0af53248dc16cd62"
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
