class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.109"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.109/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "caf6aa6b1a43318d07ee7a549cb378e683cba84412c8f587d741148433763411"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.109/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "34754901b7cc34f6263ad8a6cb48c698e91d83db57857b4098dabb9d027e713a"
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
