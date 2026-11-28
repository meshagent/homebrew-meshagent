class EnterpriseCodexAT0582 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.58.2-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.58.2/enterprise-codex-0.58.2-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "af0e84d04702b6a6d3373403a7a7e6cadb798c66fd46f081137ab22d9e351f59"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.58.2/enterprise-codex-0.58.2-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "deaa7a48f9e41827243f502e09e55b76a5831f7d57d72f5f67e1b4cdcbbaf4ad"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.58.2/enterprise-codex-0.58.2-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "4fcab5a0676077fcf5dfa60f9ffdd0771285b3e910b445525365770cd35fc0e6"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.58.2/enterprise-codex-0.58.2-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "e979193504d206efbaa5f9e5f328d876ea09b130440e5daa6eefc275e6ad384c"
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
