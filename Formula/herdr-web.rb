class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.47"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.47/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "a4d4712451f2e953937699760fd4f68363f8068622ed595101a52723b4d52b85"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.47/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "2e91c753a9c76027c425ccaff6114f832e6453bba7b355a59c1d01f8d29c3faf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.47/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8df536a855c87c5cf4cc3020564188dc29ec6c6aa94bfb77977b9d13c8b988f6"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.47/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "848bc62f4df4b05e0c0a55a93d58c740bff6ca4162d6ca1580e7724015374d3c"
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
