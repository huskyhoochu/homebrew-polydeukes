class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.2"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-codex-aarch64-apple-darwin-v0.32.2.tar.gz"
    sha256 "10df165270bd4b8bec4f54c72c575cfee2e32abd2f2c7410077b794326bce27e"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-codex-x86_64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "229b411695d86ca9dbaf0f0d86e02d727ff4a337f7f67677049d9d0344a095e8"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-codex-aarch64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "263d705c23f692980635d3b522a305ba51add731e0feaa5ff8f768e86731304d"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
