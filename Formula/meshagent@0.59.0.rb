class MeshagentAT0590 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.0"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.0/meshagent-0.59.0-macos.tar.gz"
    sha256 "0e07695bc0a067e2bccbd78d182c918e3ab6a4c6c25aafbebd2c176a5bfe3bea"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.0/meshagent-0.59.0-linux-arm64.tar.gz"
      sha256 "6ba49c513c28968da2d48fffaca01a8bb6d5474c01609a26131f6dd7c12d37cc"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.0/meshagent-0.59.0-linux-x86_64.tar.gz"
      sha256 "6e49fb579649694324d2e60d7624e12a27e0a52466fef6d801830482a0670626"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
