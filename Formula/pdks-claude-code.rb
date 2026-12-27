class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.29.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-claude-code-aarch64-apple-darwin-v0.29.0.tar.gz"
    sha256 "b95871afe351cae3c81f9e341c601d825467b5f29c2b219ced608275cc345fb8"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-claude-code-x86_64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "eae7ff327427b5378a4b9f2e6e411ca81cb560b09ee64d1f377304f6a4375b63"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-claude-code-aarch64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "bcbdf7b45ba9c10714c28432123c59312c67499fce697a0befad6793a1f65376"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
