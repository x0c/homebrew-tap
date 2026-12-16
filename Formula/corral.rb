# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.0/corral-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "41293854a32b2d4824431554c6661104afd804a1b0c20ea9cd391a7c4c4f24ae"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.0/corral-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "11509ab084ffb57c3f215ba880d61081438dde55145093413118a8bd3a0cf031"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.0/corral-1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e97c4fcd544d12363022003fae63c0ed3e62d0ca85fbfdc573e59250d936cb37"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.0/corral-1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd811bb798d15781670c9022103fd542f0a521cefe120c8314f16e3b17c39bc3"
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
