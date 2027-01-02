class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.122"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.122/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "0391ca5fc7c2595ac80f9f5b0cbc5dcdb300c33b9ae1026ccb52b212c63808c9"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.122/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ca001de816c975d52bb837f3a694610e50f26bb8514f2ebd392afc518bd9bccf"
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
