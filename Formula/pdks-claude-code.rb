class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.28.2"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-claude-code-aarch64-apple-darwin-v0.28.2.tar.gz"
    sha256 "1067658d15a1fe0a17f2df95688a26ebc726073ff5b885699fc409b4ee4575d0"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-claude-code-x86_64-unknown-linux-musl-v0.28.2.tar.gz"
      sha256 "468ba6694b0ed12739853c6ad9317503f8acd6bb6c9b931aeef9f273ae59feb2"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.28.2/pdks-claude-code-aarch64-unknown-linux-musl-v0.28.2.tar.gz"
      sha256 "8749de75ca1c228dd8dce9711f7ca8a33dd3e788036c59f667cb8329fa9daf2d"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
