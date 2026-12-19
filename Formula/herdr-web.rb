class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.75"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.75/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "26536b918fcd21b1e0a200279cc89d050cc65f7d4fa49e68db0466eb27939d79"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.75/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c63553103da3b5b0f25e72bbed51195a42dbaeff398477fe85fe1e15641ea7c5"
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
