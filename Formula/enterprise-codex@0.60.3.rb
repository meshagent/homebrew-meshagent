class EnterpriseCodexAT0603 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.60.3-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.3/enterprise-codex-0.60.3-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "88717d9eaa344abf42d7d2a62856abcfbe574b22051f9bd69eef19c9185e150c"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.3/enterprise-codex-0.60.3-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "40c1a8981a972a01a2db408146c451238e07bbedbd66c6f41c6c333d1d115f17"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.3/enterprise-codex-0.60.3-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "a12434b7e2e3ce0927e3a96e42a24ce02890ac955c28fae652ebbdedb27101b3"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.3/enterprise-codex-0.60.3-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "58afa358a1d015c8cc3b3c4ba0ed6743384171700b87f1fedc3f5e8d7332ab0b"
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
