class MeshagentAT0603 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.60.3"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.60.3/meshagent-0.60.3-macos.tar.gz"
    sha256 "37809c570b34a77aa0c71ac1eaee4b45be60ec6286c6d8b16d0608972ad22da6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.3/meshagent-0.60.3-linux-arm64.tar.gz"
      sha256 "c45da22ef384b99a5e2c8f12f2303e54415365bd82e975310777af3470dc222b"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.3/meshagent-0.60.3-linux-x86_64.tar.gz"
      sha256 "770b544e2856d7ddab3bb45087ad472d8df946bbbf77a78b9b71d8c4b866d802"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
