class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.87"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.87/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "9ac33a2ca88f68dc707eb9e716b6ebf39328a3b3d3ff72570bf824f23e5a0fbd"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.87/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eb3a5cf8bc7f56397919f955c2e2a234e2f6e38bcaadd268890f073906bf6f60"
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
