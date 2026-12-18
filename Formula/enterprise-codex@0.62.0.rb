class EnterpriseCodexAT0620 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.62.0-meshagent.0.175.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-macos-arm64.tar.gz"
      sha256 "11741e5a74dd19a20e10ae525f0c5129421eaf5fa94bb9632eaca3a9567c60f5"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-macos-x86_64.tar.gz"
      sha256 "510158f1d67f80fec0a769a51dd746ab7ac76f52eb147f0ef9f2799152dcc2c0"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-linux-arm64.tar.gz"
      sha256 "38a6da7f056ed21c242b602e559426544c32aa64b3e2895ed8c1245d3b994b26"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-linux-x86_64.tar.gz"
      sha256 "fd89bff85d8ce6d8fd78663db81d1fa3dbeb270cc2814c6e086e230267f74afe"
    end
  end

  def install
    libexec.install "codex", "codex-code-mode-host"
    libexec.install "codex-resources" if OS.linux?
    bin.install_symlink libexec/"codex"
    pkgshare.install "LICENSE", "NOTICE"
  end

  test do
    assert_match "codex-cli 0.175.0-meshagent.1", shell_output("#{bin}/codex --version")
    system libexec/"codex-code-mode-host", "--help"
  end
end
