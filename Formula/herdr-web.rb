class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.52"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.52/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "9ec14d94a05e2c5ffef25c4fe1830965e07cd1935d2b5c62463fc287b69fa3bf"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.52/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "f48bf903c12ae50f005e7e39e07c498b17f274d85349b77768e7a4676969a870"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.52/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "02aa5554d2084dedc33401cb867a14a6b2d751bd36e19e2c1204710da20befd2"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.52/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fee7ef98ea7724553b9284b860f880fd2067a49ec1d8645f488bc2e025645693"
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
