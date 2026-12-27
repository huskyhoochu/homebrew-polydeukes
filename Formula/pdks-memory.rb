class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.0"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-memory-aarch64-apple-darwin-v0.32.0.tar.gz"
    sha256 "bfb724a36f596981a942ca2e1f0345e236ddda2a7a7558e3f8e7e7b571aeb223"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-memory-x86_64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "509bd8ef66cf55deb10affd189bebfc3f2e2b7d7bb791e91109e3fb11d4a1a69"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-memory-aarch64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "4d03091a91140ec679ab63762d31c86fa70da639150aa2f4c20961f949107c0f"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
