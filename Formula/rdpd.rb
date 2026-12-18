class Rdpd < Formula
  desc "Remote desktop daemon serving a browser RDP client over WebSocket"
  homepage "https://github.com/tsangpo/rdpd"
  version "0.1.2"

  depends_on "freerdp"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.2/rdpd-aarch64-apple-darwin.tar.xz"
    sha256 "877d7795302c6c4d1de8f55c95ea20ebed237ca2f49b846e661f7b6373c50db2"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.2/rdpd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "95a9767a9e8cf3d851af6a86c43ba896a0f1162f28dc72523807030e8f3aba1b"
    end
    on_intel do
      url "https://github.com/tsangpo/homebrew-tap/releases/download/rdpd-v0.1.2/rdpd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "566f58eb7c73d842567d22983746ad66495afeb4c37c7531ab78d0a22d8dbd32"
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
