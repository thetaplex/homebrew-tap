class Thetaspool < Formula
  desc "Run sparse Mixture-of-Experts models on low-RAM machines by streaming from SSD"
  homepage "https://github.com/thetaplex/thetaspool"
  license "Apache-2.0"

  on_macos do
    # Only Apple silicon has a release build. Intel Macs still need a URL to
    # load the formula; depends_on stops the install there with a clear error.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.2.0/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "42be61061c4a76330a8f01f4e924e7737628ca576c1fa378f15159ec06469163"
    end

    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.2.0/thetaspool-aarch64-apple-darwin.tar.gz"
      sha256 "42be61061c4a76330a8f01f4e924e7737628ca576c1fa378f15159ec06469163"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.2.0/thetaspool-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49c1bd4b1edaaf637e626c3ef6915ae6da6328eac713f0484b09ebf0f278def7"
    end

    on_arm do
      url "https://github.com/thetaplex/thetaspool/releases/download/v0.2.0/thetaspool-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9db9c14d72aa69cddcd1dee3a90b20fd546bdf981f07cebd498f3d66001775a7"
    end
  end

  def install
    bin.install "thetaspool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thetaspool --version")
  end
end
