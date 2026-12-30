class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.116"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.116/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "70dc1910c1fc99525cb0cc09b257a26057e1cf58eafbe40f6256462dfd281fce"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.116/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "03c003a1a203b86fe94de4609066c3d50e38e941ee595d7ac20d1b50a159624c"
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
