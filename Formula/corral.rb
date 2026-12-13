# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.31/corral-1.0.31-aarch64-apple-darwin.tar.gz"
      sha256 "e829e7e7a285bf4deee2904e613144fef2d0d355dade19b5180fb27c6eca4f2f"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.31/corral-1.0.31-x86_64-apple-darwin.tar.gz"
      sha256 "e760b183a4ef6d0edae4bd38fc662c3a81438a6a92d15ef0e8ad472ae330c093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.31/corral-1.0.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bcc4a97fb286bc2d02d812bc57ba6ba13cdfcdb7c16119cff6fa140eadb89bdf"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.31/corral-1.0.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d793fe3bb95caca050a9cac848a71ca03472fcc60e111e47921c14f65d9d01d6"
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
