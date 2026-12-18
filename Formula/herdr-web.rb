class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.68"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.68/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "7e660dcb6cc5cf9b67449ad16297b886cbf036b2a229999f473a914238ceaaa7"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.68/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "2055e716f8ac526ccd776a3c10c7de8a8c3140743c820a901f7082e912351a03"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.68/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bc7d84011c3a1123238c388bb89ac2befedc76974da65c8f86ad411608cc516d"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.68/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bee85909c4cad01e3681b45026119a598042c30082b93042f969f28a7081aa84"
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
