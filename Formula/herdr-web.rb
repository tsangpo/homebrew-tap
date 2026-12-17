class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.62"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.62/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "15e5481881956cb65fa2c0757b47982338d2035caddc86f7dbbe37c6ccc11474"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.62/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "53e2cef0036fc9a7c8bdd42e2dd7e8987121a3bca1411d6483852e2b7178515c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.62/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4c248068b8ecfec2b346cc841dcba5b523ae3a5776dcf2ec45c6f55fc80e925d"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.62/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "100bc5f3ccbfb856618b5fcfc398301c62b866471e45415a3f847d499c11ecef"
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
