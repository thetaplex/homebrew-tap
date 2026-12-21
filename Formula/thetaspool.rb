class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.2/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "25348d5b8b5e23dff6eaa7d467909d4ac9d991cf9afe2593a3a7a1e276320162"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.2/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "25348d5b8b5e23dff6eaa7d467909d4ac9d991cf9afe2593a3a7a1e276320162"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.2/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96ede69e4f4b399e67252dc3255a3ecde848ae9882f9abe5b92e1131e2ba1dfb"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.2/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fcb4a968e8078e1c0d99fe61a1e02d3a7dd55a7b6ed23debfcede3dd7c7ffa2"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
