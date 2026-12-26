class AkashaGate < Formula
  desc "Let an AI assistant act outside only within the limits you set"
  homepage "https://github.com/akasha-app/akasha-gate"
  version "0.2.5"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "d9dcbef4fd54690979cd9860584c717b0db66ab97a77256a90482853d7a3c10b"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe640fd07b89d682ec3d91d85702dc68a1f637587459a6b9a18e4c8f86635b0e"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ddb7e76fcf54e443dbc863f386de471e25b763ea49af9e782a42e4acc541025f"
    end
  end

  def install
    bin.install "akasha-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-gate --version")
  end
end
