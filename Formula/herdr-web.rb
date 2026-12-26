class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.108"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.108/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "b05ec70f88e12232124138c7effd606d017f9c70fbcdd2217c1c46446f7028ce"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.108/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b1b8527c243c15eeb2c1c9d3ab3c94d7870f8efd6bea31ec920155ffbcf14084"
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
