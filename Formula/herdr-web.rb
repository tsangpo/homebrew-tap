class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.46"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.46/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "12d13bd13f35b054018178a45b1b5ac4b83a2b0d0b156eb0b4af960955d40a38"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.46/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "624ab283744535386ae235e09bd255af04ffcfb5432d7218d2d4ed9ec89dc1b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.46/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c243c273664d2e35d082e470d32bceee380c2f1d3615a029bb3a1493b17faea5"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.46/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "570ac29eeda9c1e0a5b07a4d370b3320561ea5e4a0aedd53c82574176c18da5c"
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
