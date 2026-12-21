class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.0.0-probe/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000001"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.0.0-probe/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000001"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.0.0-probe/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000001"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.0.0-probe/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000001"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
