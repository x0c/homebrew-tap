# 由 cli/scripts/homebrew_formula.py 生成，请勿手改；改生成器后随下次发版重新生成。
# 安装策略：纯 Rust 预编译二进制压缩包优先，缺包平台回退 Cargo 源码编译，零 Python 依赖。
class Corral < Formula
  desc "Terminal session handoff tool for Claude Code, Codex CLI, OpenCode, Cursor, Pi, and Antigravity"
  homepage "https://github.com/corral-dev/corral-tui"
  version "1.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.5/corral-1.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "0db114927d2f46fa38eacc0c7137460ab243af7e3c0abd0d734e2f10660d04d2"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.5/corral-1.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "590b3923e722fe9f82b134d92e8ce83f076fd4f394c173d9a919250024f4e2eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.5/corral-1.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11eb547a09f3203ea9c9dca20c1fba2322afd18e19ae194a57957733bb6261e0"
    end

    on_intel do
      url "https://github.com/corral-dev/corral-tui/releases/download/v1.1.5/corral-1.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "902a32112339a737feda07bb09602add73bec4db33660ee2dc25225d9e42e979"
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
    if OS.mac?
      system "/usr/bin/codesign", "--verify", "--strict",
        "-R=identifier \"com.caozc.corral.cli\" and anchor apple generic and certificate leaf[field.1.2.840.113635.100.6.1.13] exists",
        (bin/"corral").to_s
    end
  end

  test do
    assert_match "corral", shell_output("#{bin}/corral --version")
    assert_match "corral-tui-rs", shell_output("#{bin}/corral-tui-rs --help")
  end
end
