class Agygate < Formula
  desc "Set up CLIProxyAPI, Orca, or Antigravity CLI from a refresh token"
  homepage "https://github.com/andreeyka/agygate"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-darwin-arm64.tar.gz"
      sha256 "754f19c1b6159ea4a8be2156a8e007774418ebd84366131b835ec86cf4a3583a"
    end
    on_intel do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-darwin-amd64.tar.gz"
      sha256 "c934fa85cedc0a8545afb0ffe4f44287a8bb68808bacee3b29b3d3185be4f65a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-linux-arm64.tar.gz"
      sha256 "425126753b04338e07f1eff0778df363bd67225c461574970886c67a54321e6e"
    end
    on_intel do
      url "https://github.com/andreeyka/agygate/releases/download/v#{version}/agygate-v#{version}-linux-amd64.tar.gz"
      sha256 "8124e42679d3e42c3748fcd5c9e28310604366f030f240bf20a8e3fe5c526c9a"
    end
  end

  def install
    bin.install "agygate"
  end

  test do
    assert_match "AgyGate", shell_output("#{bin}/agygate --help")
  end
end
