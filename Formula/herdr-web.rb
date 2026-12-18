class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.73"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.73/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "24859c8eb277195f4a4f969d944d65680fae86144662e542b4e960194a8ee259"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.73/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "06c40b53fbad6a17a7fcbef1da3c1b53aea33c37b099a0f6b3992280a4bb4615"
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
