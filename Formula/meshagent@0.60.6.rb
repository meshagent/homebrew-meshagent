class MeshagentAT0606 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.60.6"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.60.6/meshagent-0.60.6-macos.tar.gz"
    sha256 "f05581f5bbee912f33357f6f3a4d64c0552ee0689a280f8c0312c9762e55d26f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.6/meshagent-0.60.6-linux-arm64.tar.gz"
      sha256 "92d38e87cf7a9fd5831c84b5d2a0e1d6b890b9fef61d465ef79bf80da2553d35"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.6/meshagent-0.60.6-linux-x86_64.tar.gz"
      sha256 "43d2c7fdcb3b9800e9b6e1b68a1c6c116193b6d1cd8a34ac1ff5edba06b986b2"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
