class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.106"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.106/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "8ec70dc75beaa468a393e3f51295728305969567c948617762bd56a54dafbd60"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.106/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e5c6dbf65a3c6f606222f41d225362707c813d76e2fad1f9c09fe36f0e6b7a81"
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
