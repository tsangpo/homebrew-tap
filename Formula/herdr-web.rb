class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.107"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.107/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "a0dea327d1368902813990fb013971ca31b4fa17cad1fdd8e643adf4f75e9482"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.107/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7e7917a65ba135dc5e8b7e52970022ad338ac4b969a993d00c4e4917893033f2"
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
