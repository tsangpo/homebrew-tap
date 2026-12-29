class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.112"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.112/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "1e4accfed6a9342f000ccb408f397a299bf8b261ab8d1f7a39624fe991a59a25"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.112/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "757e6e0fda9b51c6b115cd457f175c70bc52d2117fcc1d9ae1e6e3adc517c3da"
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
