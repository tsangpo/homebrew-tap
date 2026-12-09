class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.51"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.51/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "48e2e34132956100d9f7dd70e1ec6fd5a775f479b53f788d36274bc268a52fe8"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.51/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "49ab473f05ef91d965ee6d1ba936d96cc79a43c5cedbacbd89e8dd710daa8dc0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.51/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c58a3fe4dfa843c7b13532732ce80ea482a28629fd739d6a7fde33339412e75b"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.51/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a92f6c7950e4cdbe8e1cf00ea55e250d33112157f2ae5219c33e68b6826c39f6"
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
