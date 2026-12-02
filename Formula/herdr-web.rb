class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.41"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.41/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "a80bc3abba427c0d04fd6a28b5276f9a652f73c61bc72f0dbea219d9872635d8"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.41/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "7bb61a3deb2d31b0bbe3423e99228cc8a680277cb2a0c0389210b9bf8b8871af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.41/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "90cf899cecaef1085391808ab86b99535d86d63e8fda1c58ed897e76755e5161"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.41/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e1c08c0f124bdb769ac1882f8e4b75333c9c0e1451310fbd322efcc3c6162bf9"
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
