class Subswap < Formula
  desc "Switch Claude Code, Codex, Kimi Code, Cursor, OpenCode and Command Code accounts"
  homepage "https://github.com/x0c/subswap"
  version "1.17.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/x0c/subswap/releases/download/v1.17.4/subswap-v1.17.4-aarch64-apple-darwin.tar.gz"
      sha256 "830df46f87ebae3d5c41489bc5a646de59980138ec18c329e37dd5f400b661aa"
    end

    on_intel do
      url "https://github.com/x0c/subswap/releases/download/v1.17.4/subswap-v1.17.4-x86_64-apple-darwin.tar.gz"
      sha256 "b45e83739beefcad69b2c60de28b6bdccfc19a9f3c0868a02cfda19c85466e3e"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/x0c/subswap/releases/download/v1.17.4/subswap-v1.17.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e83033dde78a56b9ae488f30d9bf96329e3d0c14a7e356ba56d5bbf6167d6b2"
    end

    on_intel do
      url "https://github.com/x0c/subswap/releases/download/v1.17.4/subswap-v1.17.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbafdff42a3ec391f8bf2aeb1bd342506996cad1e643e194f5e8df22dabe8883"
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
