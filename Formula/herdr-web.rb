class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.54"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.54/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "812e3a738057a44361c09b78fa33fc7790c495e9765ad4ffa336d5ea6253cca9"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.54/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "a19e5eccd2236fb1eb1d5fedb677142391d405fa07985584cd480b97e33a5e8b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.54/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0d970b4f99476845d64ab903ebf40ab621ea8ed13a8078a44538e1829d9ca00e"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.54/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ba0f4d192de3207a115afa7d43fd1637fb8b28693ea80ee6b17a1d1e815d45e8"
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
