class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.104"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.104/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "57d3526d79837c26d655897e3bcf6a6a172399505c3f04f2105758409484148c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.104/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2c6bf9c6c8cdb027fd2a9ae6b6d743b89e2dcbaef447d53f7f46c02d0a52f860"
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
