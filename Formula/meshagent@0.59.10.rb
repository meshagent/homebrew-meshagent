class MeshagentAT05910 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.10"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.10/meshagent-0.59.10-macos.tar.gz"
    sha256 "8244c5c94434b7fd8354c3ecdf287b2f3c6c995c8f4816a066d62f147a012502"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.10/meshagent-0.59.10-linux-arm64.tar.gz"
      sha256 "db2c1be06df6c68cbaf8f4bf34d0778f9782b77f0c90afe99e4541d51e6fc7e9"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.10/meshagent-0.59.10-linux-x86_64.tar.gz"
      sha256 "39cf228de346e5bbbf76d36becc90ceb49701170e1d486b087583c74ec86016c"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
