class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.83"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.83/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "4aac8b43a3242cb5216e1ecd5509ba653149ae01773921678a634a3d8bc91846"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.83/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ffeb39da8d00a456c3a55a3ff010101065208ccebd5a58bae640e5ed9e3fab12"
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
