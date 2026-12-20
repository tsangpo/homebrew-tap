class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.84"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.84/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "cf7af4f3c4d1dcb86d8fdbd6235a4b2a3739c4b87a2e32f557864fe81ba28f37"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.84/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c73f20d788a38e2fa414b3fa81929a8ecb61af9bd94a652f486ee266cce7c3dc"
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
