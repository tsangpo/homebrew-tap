class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.33"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.33/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "1a78ea2e0c5de5144183170e1d37c32a6e441a2da8919e55692da72bfd6103fc"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.33/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "f6157e598fab7293bc9cfe8fe999b4974bb4fd599705afefd2e16d9102e92d6e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.33/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "00232316fde93ccf796a6329ddebe565fee3fdeb584a427d6e905da830500bf5"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.33/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c26c3903a46d30a9b4ec65ae637bca12bb7377b73b33655f37d6631736fd5ecb"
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
