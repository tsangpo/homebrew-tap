class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.110"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.110/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "713f6a52b853a92de712e78a2c50052988d96f0f29feea989b8e1a4be3576f9a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.110/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ec5f9c57b8eb6af9f7d83f58e5e0432396995f7b86afc1552638e3a73248ec34"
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
