class AkashaArchive < Formula
  desc "Keep finished writing readable and easy to find"
  homepage "https://github.com/akasha-app/akasha-archive"
  version "0.4.1"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "88e60c96bcea2d38793a9f6b02062bc4acea71994ee8bc0f2bde7e749ef08afc"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebb62e539fab334986a7179d6aad260af46dc39ee9fc569f1523bd10615245c8"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf4e80493b233a1804676d1b4e778e7784a1180a1f54a020e7edf6ff035f796a"
    end
  end

  def install
    bin.install "akasha-archive"
    # The notices of the ONNX Runtime linked into the program.
    doc.install "onnxruntime"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-archive --version")
  end
end
