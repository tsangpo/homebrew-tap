class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.115"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.115/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "8bf9ff1d7be7c5d23ae836a8e9480e8e5a9337e22415354bd3972c8d9c4b19df"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.115/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0a58fb64cd874800fdfc982d2cb8167f370da6b5bb402d8696ed18813cccf23e"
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
