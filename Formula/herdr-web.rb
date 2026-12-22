class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.99"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.99/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "43cf5d60f9e558f43da7f024f37da211e44fb6b525e2dd8f6273d035c5f336a6"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.99/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "200620e8151cc1da81738faa9da6acf6c17395166c3689b440b38799da6d83eb"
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
