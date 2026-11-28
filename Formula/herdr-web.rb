class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.26"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.26/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "facf474e7e92cce5dbe61a1c3c36509234a48d623ac64f5814816f4081efdadd"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.26/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "18659e23e2efa9f18c1bee4d25ccd227e2a032c4775d1089db035cc6591ed2de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.26/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5c6f65e39310d7c7f599c54b15ff1bb4be36c4fbdb54dec404fe1e176117390"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.26/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2bdb7a8bb651fb1eb818cca6f6efafa040670b727ca75ca471a87ea79f775acf"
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
