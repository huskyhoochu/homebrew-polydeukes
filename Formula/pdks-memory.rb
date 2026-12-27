class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.29.0"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-memory-aarch64-apple-darwin-v0.29.0.tar.gz"
    sha256 "3c55114b5771ff1dbb16baaf9833aa4b8d10463d2047b9440d0de17134ecc2a4"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-memory-x86_64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "c1ed18a468281bb6538146c651d8db6e05a9be37618d83762d47f6e8cbc73772"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-memory-aarch64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "e8d4a362c6b314dea7f85c3dc5c0b46d95863ccd992f760eb9f16578e61a2127"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
