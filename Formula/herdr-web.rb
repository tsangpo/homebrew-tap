class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.118"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.118/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "d38dc289eac808f9ad9483e3e909d85e64c70afd654b478323df54b3e057d8db"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.118/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2fec102daf5c70bb983dfd58ced96fe84addf4efcf328b0ed6bf982264db506e"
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
