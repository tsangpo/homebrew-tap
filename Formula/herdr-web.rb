class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.81"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.81/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "976867757341918dd7f68d4c0ebf75def909d9080643d62911520d1e6a8cdc47"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.81/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9517339c64cd944879b6af699239f944f6c26d36af52ecea7f23fad0db677577"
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
