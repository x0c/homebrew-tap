# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.33"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.33/corral-1.0.33-aarch64-apple-darwin.tar.gz"
      sha256 "3292cd0cd7af95c1be1420bdb0c72b49478b2ee0b07bb85206bb0b69790ff07f"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.33/corral-1.0.33-x86_64-apple-darwin.tar.gz"
      sha256 "bee4cabf5608690dab2abae35232c8eea081861d4d977d77b362aee2d7e5a189"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.33/corral-1.0.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "baf1dc71afbdf28281d3c1bc3051085db30ea100f591dd837d55ca0a698e7ea1"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.33/corral-1.0.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae5abb51a26cabd39c24cca549efa336698eee3dd463f4d8761a12b627afb07b"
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
