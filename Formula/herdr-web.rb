class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.48"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.48/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "172cf4949a76ed37019b0662d99414c75ef3d35f8f740313690272e9a3b4fd17"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.48/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "74653eaa0b11b5856b25952a7d275ff5d7c7cefc7e3d8331d412c3554ccb5688"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.48/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f40e73b59a59686a62e20e5eb810ddd88a64f1e2d89f84b342e91995cc80abdd"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.48/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b6adf757d703a9311ad2c2a5fe09b572948e04acbbcd69ad6f393ef7d80eb6ff"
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
