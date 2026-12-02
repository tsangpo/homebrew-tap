class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.40"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.40/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "21a12ff1813b41c554e8f2cb9ccba3e8c141cbf127a354f0629fe680fb2b6a27"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.40/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "2a2ae512debc6e24929e7fcbf9bc633ac6b1693f4fb8d5262b5978ff660d4fe0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.40/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fe6205f7650eba8dd805468610afce19fb944ff74730385a422bf64a5f6bedcc"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.40/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "038e4802edbf266c72d36810ff56a1f0bd76c16412bc8c6cd1f0fda2cf8c0f74"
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
