class MeshagentAT0615 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.61.5"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.61.5/meshagent-0.61.5-macos.tar.gz"
    sha256 "b4239dea6eaaa5b52974c7cc904b5000141949d5544416661b4fbe240d78c889"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.5/meshagent-0.61.5-linux-arm64.tar.gz"
      sha256 "3eab24abd1aaf43c378d0b44e5dcc609da9585af5dac2b0564b5389121f0c776"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.61.5/meshagent-0.61.5-linux-x86_64.tar.gz"
      sha256 "473b36d7025841924e46e78c3fdad1ddc8120824885203b3f9ce44133a747697"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
