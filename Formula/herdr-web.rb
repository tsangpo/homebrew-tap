class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.28"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.28/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "b4e9d3f5d50fa146042bff2cbfb2e444b56c3e3acda38193bd78af9a7df35140"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.28/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "1c9a23d9e572bc419807ef4c700c5f75dc0ece09da8fcf432fec1d33f479874f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.28/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6db857d08c65eebc0f61c7ed8af5ee552650ae6288172efef5405efd6d9efcf9"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.28/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f8043c1bf608e1f11b1a3d9eb4e67820b7571f836a2c269678d346aa8cb923f9"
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
