class Tunnels < Formula
  desc "Cloudflare tunnels across a fleet of Macs: a config file, a CLI and an agent"
  homepage "https://github.com/Dorky-Robot/tunnels"
  version "0.25.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Dorky-Robot/tunnels/releases/download/v0.25.3/tunnels-v0.25.3-aarch64-apple-darwin.tar.gz"
      sha256 "44a95737909dd16dcd43be11e533d68545c0602e8f15bc9cb0759543f06f29a5"
    end

    on_intel do
      url "https://github.com/Dorky-Robot/tunnels/releases/download/v0.25.3/tunnels-v0.25.3-x86_64-apple-darwin.tar.gz"
      sha256 "cf4067f3e72aa6992346b7921acf13062303d5e6185c5dd0f6976918197461eb"
    end
  end

  def install
    bin.install "tunnels"
  end

  test do
    assert_match "tunnels", shell_output("#{bin}/tunnels --help")
  end
end
