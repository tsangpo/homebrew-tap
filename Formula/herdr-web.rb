class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.103"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.103/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "27a358528681f41ed9c7debe8769d731eec4f4d87d62e04baeab1e2b1951b03a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.103/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "55e856f88cbf86856e0642e3d8a5ebabb9b343c8db5aa49bced44ef0a3499510"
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
