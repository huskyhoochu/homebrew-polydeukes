class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.4"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-codex-aarch64-apple-darwin-v0.32.4.tar.gz"
    sha256 "78d3945ff08d1725c3eb0332cf3e4ee9845eb332180d57c768c760d2a0f27c49"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-codex-x86_64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "3c936aa28c7ee29e3ff5ca0054a888612d216cb1a12b252677d6073bc792de58"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-codex-aarch64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "32e32424dc502d1dba1f5d6bfdcaa2de885b22285c99c93c1246ef4687b7bbbf"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
