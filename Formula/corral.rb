# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.1/corral-1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "b27271b0e6211e146ba55f778eaf26ab8c9fa4a40c23fb97ae2d53ec6630f462"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.1/corral-1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "226082540d448f61cd3208902e84a79267d5ce33ed971d8203415465d1289e98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.1/corral-1.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c057d7b20cac6839f9eab924ffad57fa3d83c88bbd13b1900ea211d6c2150e8"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.1/corral-1.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ab2047588e50ede38b73fd579a3694a1a64fa971e47f18a29a1cc71ff5196db"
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
