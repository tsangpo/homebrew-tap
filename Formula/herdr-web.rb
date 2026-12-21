class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.92"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.92/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "ea27d3e2372babf2255351e06cd7761dfd798e067de9b51e50cf738a55f229b3"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.92/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "acc93161f20296eb1841b3ee32ee2836a157ff5ad453de7df38fe936559bdfc8"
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
