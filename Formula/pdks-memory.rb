class PdksMemory < Formula
  desc "The Polydeukes memory extension, run as pdks memory: answers from the markdown files on every run and keeps no index file."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.33.0"
  license all_of: ["MIT", "CC-BY-SA-4.0"]

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-memory-aarch64-apple-darwin-v0.33.0.tar.gz"
    sha256 "1baa4d1941dced55e0286450645355f767954b5d6a6ff848dcf0d003c4678057"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-memory-x86_64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "11c78731899e528d6b42c5bceb3e1bc98acdb6c72a61ed528920e3f204bc0521"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-memory-aarch64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "961cfb5f0929f4384c27519b07d38b1f328994e9b26bebf9fd598b6620568780"
    end
  end

  def install
    bin.install "pdks-memory"
    prefix.install "GARU-LICENSE", "EN-KO-LICENSE"
  end
end
