class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.114"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.114/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "2ed40655365a84038350b5665066e62eaf6638559b91fbf4d895256dccf59445"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.114/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "684fa7d99c97ba768b7d6b458cd21f9e096534db680011ae56f9363f2b36f858"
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
