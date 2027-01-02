class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.34.0"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-memory-aarch64-apple-darwin-v0.34.0.tar.gz"
    sha256 "3fdc2d84b326494b7d3a1f14d0a76b2550c07103e38dcb27c9115e3774b18921"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-memory-x86_64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "09b30a1aba3b57a43e1dbd2952bd05eced3c840513fdde578b8907e5f5262db6"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-memory-aarch64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "65556fb65a9e24f30eccd80f470f7fb3b13b36e30c6fe6373eb0ffe8e6d9daf6"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
