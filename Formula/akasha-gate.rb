class AkashaGate < Formula
  desc "Let an AI assistant act outside only within the limits you set"
  homepage "https://github.com/akasha-app/akasha-gate"
  version "0.3.1"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "486c36df706a1a31e6b6c7a7d65a125ec9c7458a2213389b883c23709b3ffef0"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f08261799ccac13217d16be2b60bd233cfc4a745ee6fc4e65583415ecdc4947"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6055310015f122bba541fdd77cf5c421ad0c429f8e89f4e4712a38dedd14f45"
    end
  end

  def install
    bin.install "akasha-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-gate --version")
  end
end
