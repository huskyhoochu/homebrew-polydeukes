class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.31.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-antigravity-aarch64-apple-darwin-v0.31.0.tar.gz"
    sha256 "b803b19b9db2033b0f9a871883f323c89f77a9060b627f1538a8d93bc4f8a52f"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-antigravity-x86_64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "5d12ee8da6feb9c9744544a2244757fef6878ccd1918e3950075506f9f5654a0"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-antigravity-aarch64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "2d089262fd6499cfbb814bea0e5a34211ef93ad1c3d564ae5af8f7af010cf32b"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
