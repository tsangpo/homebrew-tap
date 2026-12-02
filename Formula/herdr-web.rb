class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.38"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.38/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "6d8610b29d319de6b2a4dba5585a3bd45a434206159caa5d76d06ce146e67a97"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.38/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "e6cd8a522da7e16deae7f48e3f8cd6a720a375eca85cca0af574c9f5f33c2161"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.38/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3176cfa089f223c2d09a5c04436eeb49ecdf849dad4ef091f8259b8bd0960298"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.38/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e245fccb623826298749e07df65d5fd4b9577728b9d358e552493f6a7d85d4d2"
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
