class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.29.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-codex-aarch64-apple-darwin-v0.29.0.tar.gz"
    sha256 "ca670479efed9c02031fd64e573c58e4270db0f97705b5528392707a48d5c53b"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-codex-x86_64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "81fd39bfb3a83c5ba17dae34e309736d1caa686953dcd1c5418b6aaf760f1bfb"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-codex-aarch64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "f7c949c62fe3fa76d34089b669b0cf54f5c7a13c6234b1b9a5a4c0abfe22e6cc"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
