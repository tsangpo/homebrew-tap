class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.44"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.44/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "1fd9f6f4c72d4f2d9de967d3837a2765c68fdeee85160c8242027de82fe8c698"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.44/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "e134edce8d395d547c040b39fbbef8f036325d8e799730f7e04417c7bcda0efd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.44/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2624e5a35f87fd44b590ab8295e02d13d1198725c70dff5a9e102ce47abc2716"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.44/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2e7721dae923ba96c392e679c2d87fb9d1cbd4aec06a03498c68063a79f96686"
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
