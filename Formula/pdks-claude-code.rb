class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.4"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-claude-code-aarch64-apple-darwin-v0.32.4.tar.gz"
    sha256 "b02d85ce2c4d4aa64e5a7ba170ee7c04fb5830abeabcf8e9997dc6c40b2e39a8"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-claude-code-x86_64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "186539e956ad32df22fc50c78e70d984e6869084b629b966bebbd37796c68833"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-claude-code-aarch64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "e838ceb6f0e5202d4a01876d83dbcc4f0d0696197c6007a1fc1e1f56dc3941b8"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
