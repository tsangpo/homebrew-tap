class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.72"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.72/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "5c862cfa02f95ee1c2f7aef7f21db5364ed0c4c8aab00e8a9d7fd7f5a4671604"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.72/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "005953860794a844f2e5803835fecedb0cb9755ce3fea36470172826b3f62c65"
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
