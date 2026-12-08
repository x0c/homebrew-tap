# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.27/corral-1.0.27-aarch64-apple-darwin.tar.gz"
      sha256 "c06ec31ae535b6020b0fe8c25aaa5150a31fb0acee94319b651b2c574345f5f3"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.27/corral-1.0.27-x86_64-apple-darwin.tar.gz"
      sha256 "5bf6cf1e50b0e6aff5b2a3a6711016ab0260a8dbb334a08415f38ca79938ba0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.27/corral-1.0.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64bf73c17a31770ea438f1b7425438e78bbe0c4ade468792995e97c9aaa92720"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.27/corral-1.0.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51552fcd3d17ffa3454cf1c2f724985fd8971c2fe4015358ca075823ad09dfe8"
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
