class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.3.0/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "1858ea5fe9f54937ccbf27305ced094b776a1d7e16fba6746e7211a242c61bd8"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.3.0/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "1858ea5fe9f54937ccbf27305ced094b776a1d7e16fba6746e7211a242c61bd8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.3.0/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f3260bfca7e47f3c05372b18bad34dfcc27992a4ca9d9ceedfc7f8bfb54bf7d"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.3.0/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "beeb0a160a36e10d381a43921b5a4420db0aad335a61a38ad16a88c193ff9e9d"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
