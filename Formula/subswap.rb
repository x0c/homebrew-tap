class Subswap < Formula
  desc "Switch Claude Code, Codex, Kimi Code, Cursor, OpenCode and Command Code accounts"
  homepage "https://github.com/x0c/subswap"
  version "1.17.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/x0c/subswap/releases/download/v1.17.3/subswap-v1.17.3-aarch64-apple-darwin.tar.gz"
      sha256 "8211e755be66523746773b71b0a88487daf7310238f1aa50577dda1f86180091"
    end

    on_intel do
      url "https://github.com/x0c/subswap/releases/download/v1.17.3/subswap-v1.17.3-x86_64-apple-darwin.tar.gz"
      sha256 "81cf3390380a8ef9009b681d37cfe9c560ba64c5ddb8adee2af6ac886f445fd4"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/x0c/subswap/releases/download/v1.17.3/subswap-v1.17.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f68e5aef121106184c8bbf50251057da680447dee4aef493d8f94d240db688f"
    end

    on_intel do
      url "https://github.com/x0c/subswap/releases/download/v1.17.3/subswap-v1.17.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fec0b8cabf4082bebbc3cdf7e394badf29400aceb16b6fd59f607b44c6e46c6"
    end
  end

  def install
    bin.install "subswap"
    bin.install "subswapd" if File.exist?("subswapd")
  end

  test do
    assert_match "subswap", shell_output("#{bin}/subswap --help")
  end
end
