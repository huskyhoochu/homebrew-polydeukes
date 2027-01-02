class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.34.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-codex-aarch64-apple-darwin-v0.34.0.tar.gz"
    sha256 "e8d305f382dbad402b520eb69e717908730613b9f56f92f0b0e08f8ae591e2a4"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-codex-x86_64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "bbd296f6aa1febc9ef8c7ded64c55909131c1ad6e1e4e5591aeba79d941f304e"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-codex-aarch64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "dad46880bc7d36938b9823efc7f1b986c41f74e47b64d1b3754d0186bda7130b"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
