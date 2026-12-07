# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.23/corral-1.0.23-aarch64-apple-darwin.tar.gz"
      sha256 "7470e2bd3db94b5907bb665275dcf950ed0f140313ed4e68325544857900ba6a"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.23/corral-1.0.23-x86_64-apple-darwin.tar.gz"
      sha256 "ae55157cb1669d820dc318c64e9be990185e3965a85b8579516f2382730bdf1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.23/corral-1.0.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3c77fb633585e39c9dc1fcada714f9e292faa5e882ff548a653aa305b6e13a9"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.23/corral-1.0.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d760f695dc47fd53dbca1de7a7c203511cb4aec2f6d480d24e90f30be6fc1214"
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
