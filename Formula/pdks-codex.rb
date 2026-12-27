class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-codex-aarch64-apple-darwin-v0.32.0.tar.gz"
    sha256 "627e13f60eb52404cbfdadbba560483a4650b1fc0682fcf49d114268bd84a19f"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-codex-x86_64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "26e7b8ecb781860144436a6e657b058575ff883d31e4035b500395e3aac30107"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-codex-aarch64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "4e547465ac30cf20577a09a59ec97a0f28493348a4a65f169d3ec9af42c43313"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
