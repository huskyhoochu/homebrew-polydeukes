class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.5"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-antigravity-aarch64-apple-darwin-v0.32.5.tar.gz"
    sha256 "f82351e938e917e954f8d9aa9ddc9f7f88a81053c4743b29becf13559a3b5e13"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-antigravity-x86_64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "186f66c5000c5c68aa2ec99ce4a4ee07e89f7f2d53f7aa57d5d0aa68bd28590e"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-antigravity-aarch64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "de7872a79b939631beaf0b1b9bc785089a4de31fd907e08a2049e0c50bf90f36"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
