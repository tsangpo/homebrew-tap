class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.69"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.69/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "b38c19dbde6d8327cff1e6a1bc1c29fd4b5971aa8c3701c74abb0f208e2c57ce"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.69/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "9c8d0ae655cdc30d659c9f5952d1c8b95277f793310c8d6f38f201661e8ed881"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.69/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d73b67128bbaf70eb6e6d6990620eb32fc325e284804d7db8228a8c850017477"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.69/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b2eff0a8f5e2aff4790e87ac0ccafbace9a933557510f5f04cf5cf82dbd5da9b"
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
