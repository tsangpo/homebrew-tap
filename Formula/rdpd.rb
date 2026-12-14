class Rdpd < Formula
  desc "Remote desktop daemon serving a browser RDP client over WebSocket"
  homepage "https://github.com/tsangpo/rdpd"
  version "0.1.0"

  depends_on "freerdp"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.0/rdpd-aarch64-apple-darwin.tar.xz"
    sha256 "3164abca576e18f62ea78e4e69e444ac6b5c9bd44de42cc73c547a8bc97fd006"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.0/rdpd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "05f9c0455c5e2f504f2995747436aeac588516b376f8383949ce2e12ed7ab765"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.0/rdpd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "de6725dad236f0417274609d1c63b86216c6803de7c4e356915b54748e3b3471"
    end
  end

  def install
    bin.install "rdpd"
  end

  service do
    run [opt_bin/"rdpd", "--host", "127.0.0.1", "--port", "8044"]
    keep_alive true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rdpd --version")
  end
end
