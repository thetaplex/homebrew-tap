class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.3/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "d3090b712790901331803dd55cd53a22b71a68c27ef1bbedc00ffd2d5286c56d"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.3/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "d3090b712790901331803dd55cd53a22b71a68c27ef1bbedc00ffd2d5286c56d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.3/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddb3b110c184404eba1611d1e0690ed2dbf1e452b639cc2f961e4dec9cb42e9a"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.3/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7a30d5cac803226b5d84ae1a47118da6d0b1fbc048d92ea49ac7ad085404ffd"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
