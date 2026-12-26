class AkashaArchive < Formula
  desc "Keep finished writing readable and easy to find"
  homepage "https://github.com/akasha-app/akasha-archive"
  version "0.3.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "ace511abcad5c644283ff2c002117a7c3857c456773ca0d5dc9d2443aa767e5e"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9742b886efdc614522f0cecdd4fbda0d522e9cf20d42b9ba77b64475f3f0585d"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-archive/releases/download/v#{version}/akasha-archive-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e87e13c50a66254b570ea5d6db0347e053c304d7d636399d085ba20534fd553"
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
