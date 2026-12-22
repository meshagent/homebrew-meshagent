class MeshagentAT0620 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.62.0"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.62.0/meshagent-0.62.0-macos.tar.gz"
    sha256 "1a5586e8f64f706ea0482bd85e043f112035b74b72c820c2fee4ac31bbca2958"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.62.0/meshagent-0.62.0-linux-arm64.tar.gz"
      sha256 "77ba10fb24adc1650f64f8a61c3e96c2f09d5e4001263f334844ee4a2296c29a"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.62.0/meshagent-0.62.0-linux-x86_64.tar.gz"
      sha256 "74d7e997911ef2e15ca5bb8eae852f04d98900c45f99f2848d800590fa6b793b"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
