class PdksAntigravity < Formula
  desc "The Polydeukes host adapter that connects Antigravity to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.2"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-antigravity-aarch64-apple-darwin-v0.32.2.tar.gz"
    sha256 "3cc7e212942d8879a9be0db703a9de455bb078a3b122056ebec51fd8a19c51c5"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-antigravity-x86_64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "1c9a593321831a9f585f7eabf62be9d7acb943ae9baf3b8e3b6a6952c9accf3b"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-antigravity-aarch64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "d1c2095c9153332042b50a93519b9e9276cc43733de8117549de3737ae49a38a"
    end
  end

  def install
    bin.install "pdks-antigravity"
  end
end
