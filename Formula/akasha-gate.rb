class AkashaGate < Formula
  desc "Let an AI assistant act outside only within the limits you set"
  homepage "https://github.com/akasha-app/akasha-gate"
  version "0.4.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e57b5de30a723ed638caec5fb083ba619d3abf93510620b99980dcc9539b4130"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18dc4df6045e77c55d8d6bd7eb36d9653f6addd9745f197e5f3711b664a95203"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f332f92f7f9da592fc894648b80be5400c24bd6972b2b5ab051c22948428726c"
    end
  end

  def install
    bin.install "akasha-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-gate --version")
  end
end
