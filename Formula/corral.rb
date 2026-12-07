# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.24/corral-1.0.24-aarch64-apple-darwin.tar.gz"
      sha256 "dbc22025b5ce7cfdf18d90f516ac20ef8af859e002745999ad5abd9ce1f32171"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.24/corral-1.0.24-x86_64-apple-darwin.tar.gz"
      sha256 "1b979b039ad37ae2a6770b85736351fff016e80650dc3d210687e23e7cdb0f8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.24/corral-1.0.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "567a1f619d31a266b26709e59c5f8efc6de5066bb3adfffd81b44f7df382dbd3"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.24/corral-1.0.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b5b0a0719ed79503c1bdd56f24dea145f13d812f2599046a6cfdb1bfe112e5a"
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
