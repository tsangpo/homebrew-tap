class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.91"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.91/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "aaa1e7801ef2fbacce0cf9db58f1548913c8d58050f81de5d74284c7b7ffb64b"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.91/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "544ceba7f31150e91c47eaf84a4276c0f2f8c4f9e64249e6a375458de971b6c3"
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
