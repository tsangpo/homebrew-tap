class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.58"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.58/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "cbb3cde96f969aebc5bbca8e2bbcb702ee45a28bd07466a4fef3c7448b0ec446"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.58/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "5ca3c4e7ebd769298f6f9f30667a8bfd105394e03056adcc2e6fffa63e016d95"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.58/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b7e199c134c87bbc84e6a923332742f8070f25f4b9489173d233074f15432df2"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.58/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "88953da945f7830820510894d897cb54bdcc76b6e3bf16acaa2a8ab08a35bb79"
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
