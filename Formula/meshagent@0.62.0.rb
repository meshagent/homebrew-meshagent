class MeshagentAT0620 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.62.0"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.62.0/meshagent-0.62.0-macos.tar.gz"
    sha256 "366903fbe3794052ec88c8a51a420b93ae7182ece42d4a1e5b24aae7a31cf0b2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.62.0/meshagent-0.62.0-linux-arm64.tar.gz"
      sha256 "0819ce738e96807ed1cbb81bdf3d51b12cc2dcc1a2d497949ddd4112c18aa07d"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.62.0/meshagent-0.62.0-linux-x86_64.tar.gz"
      sha256 "b28e18aff69f7a67b0ef682a6e2cf3e93bdde322eb11dd84e7230bde82d26a2d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
