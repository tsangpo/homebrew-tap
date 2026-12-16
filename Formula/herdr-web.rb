class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.56"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.56/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "f095d5b09b46e86380d63a53a40db34ced73d50b0ffc0fdef3e65b889dbe36ab"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.56/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "846e89606e166a625d478c42f7e5f5ce7ff261b5f22aa83d6a1d19db4da5397d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.56/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "84048048bc6b3469eb32f511f058da8fb7da8b26c27836619ebb6fb005186614"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.56/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f8b2fd9346a8f1e6f7005df7a007b50907625165789a6cd83a7a53f6e9b03885"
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
