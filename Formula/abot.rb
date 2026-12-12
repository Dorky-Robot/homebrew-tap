class Abot < Formula
  desc "CLI for a git-based ecosystem log: orient, start, land, dead-end, park, ticket"
  homepage "https://github.com/Dorky-Robot/abot"
  version "2.10.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.10.0/abot-aarch64-apple-darwin.tar.gz"
      sha256 "763898e99734eafbec7a10985117d8abbccef34ab0fd81edeeea5f3024ce1ecb"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.10.0/abot-x86_64-apple-darwin.tar.gz"
      sha256 "d8da7ec8d2f89143a2d482298964cb16a0f64af00f1ef91d5cd589f988438f69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.10.0/abot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c29d73fcd5cde72d337e80c64eac271acdf77485c8fd3422dba9fd397520c62c"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.10.0/abot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6175276976c4469f704829788a66c5b3732063c31b250bc429dc643e2a967023"
    end
  end

  def install
    bin.install "abot"
  end

  def caveats
    <<~EOS
      abot reads the ecosystem log at ~/Projects/ecosystem-log
      (clone Dorky-Robot/ecosystem-log there, or set ABOT_LOG).
      Begin with: abot orient <project>
    EOS
  end

  test do
    assert_match "orient", shell_output("#{bin}/abot --help")
  end
end
