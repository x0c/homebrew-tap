# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.22/corral-1.0.22-aarch64-apple-darwin.tar.gz"
      sha256 "369c8db41bbac20108de67defcdb1a482969a73545c36616a3d37f30a0beeb92"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.22/corral-1.0.22-x86_64-apple-darwin.tar.gz"
      sha256 "6556f76e394a160bc468e69654a6fa5c033030bbe25c86295626f231d0c614d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.22/corral-1.0.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9baabf92e459ada5400722b1947219516fadab366c86df211abe5f67747787b"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.22/corral-1.0.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9de6ff523d93341481a31688e5397fe413fc4ab3b537dba45b4fe13cb6d506ba"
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
