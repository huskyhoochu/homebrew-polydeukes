class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.4"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-memory-aarch64-apple-darwin-v0.32.4.tar.gz"
    sha256 "64afa8fe09dd1db66bcf9c9ba439015dfab00663b8097b0f5b02247136c0dd9d"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-memory-x86_64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "17d2de0714fb4aba89a25be52d2e12029716c11c5f9ea7b6df652a0d16444ba5"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-memory-aarch64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "2fbda72bd866caf5791c3facf571a306355d2d6a303d0178625c1e00ad7f3a82"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
