class Akasha < Formula
  desc "Turn an AI agent into a secretary of your own"
  homepage "https://github.com/akasha-app/akasha"
  version "0.10.0"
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
    sha256 "dfff0d2ef5858c450ef30444dd87c99a745077381e8fbaa4fb7fe93125d20193"
  end

  on_linux do
    # Confines the agent; without it no agent is started.
    depends_on "bubblewrap"

    on_intel do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5421346df1f6339118487af3c9e14372afdd6ff8a8863ec452c4856112c75fb0"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "296125b285b7640345c11e4fe6a6c7a013afb0fc857d313a1c9be52beb2bbff3"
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
