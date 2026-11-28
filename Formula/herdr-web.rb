class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.24"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.24/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "f26c0b3133553fb99a86c16a2fe2cfd731fad37a9dae0964a41843e382e53f84"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.24/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "fcee8de96b1fa5214a2fe7061ed50a20e8a8c94d91c1d263140cb1cd21fc899d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.24/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ebdfc8d4f64903637782d90105c879e8060ff5d71f67720d2675a4839a026423"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.24/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "da4c8d58bb0e896f21563039f0e38be600d3b6325d6978d9e18af1ce75d1fa27"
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
