class Abot < Formula
  desc "CLI for a git-based ecosystem log: orient, start, land, dead-end, park, ticket"
  homepage "https://github.com/Dorky-Robot/abot"
  version "2.11.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.11.0/abot-aarch64-apple-darwin.tar.gz"
      sha256 "ce78ace3741110617eadd297181d389d2dd1d020c6347c68d7dcf7ad2adddb02"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.11.0/abot-x86_64-apple-darwin.tar.gz"
      sha256 "b4c3e226e62da5a1a480f7546ecb4493e23babeda1caabce90a7a413e95ee302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.11.0/abot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed901662fee7c3dfc934203cc4f40063ba6949a0e5b55f0af878554c62582627"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/abot/releases/download/v2.11.0/abot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ff0f5a900ce32ea6954b9161164c10250bd4ffe6d197db7f666a49702da06af"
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
