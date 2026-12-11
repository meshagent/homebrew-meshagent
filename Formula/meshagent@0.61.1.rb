class MeshagentAT0611 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.61.1"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.61.1/meshagent-0.61.1-macos.tar.gz"
    sha256 "3ad69c577ba10f7b06971c6d58ee20b3d53cdc5df2aa7158bb7597e1ac85f427"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.1/meshagent-0.61.1-linux-arm64.tar.gz"
      sha256 "25f4b22508987cf0db07724e74b766658d01e5da8832631754decf3afd47c1f8"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.1/meshagent-0.61.1-linux-x86_64.tar.gz"
      sha256 "6f8cea9caf3386e4e9480d51ddb27e2786b19928624eddc3dbd5bdf4e88e91cd"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
