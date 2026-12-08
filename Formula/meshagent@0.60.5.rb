class MeshagentAT0605 < Formula
  desc "meshagent CLI"
  homepage "https://www.meshagent.com"
  license "Apache-2.0"
  version "0.60.5"  # keep in sync with your artifact
  preserve_rpath

  on_macos do
    url "https://storage.googleapis.com/meshagent-cli-builds/0.60.5/meshagent-0.60.5-macos.tar.gz"
    sha256 "93b550c78c694ce574d86bd0d612f38df7cc2904295514c98a8dfc528689034b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.5/meshagent-0.60.5-linux-arm64.tar.gz"
      sha256 "b1c86363118241c05a5115842e3c2dd857f0b3cb6ee64de040a0ca00df103251"
    else
      url "https://storage.googleapis.com/meshagent-cli-builds/0.60.5/meshagent-0.60.5-linux-x86_64.tar.gz"
      sha256 "2b65c7a64c2c8486252d49c0cef7492e543aa88d369b2110ba26b455238e738f"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"meshagent"
  end

end
