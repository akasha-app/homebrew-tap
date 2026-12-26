class AkashaGate < Formula
  desc "Let an AI assistant act outside only within the limits you set"
  homepage "https://github.com/akasha-app/akasha-gate"
  version "0.3.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "23ac95cd635fafdfeac53d979d48616a9114eb97313e65a88bf9d43bbff3cec8"
  end

  on_linux do
    on_intel do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff1c03284b542672478ae0c31d1d63b98ab23d24551580acd0720b92394a884c"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha-gate/releases/download/v#{version}/akasha-gate-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa779c11117b8507e5852a0a6768bacecbe6df211dad3489c7893207631d3de8"
    end
  end

  def install
    bin.install "akasha-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha-gate --version")
  end
end
