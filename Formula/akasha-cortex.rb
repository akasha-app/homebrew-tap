class AkashaCortex < Formula
  desc "Memory of an AI agent, kept on your computer"
  homepage "https://github.com/akasha-app/akasha-cortex"
  version "0.6.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "9fc0cd8bdab692d5ca2f2c11331bd17f4852f3fc55188cc51b3e25f262d987a1"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eeeb6564e84d730fae47dd99bbee4ed954f253ecf34e90a9139e45975a140448"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a92111feb55b8134eea1e4a7752a89f8fe2c2b91a542b954d7cb86d2a4350296"
    end
  end

  def install
    bin.install "akasha-cortex"
    # The notices of the ONNX Runtime linked into the program.
    doc.install "onnxruntime"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-cortex --version")
  end
end
