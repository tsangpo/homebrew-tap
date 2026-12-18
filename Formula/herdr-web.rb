class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.66"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.66/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "ae64b0361b909ff3a9f76a606d17e93c0bf5b13b510847bbf2accd4d686e0f8f"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.66/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "1cac44bfab2df44cf481f2a1c89870d1d1a2eddc81e681d20c1ae9f5183981eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.66/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "32e8fb4640fcb3210066134fc8e4c36e81f30c5566e5375e85e56b33da1cbaed"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.66/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a35b6fdb9bff788b099cf3a2177d9e817946c26d964fc58e87ef378800d4a7e7"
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
