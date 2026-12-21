class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.93"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.93/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "56fb8d65e5cf2ff587684c14f588e1720f58073ffe435dd44a53e5f721132ae0"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.93/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bd4f1852d926d69d4eede8ac163a51807fc20847a6c7956cc2762b8acfdff104"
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
