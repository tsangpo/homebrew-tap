class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.64"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.64/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "026b8b44c5787c3ea1512226b0e788a3ae75bfe2565545406083a10591a87344"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.64/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "0a55b44c013b4a4eeb81c50e52d450d67167ad0c57bf5abd16431b0522bc75d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.64/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "030aff01c3c4ca06083fa262025a7c2ff7190b0f9f86dbe37bcd2cae2ffd73f3"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.64/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a938b4f31ddaa57725dd92b98a9e1d93d80a35fab9689f1f71c8013365aa040a"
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
