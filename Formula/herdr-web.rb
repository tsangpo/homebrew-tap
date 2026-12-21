class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.85"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.85/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "7aaae8d86b042e9042b68d35654173359711247d301d5ec10b12b9aa430966ed"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.85/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a437dd9daa2af8b1d4330e5bc73f842713d0987f51e8f3a49768eaf171289539"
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
