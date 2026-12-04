class MeshagentAT0598 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.59.8"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.59.8/meshagent-0.59.8-macos.tar.gz"
    sha256 "bfc28e16b56c586fed11f149fb3a668c661fa07235dd4ca7332cd1613e0f121a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.8/meshagent-0.59.8-linux-arm64.tar.gz"
      sha256 "bd2148369588e9cf6c0707d13e79046ddb741ba4c71dbf18ed94764393b99638"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.59.8/meshagent-0.59.8-linux-x86_64.tar.gz"
      sha256 "42b359d5a9a23707dced289014e89b8afa1ac30958a3a7f12284956ecb534aa1"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
