class TapCiProbe < Formula
  desc "Temporary formula to test this tap's CI"
  homepage "https://github.com/rhysd/actionlint"
  version "1.7.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rhysd/actionlint/releases/download/v1.7.12/actionlint_1.7.12_darwin_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rhysd/actionlint/releases/download/v1.7.12/actionlint_1.7.12_linux_amd64.tar.gz"
      sha256 "8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8"
    end
  end

  def install
    bin.install "actionlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/actionlint --version")
  end
end
