class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.94"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.94/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "81f4a9c6b6e9dfd88f907c6de03a2a32022ba3a5f4f772ca0ad085e8bb9a8f9d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.94/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "995d1e702612683e7ce1104f0b6c133699b9dc2ffdc4434fea609904508c1103"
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
