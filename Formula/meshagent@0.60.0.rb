class MeshagentAT0600 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.60.0"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.60.0/meshagent-0.60.0-macos.tar.gz"
    sha256 "e5721df493b2b908abc5910692d56a8eb1b2b43c0e5f57bce23bbe2d6cea7b6a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.0/meshagent-0.60.0-linux-arm64.tar.gz"
      sha256 "3e17a08912ebb4063048987e33f44fbeef30a34e3e8aa7fcc7c26f109db61951"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.0/meshagent-0.60.0-linux-x86_64.tar.gz"
      sha256 "3d65d55aee7e8c560e45b8f06b1cdccc520a24f51585b6329a95a89a1b2eb6cc"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
