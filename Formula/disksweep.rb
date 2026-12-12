class Disksweep < Formula
  desc "Context-aware developer build-cache cleaner with reversible rollback"
  homepage "https://github.com/x0c/disksweep"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/x0c/disksweep/releases/download/v0.2.1/disksweep_v0.2.1_darwin_arm64.tar.gz"
      sha256 "3194fade4de814e0300037e969015e1979a9feffd9cd21b529a560215badf709"
    end

    on_intel do
      url "https://github.com/x0c/disksweep/releases/download/v0.2.1/disksweep_v0.2.1_darwin_amd64.tar.gz"
      sha256 "2494a89d4dd4e27bf8dcb45e3a655a8c1cb8a4ff73d17bae21ca0dfcc5c43aff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/x0c/disksweep/releases/download/v0.2.1/disksweep_v0.2.1_linux_arm64.tar.gz"
      sha256 "d692ca218c46d370e44e7dca8e223d6e110ef33296f68ab43ff7e9cdcc03276c"
    end

    on_intel do
      url "https://github.com/x0c/disksweep/releases/download/v0.2.1/disksweep_v0.2.1_linux_amd64.tar.gz"
      sha256 "ececa71b8420ccc2095627c88768db05a918304847a2815810a32e9d45612d4c"
    end
  end

  def install
    bin.install "disksweep"
  end

  test do
    assert_match "v0.2.1", shell_output("#{bin}/disksweep version --json")
  end
end
