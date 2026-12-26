class AkashaCortex < Formula
  desc "Memory of an AI agent, kept on your computer"
  homepage "https://github.com/akasha-app/akasha-cortex"
  version "0.6.1"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b1d7c02ef9c5fc3cb9002724540393c52a4ad2fa1621231210e72a5d27302174"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29d162a76e655696ffa09c53649381bb2ca7de58a4fe7fdad4c0559a3ae49622"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f13b2c7d005ec478c1fb3b69b3705bbddeebfa455f27499ad36348ed2fcd5cdd"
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
