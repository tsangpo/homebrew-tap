class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.113"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.113/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "50f18fe347c00ad5473f10ecd44987b3d3267e9669610a69229b66339c0cf1d6"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.113/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "394534c80ee45890781ddbbb85a1e817fc62180c2124e262517237d17b218501"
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
