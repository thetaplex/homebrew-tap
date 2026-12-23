class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.4/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "5425c9182f2fa42a0d198f073dfda9955964d4a42b3966d0014564210a110f63"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.4/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "5425c9182f2fa42a0d198f073dfda9955964d4a42b3966d0014564210a110f63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.4/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "477b1b19734f6a98c610bfd4ca31b2a7f653b8fa467d927143a9811195d6659c"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.4/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a2fa8fadad0b6a912d719dda718682ae888ee0dba9962c9bfa06b4aea5edfae"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
