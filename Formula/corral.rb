# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.2.0/corral-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f9d1c654d403567db2b07b20f5ef88391217deba1551e7ee6486da98be7af7c2"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.2.0/corral-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ee28997907d73637c7cc1bd3edca01cfb1432d9dde4c94048416b89be35feb04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.2.0/corral-1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1706dedfc7623109296b7dc80fd34dcd8f654a30a6bfcb4e757b8df6d97b14e9"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.2.0/corral-1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db18770c2afe3bd73a723c2c90754dadb616fa76fda5309a1eedb92c1f908e9b"
    end
  end

  depends_on "tmux"

  def install
    if OS.mac? && File.directory?("CorralHost.app")
      libexec.install "CorralHost.app"
      bin.install_symlink libexec/"CorralHost.app/Contents/MacOS/corral" => "corral"
    elsif File.exist?("corral") && !File.symlink?("corral")
      bin.install "corral"
    else
      bin.install "corral-rs" => "corral"
    end
    bin.install "corral-tui-rs"
    bin.install_symlink "corral" => "corral-rs"
    pkgshare.install "plugins" if File.directory?("plugins")
    if OS.mac?
      if (libexec/"CorralHost.app").directory?
        system "/usr/bin/codesign", "--verify", "--deep", "--strict",
          "-R=identifier \"com.caozc.corral.host\" and anchor apple generic and certificate leaf[field.1.2.840.113635.100.6.1.13] exists",
          (libexec/"CorralHost.app").to_s
      else
        system "/usr/bin/codesign", "--verify", "--strict",
          "-R=identifier \"com.caozc.corral.cli\" and anchor apple generic and certificate leaf[field.1.2.840.113635.100.6.1.13] exists",
          (bin/"corral").to_s
      end
    end
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
