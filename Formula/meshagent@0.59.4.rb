class MeshagentAT0594 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.4"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.4/meshagent-0.59.4-macos.tar.gz"
    sha256 "fa6f80921306b24dd9e052384e20f113d86a1852605377c993a3b811aa6f60b6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.4/meshagent-0.59.4-linux-arm64.tar.gz"
      sha256 "bf29b3cc075c3a32d0d071276f933cb2ffbde80a499e9c43b37f624eff22a31c"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.4/meshagent-0.59.4-linux-x86_64.tar.gz"
      sha256 "0ac8f84ec72ca208da33e24bf440829cb28111acd81bdb19555a6b47cdab60f7"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
