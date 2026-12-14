class Rdpd < Formula
  desc "Remote desktop daemon serving a browser RDP client over WebSocket"
  homepage "https://github.com/tsangpo/rdpd"
  version "0.1.1"

  depends_on "freerdp"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.1/rdpd-aarch64-apple-darwin.tar.xz"
    sha256 "1b244dd69238659e288199dcd664f3c3ba273ed40eb011f2bdff4174e3118661"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.1/rdpd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d32c583e542e7851a22be23b475b284a1d6af4b92719480bf98b58390090cf11"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.1/rdpd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f38ad71331c4a84be4b92bcbbecbb85bb4e343fee8f568f42c9da69d09ae8e8a"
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
