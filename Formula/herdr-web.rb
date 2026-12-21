class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.89"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.89/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "950411f9724a0523efbf5d2b87242c1c2091a389c912a6ab89621cf9f4cc0ed5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.89/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e8fe4266f17cf14d78baffd591f679e4be4ab223784e6985fe21c77c0a722f40"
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
