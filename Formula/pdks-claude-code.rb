class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.34.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-claude-code-aarch64-apple-darwin-v0.34.0.tar.gz"
    sha256 "6af733dcc2ec130f63c096118cd8eabb6197d4620d4236e519829f593f8abe21"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-claude-code-x86_64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "4e50e6fff875c6b343272f727f887340a22bcce638c167b5fa4884fa39b73227"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-claude-code-aarch64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "2640ba57d328b27ecf110983ec634027d6d2193aa7404841dbd2290ddb7a6a87"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
