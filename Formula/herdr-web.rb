class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.37"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.37/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "e14e526e2f7ede417bb0a03e6d24ca73ed38c7d3725f7aa3c4f62ff0e52ab295"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.37/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "bfd17159dbbaa3f3b73f37a8f618ddeb84c4925319fc67ddcc422bb0f33ac77a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.37/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cdcb4e03e39b71f91b39a6539bda4e1bf607c71c3483040b76a9fa5550505f56"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.37/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ef1c50ca7a2df7bee113ce466b4ec73b3bae03efeb9b592c2a4d35d825b9078d"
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
