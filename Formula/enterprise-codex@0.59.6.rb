class EnterpriseCodexAT0596 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.6-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.6/enterprise-codex-0.59.6-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "624b50077656bf7b62e95744f5b15269ab7ecc44b582b0bb230ce86b7bfd1a3d"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.6/enterprise-codex-0.59.6-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "d95cccf748de591768edc181ee98591a4f358e979693ae8e3618e4b200017577"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.6/enterprise-codex-0.59.6-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "f23c182ab3732345265ab0ef131fc4f9924af76e06eefb4edfab04c911d7fd5c"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.6/enterprise-codex-0.59.6-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "5fc6d2da15da883a6da8e02ddd05879ac5c7043dce27b3fd0d41d3582c503e5e"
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
