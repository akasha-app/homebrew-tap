class AkashaArchive < Formula
  desc "Keep finished writing readable and easy to find"
  homepage "https://github.com/akasha-app/akasha-archive"
  version "0.4.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "663dd683abe8e40de7ee2e9ef15cfbe87e50dedbb35fea79f25b2dc5096de8fc"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18e11f16c6b242cf59cbc6d4466ad0485f1b2901b97d729a56219ec7b6c4be82"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "574d3b13a73e9e341435c94aac2e43237bc159158dd5e465bce3d3f246dcc9bd"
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
