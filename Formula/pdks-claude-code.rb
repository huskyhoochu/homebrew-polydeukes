class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-claude-code-aarch64-apple-darwin-v0.32.0.tar.gz"
    sha256 "4f57502104b84c2b8eee1559e28b69b0162b2ec64fcb851997f17035f95a61dc"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-claude-code-x86_64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "ac77cd9072ca3fde18425e6bad455f955f62198d70fdfaf0ee45583bde3d7049"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-claude-code-aarch64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "77e0273936d1b12918d93f43889d35230b35aaa2ea1585c5f03e1e0371da701d"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
