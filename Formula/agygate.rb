class Agygate < Formula
  desc "Set up CLIProxyAPI, Orca, or Antigravity CLI from a refresh token"
  homepage "https://github.com/andreeyka/agygate"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-darwin-arm64.tar.gz"
      sha256 "9190fb58adbfde702616b3fa1ad8a77eca8da25a139f906c48ff93658882525a"
    end
    on_intel do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-darwin-amd64.tar.gz"
      sha256 "cce87243e2508619c28cb97d8b8f02c183286926a35f00d8b4e8983e7554a90b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-linux-arm64.tar.gz"
      sha256 "93e4d536237cee3767ba9c97c18688393ec3d9d7bb681dbfbf6c94aa65d7a668"
    end
    on_intel do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-linux-amd64.tar.gz"
      sha256 "7545a880ac1a0dd411405045e1012c74814da997a95c8f211c7de90a1ce82902"
    end
  end

  def install
    bin.install "agygate"
  end

  test do
    assert_match "AgyGate", shell_output("#{bin}/agygate --help")
  end
end
