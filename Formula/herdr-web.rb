class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.100"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.100/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "2b468c35b569b68f7cda9d5b8d7761203e90d8f07f6448faeaeb70160d8483eb"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.100/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3112ad473b78e6fd65a775ffb0ad8fe9764efcddc23cf24839adf277490458e8"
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
