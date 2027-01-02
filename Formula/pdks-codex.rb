class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.5"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-codex-aarch64-apple-darwin-v0.32.5.tar.gz"
    sha256 "36a3a9dbf2631f70d41d2ce731cea023b44bac52ebce33beb5b7bf7065a809c9"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-codex-x86_64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "bb135c3fc1f2e77abed68c9bff01bb79e4669ab2cbf1ec85804b800adcf67549"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-codex-aarch64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "a697cc9d8feae993ee7b63719b0eed8990150badf21266f152e12f951ccd2e2f"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
