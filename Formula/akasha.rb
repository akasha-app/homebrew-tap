class Akasha < Formula
  desc "Turn an AI agent into a secretary of your own"
  homepage "https://github.com/akasha-app/akasha"
  version "0.12.4"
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
    sha256 "5cb43afa5a63bb61195482ae276db2f543380da7098b621e8d1a3b580dbf81a9"
  end

  on_linux do
    # Confines the agent; without it no agent is started.
    depends_on "bubblewrap"

    on_intel do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03dd1d0db13f4493de0cab0efe681e3987527cf9dbf36b06bcac5bdaf90b71d5"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4add6976b5e1cfd98ddfcc03f82f5a2d6e61a7eeb67b84f0575743e0648bc0c"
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
