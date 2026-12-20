class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.79"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.79/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "4677a859ef3fea75559191b0669e620ba3ce95b09d796a880f4c10132ec7df29"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.79/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "91c7811a123869dc96cde0fe90781fc9db59fe1115f5ead74771545ad2fcb609"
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
