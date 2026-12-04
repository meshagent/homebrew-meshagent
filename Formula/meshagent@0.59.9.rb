class MeshagentAT0599 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.9"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.9/meshagent-0.59.9-macos.tar.gz"
    sha256 "fa3a451ad8ae1e467589a811579d24d9131fde85800ec5e8062eb4cce5c455c7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.9/meshagent-0.59.9-linux-arm64.tar.gz"
      sha256 "a225afcd97e165a0db9f8c440fbfff67ae3bfb313ea817315eb5b5599c9c4bea"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.9/meshagent-0.59.9-linux-x86_64.tar.gz"
      sha256 "38ddb65b0f51513ffcac0ea84e37811d89df2b03542d1836e24ee90b4d1d2e35"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
