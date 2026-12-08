class EnterpriseCodexAT0601 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.60.1-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.1/enterprise-codex-0.60.1-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "52f01a6d057712cc972d95dc2ef0ce643f370823a1cef492e01aacf111af3890"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.1/enterprise-codex-0.60.1-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "25ff0d4ffa73679a5bcd9a73e0e92bb56ffd5ac7ca44bf911a379650016bf00f"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.1/enterprise-codex-0.60.1-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "3e58ff2fc09ae96ebc5a3fc9511b128bd56345392f43fcb16163c4e31d30648e"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.1/enterprise-codex-0.60.1-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "26ebed6409b4d5baa0c4ca680b87314b3fa1a306e56524979dbf5947ccbb3cdc"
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
