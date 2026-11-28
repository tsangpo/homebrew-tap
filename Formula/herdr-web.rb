class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.27"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.27/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "386655aadea323055dc3495b13c6969aca23cbd0ca3bf68ebb78683681580635"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.27/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "658ade2e15b01d45bbf2bbbd4b2ae0d47da8d2b23cf8f2b03fb6e10840de544e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.27/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f8e1807938a2438366632a53dc9547b8e9e5e55b5620e57cd6851343b4e7aff0"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.27/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fbcd099fb95a5ee6658217b30335cf84f7bd684bab7c1ea15d2a4bca60f2cc62"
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
