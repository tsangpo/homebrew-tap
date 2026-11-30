class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.31"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.31/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "c904aa23533fcbc36a0948c48ba86af94ab22ae416ed04b276c149937a1670d9"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.31/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "63e334d6e69b1eb1d1c5e7dd8f53d20dc55ca9d535471ec0baf2f7d6fd173b36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.31/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff12961bc10948fe2cad38b24cc3a34c07704f365eb04bf08c44b33202f12395"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.31/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "140ad76cfcb9f26b63e1f9fe55f8ec2d391d1091bad07db1d945b8dd841894ba"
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
