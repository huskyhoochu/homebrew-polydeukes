class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-aarch64-apple-darwin-v0.32.0.tar.gz"
    sha256 "089b589d8c0a629df003e3b014c49b18bee614854b07f3af6fc21509984d358c"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-x86_64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "986ac0d3b7b5ef77468eb6baa1529af210c5bdee83571b5fe64cb5858ecff846"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.0/pdks-aarch64-unknown-linux-musl-v0.32.0.tar.gz"
      sha256 "f956eb96fab7e4addc454b4f58a105b53013758e86e67bfbfa78f5a0d4942a36"
    end
  end

  def install
    bin.install "pdks"
  end
end
