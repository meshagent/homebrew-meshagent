class MeshagentAT0596 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.6"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.6/meshagent-0.59.6-macos.tar.gz"
    sha256 "384bd77c67e4655988d3d1fc7d65314b7671e5f48ae33807b4c7179e0f5415d4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.6/meshagent-0.59.6-linux-arm64.tar.gz"
      sha256 "e8a5fa1a927cde4ce202529eaa36289fc5dc3242799e79736ca5237e598be06d"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.6/meshagent-0.59.6-linux-x86_64.tar.gz"
      sha256 "0ce78330047bc353091fba5324b163c82fc610201891098bde464792bd5ff0ea"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
