class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.80"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.80/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "b525216248475b7d8c7382027a297ad8dd4ce988244d420e7b1f5817cf4c844b"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.80/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0c59d179bce6d6445e9f5e556c90b976792722aa2cf230ea6e926412f1e6de4d"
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
