class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.111"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.111/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "c5a2216b85b8972e5fe6858376afb5ecfe54f0a4959ce5f6408c767760572d59"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.111/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d2c30a6eaccead81b1ffe9e1c98bdc16c232224a6d178258ef99460453d230de"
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
