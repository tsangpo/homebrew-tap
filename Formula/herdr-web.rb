class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.59"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.59/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "cf4011dbc3195a18ee8ee4bf09874683102bed1f53724569dd0da739bf020887"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.59/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "a6ca2e42c291adcc85cdf0102fb6a0319a3abf6aab8e7dca0641d5f5068a1990"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.59/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "be12ae21950944a2b7e901c379ad01909b00c539a671276d524f0b0cf0e5d807"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.59/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b7a0bcb7b07499bff4497c9c73f66be70ec7389cda77e2a3d4147d66a9404707"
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
