class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.42"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.42/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "b7f16a5ad7ad54e314391685e02985222ae6508d085cb7ecd1a66e785acdb456"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.42/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "e8e4db4e9d2aba71635d97c6491f91a357930832b4f47a4368558e6e76218511"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.42/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "30b7ef4c42958e6ce2828af60e990a72a65e6d5fc4e1fd07ebf0b59abf3a4a6e"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.42/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "32d8051d75b201719eec76191a93339a9e6584e079c373d09431872c89e54846"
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
