class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.43"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.43/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "dc9213b3d0566abda578b7d422cb259f7de7053619448992d629057f3c6a4f1c"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.43/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "5e98afead44e03e3a6dc209e062773d801b9853cad2c240b1fbef4cf9e7f1bd5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.43/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2cbf82d3140830412fe177c50da5916dfaf3314e92e5da96ac612563ac154205"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.43/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ff29774dd5b8d3f25a99e361b23aa4a3de51af2d63c685ffb59de55e29891539"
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
