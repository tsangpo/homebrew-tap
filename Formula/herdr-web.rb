class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.78"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.78/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "f086a31cdd707c257bd2e3d3369abb40d7eef75fa283ec04eaed55b925f8cfa6"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.78/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3ff12631fd3597d5f1956debc9032ce2d7ad8e2396a3ea76ed924ea452d3dcd2"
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
