class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.1/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "697a37791fe1d6885af4579e88e30a0d266dc3569c85a5ee6a14583a549bb8bd"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.1/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "697a37791fe1d6885af4579e88e30a0d266dc3569c85a5ee6a14583a549bb8bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.1/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7fa025139dc4835d839aa4b904a7e25e5af63add2cf4a895769fbbd5456c8cb"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.1/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba89a1478208fc53a9695fafafdb06d1840d1f7c8a0822ab2919477a7b071d0d"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
