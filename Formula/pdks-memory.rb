class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.5"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-memory-aarch64-apple-darwin-v0.32.5.tar.gz"
    sha256 "60b2e547e4b2a7fff77155f003b0b97be88712de1d00e4f3317da26db4e27e19"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-memory-x86_64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "11ec71aea73a69b42043bddfc9c5adc32b9bfd3a83822bfdd157b8fde9057165"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-memory-aarch64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "5ebc44cbdfa1b2a5ce881c0d9ffe9fc106547641e848035c58012abda47b44bb"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
