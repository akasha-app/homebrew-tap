class AkashaCortex < Formula
  desc "Memory of an AI agent, kept on your computer"
  homepage "https://github.com/akasha-app/akasha-cortex"
  version "0.7.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "9227a74b6ddab281c10a72f809e04b34ae962c2c3dd48ba5cb31263228471e05"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28e445dad92c3226da4a09dd39cb86734c50f4cd2d7adb97de1498e6f88f5480"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a480096328921c909b2f4b92e8b5fdc426b6683a34db243230652f997ae7a5e"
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
