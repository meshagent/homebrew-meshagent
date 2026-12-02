class EnterpriseCodexAT0595 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.5-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.5/enterprise-codex-0.59.5-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "4a6a4f59c39609d1b2e1f20b915da852ded0a25621c597a97ce8e684de1f551c"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.5/enterprise-codex-0.59.5-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "b2c6fedd01957f1c04da7f7476f7b301a34ae2fdf2f47d894a95e14414efe137"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.5/enterprise-codex-0.59.5-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "7af7fb46afaf1776b74dc2c7d51c5936c6e11e98e09b72f90651079e20b7b7a0"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.5/enterprise-codex-0.59.5-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "7f37612bebc2437100fec6260d35a199af62a41f97d1d8c89a445066f53f40c3"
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
