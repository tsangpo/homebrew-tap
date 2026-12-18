class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.74"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.74/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "eac55b53ec486b8822ac8ece12aecc3b32a9644b952501fc77d88f7d4a957959"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.74/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ffc7bdf839f8ca0bab715668492fb70feea58fb794f8541e01236d54446712bd"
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
