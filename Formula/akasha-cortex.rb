class AkashaCortex < Formula
  desc "Memory of an AI agent, kept on your computer"
  homepage "https://github.com/akasha-app/akasha-cortex"
  version "0.5.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e677cc62e0ad6c8d24bbe41c96854a46ade113b0438b6e54633de1e26a43102c"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1d81bcb3e851f9a47ebd69d3b4a0f38f0154be3725e54b55a50025dbce8c675"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e5065c3fc983fff9255e0efbbe5ec72b5dc32ae4385786bb9416f2024d1fbf8"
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
