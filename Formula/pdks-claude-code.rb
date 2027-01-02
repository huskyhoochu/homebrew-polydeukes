class PdksClaudeCode < Formula
  desc "The Polydeukes host adapter that connects Claude Code to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.5"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-claude-code-aarch64-apple-darwin-v0.32.5.tar.gz"
    sha256 "bf9b40ed852193f35b55812dc5e983609f6f3d1d985d2fcfdcc531d099e98b3e"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-claude-code-x86_64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "3fff2ee162db703f371a3754cf637a1131658528f17233a325ffb67624023337"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-claude-code-aarch64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "9d2d26916c79f79a3be72e471931eb8f64bdcc7ba623f69e299f2115001b72dd"
    end
  end

  def install
    bin.install "pdks-claude-code"
  end
end
