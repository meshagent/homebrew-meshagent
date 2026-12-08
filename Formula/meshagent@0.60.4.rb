class MeshagentAT0604 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.60.4"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.60.4/meshagent-0.60.4-macos.tar.gz"
    sha256 "a1a8f4f06ed64327bdca74a60c7b3848266373c2098a940af2e9800151efe91b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.4/meshagent-0.60.4-linux-arm64.tar.gz"
      sha256 "ea23522817ae66b9fee5f1112a8337fc99ba576c417df2d80225780a6e5ac6ac"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.4/meshagent-0.60.4-linux-x86_64.tar.gz"
      sha256 "5cc41cbb6b038e4e95b081e4332a82f6c67c9319878d006e3e83ff526495dd3c"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
