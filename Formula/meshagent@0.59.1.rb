class MeshagentAT0591 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.1"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.1/meshagent-0.59.1-macos.tar.gz"
    sha256 "e9c9354d3727e92e075c5877e05bebfbad4584cfec6f53e257920d435c1e4919"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.1/meshagent-0.59.1-linux-arm64.tar.gz"
      sha256 "0cc51024da6da065f77d2aa7d2160156080ea9fc176c45853cb37915e996af13"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.1/meshagent-0.59.1-linux-x86_64.tar.gz"
      sha256 "681876ac86f2aeb7b85508554d28633380670745158e8bcef9a1b9f6c91d8ee5"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
