class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.33.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-codex-aarch64-apple-darwin-v0.33.0.tar.gz"
    sha256 "9b4d11fe9f9649dceb1d14e9628c546416de2cfdb562e3502523da2804d8babc"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-codex-x86_64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "058dc502e6a7f2d0320d7c2ef182aabc437aafd6c6cf6caaf044fb2d26b9020c"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-codex-aarch64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "c22ae950fe3fbfe86dd3098dee6eb8e82f1dd5116c17b40ece3be993660486f1"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
