class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.95"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.95/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "151107290b69375daae5fc00ae192f7af2f0d8f2cfe560eca38b912e58cc237d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.95/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5ba636a1ef90b791bbc0ee12dc4df910a5c81bad02ee473883464b59431c1d5c"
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
