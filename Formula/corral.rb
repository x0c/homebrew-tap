# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.20/corral-1.0.20-aarch64-apple-darwin.tar.gz"
      sha256 "b3907ab31f137fcd4dc71c4e9156dff8f8d9c08a0ee19cbac60dadce1ba396a9"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.20/corral-1.0.20-x86_64-apple-darwin.tar.gz"
      sha256 "e4703acdea988db5f87ceb5ac85d9daa22fc0bf37d2aca30e6489bcf1d5c9be9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.20/corral-1.0.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef0f26f5e3406d5372953b4a7a491f6076625d1c14da5157fca07aa610eae523"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.20/corral-1.0.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56a23ca773ec3d431cf20447574bec3ffcd461b007336b9c007d9304b6374a34"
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
