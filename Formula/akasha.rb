class Akasha < Formula
  desc "Turn an AI agent into a secretary of your own"
  homepage "https://github.com/akasha-app/akasha"
  version "0.12.1"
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
    sha256 "c901fe9b8d0a623ff9ee13b506cdf80c2c8c76054973997c311a8cf9ac5a00e1"
  end

  on_linux do
    # Confines the agent; without it no agent is started.
    depends_on "bubblewrap"

    on_intel do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f40de4264ba8817f758ab828c2a1c3a101bab85259bface9da3cb89ca9928891"
    end
    on_arm do
      url "https://github.com/akasha-app/akasha/releases/download/v#{version}/akasha-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "376f959fd882332d9d67edf71b672d94d8ca4bd45f482a6600ecca1fe4f01504"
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
