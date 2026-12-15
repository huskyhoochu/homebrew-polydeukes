class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.28.2"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-memory-aarch64-apple-darwin-v0.28.2.tar.gz"
    sha256 "97ba118acf40513d3025a2dd89222445850ac62ce046ef08c656e8dd427d9e3d"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-memory-x86_64-unknown-linux-musl-v0.28.2.tar.gz"
      sha256 "4b1b481f51084effaab2f0c055a3ea7e6d4592b2567770be57fbb4b0d1fac83d"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-memory-aarch64-unknown-linux-musl-v0.28.2.tar.gz"
      sha256 "17a7c2c524d16423170a63801e9895090d055ac6a86a035a489f5bb559cc7ac4"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
