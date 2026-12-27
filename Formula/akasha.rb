class Akasha < Formula
  desc "Turn an AI agent into a secretary of your own"
  homepage "https://github.com/akasha-app/akasha"
  version "0.7.0"
  license "MIT"

  # Akasha uses these when they are installed, and a secretary has no memory,
  # no archive and no way to the outside without them.
  depends_on "akasha-app/tap/akasha-archive" => :recommended
  depends_on "akasha-app/tap/akasha-cortex" => :recommended
  depends_on "akasha-app/tap/akasha-gate" => :recommended

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "3ef28cc2ee649c6ac61154b89721b0e97fd29a8b162a6fdcc78fa033bcfe0e11"
  end

  on_linux do
    # Confines the agent; without it no agent is started.
    depends_on "bubblewrap"

    on_intel do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "67ad6978b67715fd5444f84e00f18622e81e97189cbe49a1b60b1d497fd6750e"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1886c0a97091ea94033542a30c28f2ac7cb1bb2f177aa52f9a58d1e8c80bd488"
    end
  end

  def install
    bin.install "akasha"
  end

  def caveats
    <<~EOS
      A running `akasha serve` does not follow an upgrade. Start it again:
        akasha serve
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akasha --version")
  end
end
