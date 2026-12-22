class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.98"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.98/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "70c354f43208d074da5b66a62bd79ada85de43e4eef519c9fc0903db230c294f"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.98/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cd61d9e94231f89b1a9c2b0de9fe59622fa94528469581b49dc132f1549ca1a1"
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
