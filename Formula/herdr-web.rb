class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.121"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.121/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "1faa91b43ebf27acd52f3fab9ea11ae0165d2efaa78ea147886ee13eeea21fcc"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.121/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5a1bc57cea568f829fc94dcec25409fe377b762c5713f6275bea68ca5cfc407d"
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
