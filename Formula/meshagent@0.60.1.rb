class MeshagentAT0601 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.60.1"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.60.1/meshagent-0.60.1-macos.tar.gz"
    sha256 "bbb609c4be23d966b1772b36e7191ec38dcc83d03bec5f604d8148779165b343"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.1/meshagent-0.60.1-linux-arm64.tar.gz"
      sha256 "f9b6291a8839ad5fe3e79d2ce74cfb336a69f138bdccac7d66a6227793ba70c6"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.1/meshagent-0.60.1-linux-x86_64.tar.gz"
      sha256 "613e0e3f05304af43ef8b526c09966cff6cb4a37900cb3bcbadb884ec40a9066"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
