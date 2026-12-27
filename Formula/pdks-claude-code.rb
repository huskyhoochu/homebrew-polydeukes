class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.31.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-claude-code-aarch64-apple-darwin-v0.31.0.tar.gz"
    sha256 "d4dcc47037c5418a68bd27628cb8a87abfa35a5cf0281400bb5b7869ccea6e48"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-claude-code-x86_64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "481e3fab92eb80043b3eefe1a527800976edc2fd7b70cb0014155e88adda3713"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-claude-code-aarch64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "7a6320bc6eb2f01ac8c0e442db0cd8bed1e5dbf491f0f00b62390226a9336358"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
