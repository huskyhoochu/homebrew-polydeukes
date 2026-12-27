class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-antigravity-aarch64-apple-darwin-v0.32.0.tar.gz"
    sha256 "a6a00881e158a2c0273fe978a6435a20bf30259692c33e7e7853992382a17217"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-antigravity-x86_64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "e8fef89af2f807f440ae6bbfa2b1619ceeb1ccf46da2719f0ddb7621f5982200"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-antigravity-aarch64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "8399a8a9500ff1500319dd284fb05c0dd6bb72226a30b1cfbf6ed254419a7c75"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
