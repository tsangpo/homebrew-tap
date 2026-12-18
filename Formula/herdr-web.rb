class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.65"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.65/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "83ab0e1fd5c723761365590387e497b5a2c9054e11f7638cb51836cefae21d8f"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.65/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "1bd10baefeb28a7635cd08ec7e7024f187d2c294ea9f45ac567d803476b596d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.65/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e62d44cdb1781a351e1289dffdf11fbbd1c663f84e025c06a6bc88e6f1fc5e1e"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.65/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d5bd8ea21c949df8219dfb5e8bd21aaf33d58f3d5083dd49e6c507f48a68b967"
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
