class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.33.0"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-claude-code-aarch64-apple-darwin-v0.33.0.tar.gz"
    sha256 "e8c1f4ed99519b40176fde437f64f71755d0a82d5c5a38413692c8f92a051bdc"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-claude-code-x86_64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "3a72dbe623f3a1e52ebeb2eec8629b6fd5002323cbffd486748ad50695252869"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-claude-code-aarch64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "3d6eae5acca480a12969f532bb12126c415331fe60da90583310c7efb69a4afb"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
