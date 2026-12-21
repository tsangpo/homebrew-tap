class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.86"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.86/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "334af34121221b7913f0b3c18e6b52414e757d720a8a180fa2c6824c278aade4"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.86/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8dffcddeb4d2d696467e6415921701624829bc43c02543aa1cc073eb42821067"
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
