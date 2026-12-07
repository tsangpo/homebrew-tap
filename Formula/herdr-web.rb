class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.45"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.45/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "37e7d647793ed55fa0085f610c56114ce25799410cf21be1b779b43ca0dd0db3"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.45/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "17465a7012ad125c3c6191c4c851641278fc6edc582c7f94d4c59ddd1b9c281b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.45/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9e5f8b8f1542b9287aff8c75c0f33305f6887f8287a7739b81a6923e7357f6ed"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.45/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2d4746041133a232188b6a1fd8b36060346ed84c3bfb18904dce50637d4061a3"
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
