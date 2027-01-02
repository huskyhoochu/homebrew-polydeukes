class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.6"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-memory-aarch64-apple-darwin-v0.32.6.tar.gz"
    sha256 "620bcfb1560e24bfff5d1ba4f2e60c231c63a8ff428c282c08015abb0b7a8bf0"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-memory-x86_64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "8b19e0eb8892adaf3b568b5ba90554a0a18632209c785587a0c54a41b7745374"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-memory-aarch64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "99f5549cd22ef296cfd7cd2c3c18583920c48b6f94800c012afc8c3a64906c08"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
