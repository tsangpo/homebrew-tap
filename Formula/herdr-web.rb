class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.61"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.61/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "b91a7304f48bd260b38d1c8e2752b5b84e2a699947dfee54f4abc801e5f114a7"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.61/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "e0fdbb0a7e6e09556a5a5124bcaa0cc4d0c1f1706857b222a135ce3118a2fde5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.61/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ade88c61e5d91aacb6587a86e8c10b090e909a35e8cc9891747474051dcb6634"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.61/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dc06f33000a73f5796f056222fdae42dfee2a9f2b1a54e73dca1a4c4b22b7756"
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
