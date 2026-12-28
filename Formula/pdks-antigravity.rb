class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.4"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-antigravity-aarch64-apple-darwin-v0.32.4.tar.gz"
    sha256 "8e86fcecd8cc07363854d7e25ab2db64172d9d4aad476de6f078e4a9bf8ccd47"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-antigravity-x86_64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "ec3b845d95736fa80bfaf321d6268f445b68cea72892dd8a28f3bf015b73cdb4"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-antigravity-aarch64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "f817d9e959d437952ce8272a893504f7b78aae79061d4b71fa4286944874bb78"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
