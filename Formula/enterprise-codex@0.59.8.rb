class EnterpriseCodexAT0598 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.8-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.8/enterprise-codex-0.59.8-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "05903ab4830a6cb741af281c634ef3719bd2a79a4eb44eb0f9e74d6a87ef794d"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.8/enterprise-codex-0.59.8-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "0ccbcc2cb25a2353b8e6b0a67210f0486665978bcb49eceec6f1358b5d25d598"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.8/enterprise-codex-0.59.8-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "420518d33357ab527e692e28c516c1dbf6a97ebaca11df5871098350dc1a3a76"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.8/enterprise-codex-0.59.8-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "b3ee6bfb5c89b7f2a57d2b748c19ac80150a6557eb6b97259354c5ab45bfcbb8"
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
