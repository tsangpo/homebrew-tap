class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.88"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.88/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "5cdaf6bb21c427b1d57f9a3efd78fcc3b64d01b493d9fc2faff5db4c24e1fc59"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.88/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9ee2aa82ff9de1a125158c164c9402546ca37bcccc84d69795cd635de7432a4c"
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
