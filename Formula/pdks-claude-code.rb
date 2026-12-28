class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.2"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-claude-code-aarch64-apple-darwin-v0.32.2.tar.gz"
    sha256 "f2c5f265e5112fa460a19a628b61999decf4c2991474410f53902272d40270f9"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-claude-code-x86_64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "3c52c4e4298d9ec0f4aeaf1608052e4635be2f93bac95381db158b6d471f2514"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-claude-code-aarch64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "23a449db26b844c258a84212fdfd7147f6f3a89545b3151b56ba47d57dec1dff"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
