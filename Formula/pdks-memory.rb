class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.31.0"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-memory-aarch64-apple-darwin-v0.31.0.tar.gz"
    sha256 "054a393021a4e88781d157c46527fa945bc2ee6da31de2a5cb994e969b65b663"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-memory-x86_64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "dcdf9b0f43900c19a00c92d3a626ae2c5de00dd0980ba0b659e242fb061e205c"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-memory-aarch64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "84c506f44c99a001b9e9573f2239a387b7e41376782d33d0a7ec2cf57b06d503"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
