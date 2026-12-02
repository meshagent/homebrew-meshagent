class MeshagentAT0595 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.5"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.5/meshagent-0.59.5-macos.tar.gz"
    sha256 "1cc9e59aaa3e9b8f1f2fcc7c738b53dad8f0180002e028e69805912a35b6c056"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.5/meshagent-0.59.5-linux-arm64.tar.gz"
      sha256 "031cc3e97f263d29d1497216cbffed8be33deb236eec355636e51a7ec899c49b"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.5/meshagent-0.59.5-linux-x86_64.tar.gz"
      sha256 "d6d47ee7d266603f7375cdb60a0793720ca204ff51870204913a07bcb3143424"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
