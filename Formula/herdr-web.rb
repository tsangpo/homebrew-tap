class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.101"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.101/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "c350ec2a080f251590e291af4cb4f9f82ce1e8b62b1484667864bb2fbacfbb03"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.101/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a025d23f599114814aadcbcf74aea6948918b8b39890821b20ae90afc543ed48"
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
