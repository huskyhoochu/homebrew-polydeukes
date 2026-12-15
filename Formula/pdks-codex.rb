class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.28.2"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-codex-aarch64-apple-darwin-v0.28.2.tar.gz"
    sha256 "139bb92e6de22d5f548fd9a54062aed1ed67dc0497676cd8058db33581a09b9e"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-codex-x86_64-unknown-linux-musl-v0.28.2.tar.gz"
      sha256 "9217f4ec8cf669b7f9f9f1509d98c988f889754c7b62215d6a5a4e85be657962"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-codex-aarch64-unknown-linux-musl-v0.28.2.tar.gz"
      sha256 "f5a373badbfb064d3da695d9ac16b9016922e0c2b125245f735619ad54a092c8"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
