class HerdrWeb < Formula
  desc "Browser client daemon for herdr-core"
  homepage "https://github.com/tsangpo/herdr-web"
  version "0.2.67"
  on_macos do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.67/herdr-web-aarch64-apple-darwin.tar.xz"
      sha256 "a96404adbb2a44e5be121a4ab0768d11a64118ab23cf1e9c0fb047f1e28bd5ef"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.67/herdr-web-x86_64-apple-darwin.tar.xz"
      sha256 "7571d0c97b6eaa0053059c7ce6efee5b842140edab3350bc5be1c392bfb6cc0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.67/herdr-web-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6829d719c1a80a22949eecf2aaca3efd48df3985c8cb874ee2aee9af8cdb4a5a"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/herdr-web-v0.2.67/herdr-web-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f49019a2c89b982d4851fd0f4431b73ac83d9bdbeef8691ad0c93f94395a6ded"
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
