class AkashaArchive < Formula
  desc "Keep finished writing readable and easy to find"
  homepage "https://github.com/akasha-app/akasha-archive"
  version "0.5.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "7ffdf51a87a54bcc53b18c9f16ba8b6930695da703143e69f7e15d848dc59085"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fa8a871b9cacd8114ec494ae4f5f46406907109203282683524256113ea1ade"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "045a21b2f8d154055f891575d92ac9ca9a0c8e85afb4add9db2ab75aaa21531b"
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
