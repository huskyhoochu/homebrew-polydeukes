class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.31.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-codex-aarch64-apple-darwin-v0.31.0.tar.gz"
    sha256 "3e5228c43a82af5056ef2571316e812c422b8762ee2792e28fa9d0f4044539cb"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-codex-x86_64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "5079b854b48fdb612f58f245549ad04a8c9087d1d1af5bf60681ccf154ea9f18"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-codex-aarch64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "6d757d95cf122bf5d78becc18a4c41aad2da88b2dfd376677da12c6c09581260"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
