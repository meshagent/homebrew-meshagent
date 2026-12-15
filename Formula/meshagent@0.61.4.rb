class MeshagentAT0614 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.61.4"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.61.4/meshagent-0.61.4-macos.tar.gz"
    sha256 "555026b487f6b94910715be7c9f17905115f4be761f95cfee4af14720a1552f9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.4/meshagent-0.61.4-linux-arm64.tar.gz"
      sha256 "ed10cad0ad733d83e0c6d318abf83896330f6318bf0a7ce0a96843b055ccd446"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.4/meshagent-0.61.4-linux-x86_64.tar.gz"
      sha256 "cfe7293ee3e0e00f9e7722914ac99dd3b3f8fecb6e36016907bf99cd95ddc8ca"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
