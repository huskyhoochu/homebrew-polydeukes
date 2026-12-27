class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.29.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-antigravity-aarch64-apple-darwin-v0.29.0.tar.gz"
    sha256 "68ba34258e47ebcb063d42f9f704ed61653365ad83cd4988b64925aee5ca7bc5"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-antigravity-x86_64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "7fb647c3466dafae475b06193f4f6632848efae9b8895bb91ce08dabaa1bcb57"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-antigravity-aarch64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "d89c910d8a9c72e0b6c574b45c3a7ef0b1baf07b9a2c009ad21d1e75a922996e"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
