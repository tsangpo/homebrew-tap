class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.102"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.102/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "a6362f1acd8d5c4a5f1ef9e236abcb3ab09d3ef9c16ca15b52eb39d8aeaa0987"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.102/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d6e078d1cf2726e7c005a14048c18d9f4503fde68b9ac950b70adf85305df092"
    end
  end

  def install
    bin.install "herdr-web"
  end

  service do
    run [opt_bin/"herdr-web", "--host", "127.0.0.1", "--port", "7788"]
    keep_alive true
  end
end
