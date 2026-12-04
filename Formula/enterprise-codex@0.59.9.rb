class EnterpriseCodexAT0599 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.9-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.9/enterprise-codex-0.59.9-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "a6f3cf71dbb16d317acfe59c2c1c6e07d8fddb9077b07be6d9af87a720b3652f"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.9/enterprise-codex-0.59.9-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "0b7aaae8ce8546cd1aa7cd49eecb69a2e95c9dfe4eee1de5f4e78b7ca6e90946"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.9/enterprise-codex-0.59.9-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "3c142d52796b120aeaa3608de53cc3f9524023096783559285f6a9793f4e0b13"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.9/enterprise-codex-0.59.9-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "0c6fc4cbbdec69b47d94e5e4387212a466907c8e98d86b2bcbdbe2eb95c3be9f"
    end
  end

  def install
    libexec.install "codex", "codex-code-mode-host"
    libexec.install "codex-resources" if OS.linux?
    bin.install_symlink libexec/"codex"
    pkgshare.install "LICENSE", "NOTICE"
  end

  test do
    assert_match "codex-cli 0.160.0-meshagent.1", shell_output("#{bin}/codex --version")
    system libexec/"codex-code-mode-host", "--help"
  end
end
