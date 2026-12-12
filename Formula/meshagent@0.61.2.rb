class MeshagentAT0612 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.61.2"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.61.2/meshagent-0.61.2-macos.tar.gz"
    sha256 "201ad1f8a622f25963df48f2cfc8658067b8021e27d7e43846ae49aa09fc30f3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.2/meshagent-0.61.2-linux-arm64.tar.gz"
      sha256 "0f5a835eccc7d915a6d8abd4c0b3c7cbf9e907339ae1412050d7f9a73ced1d78"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.2/meshagent-0.61.2-linux-x86_64.tar.gz"
      sha256 "26dc99ed07ecd5bb22da8937534c0ea52f008cd4ba5075aad2c545917b3d7e03"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
