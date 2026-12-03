class MeshagentAT0597 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.7"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.7/meshagent-0.59.7-macos.tar.gz"
    sha256 "f57cfab5ab045a6a57e698d537ad19e4b4394d8d65cec66128d431406ac51e36"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.7/meshagent-0.59.7-linux-arm64.tar.gz"
      sha256 "06259d9bfa7e55e6fecec648f748d8f946e783e34826da32ec7f4d318ed176e9"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.7/meshagent-0.59.7-linux-x86_64.tar.gz"
      sha256 "1514fa40cc91db2f68be3f1f01787553f4836e573a6273b1dd300ea5f7c5b8fc"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
