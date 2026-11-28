class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.29"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.29/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "11c6c39cf83c1f17e0fba4ced00b49e4b640fffa540d56c48b84c6d35ad3a436"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.29/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "62f297579ef824ffef252ddcd45158b3b7329d906e59306aded4dc7005ae0651"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.29/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2bed315569aa911f17b4c64aa0b4a538986dc843659513ca19d7062ed2922608"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.29/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2253a59ffdd3f66d852782f7165ebfddc5ef2c391a6eac72468469787b89e728"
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
