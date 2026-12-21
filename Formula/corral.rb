# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.3/corral-1.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "4ac52016b2b2276fa4c63fc0d305ffe5df51d1f351c2e95a3ab624feda5cfe9f"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.3/corral-1.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "43fec9ba47c30843419ecf151171873a700cfeeaaf59920b9c0f486b0e6870a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.3/corral-1.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4cc236e3f5523747d39a5d00720f1bd6c7cdaa0a7507c99419d256d88ddee1e"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.3/corral-1.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e70a7ede5a1ab346d839934bb326e655bb71bf690e6be35b4e797cd5fa828c17"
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
