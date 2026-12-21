class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.96"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.96/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "72a26b47bdec6effd8efe6327f8927c52ced1661c89d22a2fc8d45caee52bab7"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.96/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "df0ae48fd6e0d4e9893644964a24606150e50272af163d75c004636ae7e01cae"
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
