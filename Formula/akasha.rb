class Akasha < Formula
  desc "Turn an AI agent into a secretary of your own"
  homepage "https://github.com/akasha-app/akasha"
  version "0.12.2"
  license "MIT"

  # Akasha uses these when they are installed, and a secretary has no memory
  # and no archive without them. Gate, the way to the outside, is a part of
  # Akasha itself.
  depends_on "akasha-app/tap/akasha-archive" => :recommended
  depends_on "akasha-app/tap/akasha-cortex" => :recommended

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves the version and every sha256 to a new
  # release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "ae1c2230ad27e8df8300d931fd09741f37c4fb533d7aff06c0291eb9e572d0a6"
  end

  on_linux do
    # Confines the agent; without it no agent is started.
    depends_on "bubblewrap"

    on_intel do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c436284324f0ed3c984c2d1237d9b8ae69fb6e4e4fcd7b20a65642424159f6c"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a54a446e480c556aabd84136e3d8d19ef5ceb419ef6c9754082acf077b5c9dac"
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
