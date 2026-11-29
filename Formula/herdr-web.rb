class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.30"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.30/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "663c516af32b07b8fdcbe908af4ce58bee289c90d45b0700f6ed2aedb1b59b34"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.30/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "79e426f2d4b41e7f2b1b1bf01f84620527ca5f14259468ca9e04abb6dd54ad27"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.30/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2289a513ab2d86acddfcd037cbdaa74aa09df86ea3798b27348bc23af72296aa"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.30/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8cf690ee6fc17226fd9a477044b696359d395985c80d655e0967b97c5e530389"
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
