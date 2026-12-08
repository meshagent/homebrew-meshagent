class EnterpriseCodexAT0606 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.60.6-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.6/enterprise-codex-0.60.6-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "1758c36ce764b957999a6ebce7ad4b8750faf49d72c1a5d35210fd5b474d3a4b"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.6/enterprise-codex-0.60.6-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "a5f890a21d6b8868974c3eaf727ef6164916a76df3413f5d83e6587afbe8301d"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.6/enterprise-codex-0.60.6-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "9f5baa4731bb46c97fc0ea1d22722ea0f1625362056c73cc55702f694d780ea8"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.6/enterprise-codex-0.60.6-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "606acb969bdaf73c70afb19be7809867d03f3248951f5083246e2fccab2de1b1"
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
