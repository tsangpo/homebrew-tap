class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.63"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.63/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "ce6bda7faf836e18e864de7a1919da1a1aed979d233f909476d9a831486c5b2c"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.63/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "f149b51ed15554bf6426f3f2cc3891e4b952b2860c7a96dfbaba1a896a7b6858"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.63/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c6e5b869f225f3b887619b5f68ef238b3408f8d86a04956522cda00a43cf058e"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.63/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "736c3e2f2c9921c9719461dbfa282885d4c8fec14f90b135c606b3606738e33f"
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
