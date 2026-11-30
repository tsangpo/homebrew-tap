class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.34"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.34/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "608d6827b47816b3fd4fcbb7c3db3fc127ee4a26f24166942583a2196854369e"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.34/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "8731169b73184b33692ab3ad2e2974cb34e5d9ca50bb7de877246db84b8a4f55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.34/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7073943d2ff914e4b89b2f6439280d460b9b5e06339e2bc2c231475d037ac3cf"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.34/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0e8c2aab67ddae871a692efcb955480a9896fe85e980719c2dcc6cf7b414b7db"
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
