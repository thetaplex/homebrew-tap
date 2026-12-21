class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.0/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "99ffdaf1a58bf940aa6e23b2b09edddb098b3d95e06f354fd70d995abe4a5262"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.0/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "99ffdaf1a58bf940aa6e23b2b09edddb098b3d95e06f354fd70d995abe4a5262"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.0/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "469ff78bf246a40aefa826c1ebd389b5a9b03cc0e6a104c635cb4933ce023665"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.1.0/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6cc8b1205a8ddef007d914cf08dde3c2ba5f614d6f214a9abe0fb171f5951862"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
