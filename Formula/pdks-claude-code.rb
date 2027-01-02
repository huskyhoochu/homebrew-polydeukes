class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.6"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-claude-code-aarch64-apple-darwin-v0.32.6.tar.gz"
    sha256 "554bd17ed8609ef35bbbb364380a17f18d5d0744b202b6b3d43296d7309d202c"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-claude-code-x86_64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "c0bbc1cc947be4576c117803af45c2dc78498f2776cc5eada38996ff8dce6650"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-claude-code-aarch64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "b9b72653e9ddbc7de8fe4a24e92e33387c4e162bccae53bfd8832b5ec59c8d11"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
