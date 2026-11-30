class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.32"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.32/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "122c8beeac930d62d3b9e5396bccf12ab7b2d211e50d086c4b3d7aa491c7108c"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.32/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "8e3762b24d0b9319ce6a84b1c6febd7c5699f14f1bc9a4ce91791ca5d4b9c878"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.32/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5394fc0ff6af90cbe41ee39c4dd1892610874f1bcc1df03a3558c7b1e3b51d54"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.32/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bac9e0706ac765c51f4dc16d06efc696e2731141b257c61fe61fd19d92783370"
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
