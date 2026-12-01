class EnterpriseCodexAT0590 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.0-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.0/enterprise-codex-0.59.0-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "5cd2212f16d842dc21c639368835791122aba9bc8269d7008350c85daacb83ca"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.0/enterprise-codex-0.59.0-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "67a3d2c445805f8a80165c3898566a51d17a82cf224217ce3fc7407e8fe6de9d"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.0/enterprise-codex-0.59.0-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "5bbbe5362bde16531103d2e8611bae1e6231fcd5f198263bbae513881ff9511a"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.0/enterprise-codex-0.59.0-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "3d2963c98ed9dbd891505e5d465a04b65e37497d0e6ef44ea86bd630e0d2fc80"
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
