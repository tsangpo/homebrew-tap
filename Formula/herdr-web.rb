class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.90"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.90/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "322c3e2142bd5f42895534817d18f14cf0df214ad332312871b516f1cc25441b"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.90/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81db9482d00bd7d3a74d4685cebd09aec515db3f33b0474dd52907f6a35d86b7"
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
