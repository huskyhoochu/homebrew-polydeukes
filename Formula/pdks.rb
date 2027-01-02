class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-aarch64-apple-darwin-v0.32.6.tar.gz"
    sha256 "d0447e1ce2737f35b639f320942f082d56a1fe630efe3cdee03ae8a70ab83b4d"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-x86_64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "b9d5f1b2ab6b8783e360afe7d0ad3b40e5303ada18dcafd77d61c2cee884751a"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-aarch64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "d4f7c02faa6b547c35d62fb4112adebf2d6b9647fdab1fbb576e87b5af2e9d58"
    end
  end

  def install
    bin.install "pdks"
  end
end
