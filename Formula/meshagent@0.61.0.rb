class MeshagentAT0610 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.61.0"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.61.0/meshagent-0.61.0-macos.tar.gz"
    sha256 "a06c6bb93d50ae6ff0906982c60422db667b69d5ced004124029ded5affa383a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.0/meshagent-0.61.0-linux-arm64.tar.gz"
      sha256 "cbf3d5bdc9dd57ea660e7018816b4e547ae4357dd6e86d6935bd33d2ede95e02"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.0/meshagent-0.61.0-linux-x86_64.tar.gz"
      sha256 "cb2c331106166f2c2842059a328d2515ba4a4ab773bea2e00ebbcadbc7c3bdf2"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
