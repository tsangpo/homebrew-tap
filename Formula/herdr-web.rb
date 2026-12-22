class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.97"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.97/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "8a4a438a8efab58a39560d42ed6b1b6d07cb55a0f76c3fcea3e861ad183aed42"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.97/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0ce7a9053a1fea759ae97156f1e816731ccfa03e8b9a1dcd511419add30dab6c"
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
