class AkashaCortex < Formula
  desc "Memory of an AI agent, kept on your computer"
  homepage "https://github.com/akasha-app/akasha-cortex"
  version "0.6.2"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "a541f360e1362802e716564b76fe758059baf26bd52d6cb3d200446be05c2237"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d67a7a69d03a01cf08f882506b7aac63ba6fcadd7340d79c2efc3b4c814f2b4c"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-cortex/releases/download/v#{version}/akasha-cortex-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c9eb474fae50278eaf143164845609b3311e01d99fc198b8f7a7e97c6ee73d9"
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
