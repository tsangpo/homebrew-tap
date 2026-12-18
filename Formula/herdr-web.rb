class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.71"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.71/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "1f3b7bcdf2fbec83357e243e1aa0c014389d0a715a63300c64695907888ebae2"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.71/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "21dfce7568414f489f858b0702a16bf7f3becea9b5882822ccec6b22cb7f645a"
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
