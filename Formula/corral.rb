# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.0.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.28/corral-1.0.28-aarch64-apple-darwin.tar.gz"
      sha256 "6f2ea33574bc110bfd10118675f235094f88c59dbf5b7984309377a62b91ff2d"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.28/corral-1.0.28-x86_64-apple-darwin.tar.gz"
      sha256 "a61d3196dee507aaa1d43961c5d4086ee916ef2d70649c0ce431c8b86eb21312"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.28/corral-1.0.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8fdb9175f121795684ad9520036224a0673100c7d14a66dcdc923d5d0fa8c32"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.0.28/corral-1.0.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d9cbc5675c8c0e5c5e7a33cafc7c8678decca2692152704aaa436a7e4ce0446"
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
