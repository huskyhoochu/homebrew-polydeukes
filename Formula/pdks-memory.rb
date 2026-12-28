class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.2"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-memory-aarch64-apple-darwin-v0.32.2.tar.gz"
    sha256 "84beca80e4c91bbb2feed5626ec7aebeaf84ad48f96b2896970714f13dc994c4"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-memory-x86_64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "881c035c317a49bbb0ca5eb26ab1e7f309405c6c2259f5c7259df0bb68dccaf7"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-memory-aarch64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "3c80d73194ffdb29cc59451302a4410458d71ffd314eff0b23ce5d7ee8e391fb"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
