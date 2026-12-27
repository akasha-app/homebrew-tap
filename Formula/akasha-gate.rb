class AkashaGate < Formula
  desc "Let an AI assistant act outside only within the limits you set"
  homepage "https://github.com/akasha-app/akasha-gate"
  version "0.3.3"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "9b81bcb9e66917810509e5e3ccdc19526ead3fca05a641d4d06b7108328cf3bb"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "676a247bcab204e5d81ac70b8428e7135ddc47efca496753648cbe59786e7eff"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ccd4fdf2ee7d1b18274abb813218b013c57302269157757040685eae2bd756d"
    end
  end

  def install
    bin.install "akasha-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-gate --version")
  end
end
