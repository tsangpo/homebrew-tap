class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.57"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.57/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "2a53b44188e08449d7e10f76650a92c6e1d289aa49da34ffc75f05a5b3769387"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.57/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "d947131b4ea21c6dc64665ba293fa4c2f231fbdb5bc7b2535f06609fe20ab16c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.57/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0abce5168224564013cbb1c7f16109ff54fc6419d89375ab86dd0e99fcef7d8e"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.57/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "db4bb7d6b683f023753279faa805a666cc0887fa861f31bbfd55853f58a10321"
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
