class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.39"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.39/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "ea3fb0bf369db7b78496843cf7c4784fda664eb45ae92544f161e2520b7d6a93"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.39/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "4f18d9f1f4e3d9cddf6e1d6c0a929f7627c62ffea0c42d3ff7edd715858bbaea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.39/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1144379084d394009b5f827583dbfe3586d6dedd8aa376e683ee0801257e3753"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.39/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c62c015215daa6e695004828991da261b3fb0f8a9e1a1b672d36240fe9cd6dc1"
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
