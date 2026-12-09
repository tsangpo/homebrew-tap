class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.50"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.50/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "60eef436eda47e676b9223b9ba2a8fd7b86af89ee2a74b3db7c7c46eb52a29e1"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.50/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "78c3f18a5612bb9975bef7951d7d76a80b96a7453b29093d9b71b0530d94c577"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.50/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ca2ac5ea9f27b2c1a3505e5730932b38ba2de5b5d65f0aff9535309b0ca72630"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.50/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9375cedb8718b93f4080504885b41923e6a7a7cb6a04c22c33c0203b11b9db8e"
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
