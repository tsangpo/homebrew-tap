class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.77"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.77/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "3577abb6253dbba7b058687fe56c76742ff26fd9c0409ae8cd3a880a68ae003c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.77/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0bc5e7460692492c0b94254695d9fc8b571de9a81308de42f3a6d66fe96546ad"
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
