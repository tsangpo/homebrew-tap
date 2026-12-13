class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.55"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.55/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "c66fdc146b513ea03b1eb3b0ed226d910620f7186e42fbdffac7841f3853a21c"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.55/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "d369a628c402fedc93df22c5ecab0a62ae3b157a8791f8c4acb3dc1c8b971589"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.55/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6abd06c73619c4d4d0580a12a7b86594baeb66f9b2e84285ac6c3dfb40ac28cb"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.55/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f2a322d2f301d580718124d4cd907a148132db04c8db7494b8b7fdebe9b4b157"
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
