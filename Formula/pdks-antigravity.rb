class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.6"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-antigravity-aarch64-apple-darwin-v0.32.6.tar.gz"
    sha256 "8e56e7e518299cc3ea6af377957022d594d29de0b3392fe3152501fbe49bb562"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-antigravity-x86_64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "96467e4ff994ebf3164078118e8e2d169c04aced482bacc2c0ed5d276d1d999b"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-antigravity-aarch64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "4a864524c03eaa01f923577d2f1f50818a8d1a119418ba1c59ca95b8770899d8"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
