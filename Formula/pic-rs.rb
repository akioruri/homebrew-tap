class PicRs < Formula
  desc "Upload images to GitHub or S3-compatible object storage"
  homepage "https://github.com/akioruri/pic-rs"
  url "https://github.com/akioruri/pic-rs/releases/download/v0.1.1/pic-rs-macos-arm64.tar.gz"
  sha256 "a70635dac06753f86845e93161729efeb6f03d49af81cca50dd6c51d64f2e42d"
  license "MIT"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "pic-rs"
  end

  test do
    assert_match "pic-rs #{version}", shell_output("#{bin}/pic-rs --version")
  end
end
