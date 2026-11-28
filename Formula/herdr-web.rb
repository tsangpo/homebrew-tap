class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.25"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.25/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "d4dd85a6e37e1d98fd9f2148585ddad24d3290ec46c044d8b08b6a06b425b452"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.25/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "7f8e1f8deea5d4d19c68d2369faa6929e290ad540464563d269ef472927bc0d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.25/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "37f82347be29cd7aa246944ce953c4b0c38ecbe82a8a618fe2502da3a6e38df0"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.25/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "314b82e5670eb96f379e3bb8b3dc46ea525d7946413c01cd3c284d10867216d9"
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
