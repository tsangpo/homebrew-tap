class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.49"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.49/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "3f95ad881c88ea886c9541fd59826c5a73b88c7b1c08c0291d63c8514948f214"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.49/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "ab5816f5e102191ea83b4f742895ed7907c0809122b394a12997bb4fe2f3f502"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.49/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b0ea86023e37cdd58c8a2859cac5d528a09a030ad6dfb537dd676b7f130b36a5"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.49/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0c4ba4dfdb7b87ea07bc10dbc27acac56fd63aff484416577d74f2259e661ef7"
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
