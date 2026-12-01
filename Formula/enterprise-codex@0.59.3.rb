class EnterpriseCodexAT0593 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.3-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.3/enterprise-codex-0.59.3-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "43c1da2c5ebf839935e60017356159253e17acf76c33ad02aa1de6f7b180681d"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.3/enterprise-codex-0.59.3-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "777267386a430423e98c0c4bbed8a8fb47fede32e8109da1e1f2067375fc690b"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.3/enterprise-codex-0.59.3-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "d4cfc5fd88285afba910c64992209a435dff86a2ceca26207bd99989ea13de16"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.3/enterprise-codex-0.59.3-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "721d6f2bf4bcfe5569adc318fb9d463047be1b65995cc901a778f5d910b57ed9"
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
