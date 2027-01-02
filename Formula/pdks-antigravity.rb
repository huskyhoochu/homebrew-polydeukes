class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.33.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-antigravity-aarch64-apple-darwin-v0.33.0.tar.gz"
    sha256 "147ac339211a43bb80a19f82611d58e34b17125c934d7f55b86530873b7b7069"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-antigravity-x86_64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "de4ddb9707bfe0289ce7213acec628b0e1eab74f19b5b469aeac8fa336bf2617"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-antigravity-aarch64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "ff086e7f46708e6fd4295976705df5892d2075369482d08a17c1718149c55168"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
