class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.105"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.105/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "240a113008b6a215bcb8589ea624af0cac2f14335d4ac8038418cfd648462f5a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.105/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6842b87aa6cd910b0fc336bee2807c0f68ed56dd3e887191c26bc8ece032d78e"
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
