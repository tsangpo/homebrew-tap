class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.117"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.117/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "5f804b1b8ff94f6e4d00922fd9d964e49182b4cba7de0a6a02c38261f2a82e3d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.117/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f6fe693f63ef5e0c09ae47caa902226706a212fea8e9ad06524df8695ac8810c"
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
