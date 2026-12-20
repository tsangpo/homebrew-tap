class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.82"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.82/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "8b74cd1bbc82654fa08264fa181c3b9e450dd1541d1ad85bfcbdc3faab4fb3c5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.82/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7479edfa45308d50267df2ebe95868bb220bf61ade4652b2346cf18cacef120c"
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
