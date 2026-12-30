class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.120"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.120/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "c1fe401d7823745e14113c7d5cddfbed1093666a5ac845dfa71daac21302261b"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.120/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "28fcee283c2dee3f828cc9af0ad6f43795bccb52cb2fdb6d534d3e432c4326c7"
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
