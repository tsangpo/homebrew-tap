class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.36"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.36/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "53d4b91acf7f0385b6e10a13b518927d40a24441853f5d916d5c6f44b3150d72"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.36/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "7977de89279a803d2d1b5f1acb2d43eb2ae7fb04b6332da6a13a683b4b4a2435"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.36/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6426c0327e37a740acb302e22101f435d4370ccb55fd78e4d69b5f4d2c356297"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.36/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8da5b5ea8c72e0f8dfe664104a418f34dff1defcaf3d34816935e449a02a2a4c"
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
