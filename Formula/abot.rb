class Abot < Formula
  desc "CLI for a git-based ecosystem log: orient, start, land, dead-end, park, ticket"
  homepage "https://github.com/Dorky-Robot/abot"
  version "2.12.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.12.0/abot-aarch64-apple-darwin.tar.gz"
      sha256 "7314b1737ca61e865623d7825a7f343a3b7fff59900f4d7669cd5576c6fd7ce5"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.12.0/abot-x86_64-apple-darwin.tar.gz"
      sha256 "bf1a40cb7da0d180110dd4c929b9857b67ead2ad4de650eca4a5db6b368d313b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.12.0/abot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdeec8b604d8a4608171e010df8b67d9c5ea6381e9bb665982b4d6578217a764"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.12.0/abot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32cf12b8a54083e8bbb345c2a03628fdedc767b6712397eb52729b5504614d07"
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
