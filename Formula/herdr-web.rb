class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.35"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.35/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "2cf3805df3a5ae2869931464f17b1ed87a5afadf544bddcdfd37dd83f5acfb7a"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.35/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "d2fb2867373a1944866a0b44f4cc0682ef7eb94eb58b4621a8faae05118bde19"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.35/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "723a54a8f8079abb40d3e6576dc7a1e7626d0a800ab31ba45a7bc13685696742"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.35/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "80387182a0b4211f2258b49b9990ef3b6822cc3687473dbc84fc20367c313c0d"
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
