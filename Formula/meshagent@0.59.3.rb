class MeshagentAT0593 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.3"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.3/meshagent-0.59.3-macos.tar.gz"
    sha256 "bf935fe9879469975ae183da0504ea07c4947e7bd3c107ffd71ff507d997dfee"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.3/meshagent-0.59.3-linux-arm64.tar.gz"
      sha256 "0fa71cbae559e32d473ffcb598ed6e7932f2e0b28b120e499500234f9499b97a"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.3/meshagent-0.59.3-linux-x86_64.tar.gz"
      sha256 "a7d2c3c4cbda2c4a5f6aad4231b18fcaf5cc3915ff2be98205461e6bb98efeb8"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
