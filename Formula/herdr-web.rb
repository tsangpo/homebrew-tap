class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.70"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.70/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "945548e6a8618d0379e15263bcff3ee254b0ac07978cab1ebc578865fdcdd335"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.70/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3d3f849647e2d5c857edca1b871e4c597a32640fe79646231bc60b516650e897"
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
