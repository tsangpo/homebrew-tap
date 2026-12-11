class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.53"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.53/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "4554d739428970c6d78e904c1fbda9aa2312d742d6536fe5ec08601643e52df4"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.53/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "6e1480f9addd6ad756481dad18dc03081bf60285952f3cdcb52d538c9b9032c2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.53/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "154aef2e8e2787a4f14c1da63caee299f1f0acfe8bd3571d123d54b15a696aa8"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.53/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1398a2f5cdbf7d5b3ba24edb68cfcabb235e53c1cbd1b174a17df87288890f6d"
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
