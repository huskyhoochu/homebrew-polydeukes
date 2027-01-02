class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.34.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-antigravity-aarch64-apple-darwin-v0.34.0.tar.gz"
    sha256 "f18cd1f066e8976f900e224699b774d5148384f91a51af461bd73c6f3b7af84d"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-antigravity-x86_64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "57b0c5a34b4c76f8ee6970862a4f77e96340427e72f6229d19edb75190a23848"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-antigravity-aarch64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "e2da5f85e9a7951674b7d5a6d64ad9836f7b84c281ca99308ebaf5b6e3e9d33a"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
