class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.60"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.60/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "4518a135ac83cb954cd91c305904874a907d881b334bc0f4d3913cb4cb7719e2"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.60/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "cae6735833f749a7dda2bfdbc36b077bdf137276e4547fe613e62301a9f6fd67"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.60/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3b9ffb62167013ab329b8780a3ff299faf80fb1721977f6a6049e0822a92a931"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.60/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bcfeddf50cf1cfdab7873a4adbbada6b5e2e130bb5108dfa386bc3a96d04652b"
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
