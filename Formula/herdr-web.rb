class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.119"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.119/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "e41ebd0cf6436f832e5c28762136c621ad92ee0f283bb66ad45235147ac0c9a5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.119/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d5b8a41eeaaeaaf4720245bc9affc81ac3242a3e263f027ca055f7ecd13b69c4"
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
