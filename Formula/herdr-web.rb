class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.76"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.76/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "1ed6116421c5b462ea0c477cac823327887de25155cf84168a602e9baf3ab37d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.76/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "93a20df32780b0c6fd6470d978f5357442f444d11385a533c71b92baf2b16a16"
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
