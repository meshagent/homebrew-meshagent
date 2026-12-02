class EnterpriseCodexAT0594 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.4-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.4/enterprise-codex-0.59.4-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "b43671d1e380cb347185f2cab8ade7c5c35eea19d4dbe6dfabb341c5a3dd388c"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.4/enterprise-codex-0.59.4-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "dc997d448e8c74c0f4b666f4fee2ed08947218cc41a993a97266aaa9fea4ae82"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.4/enterprise-codex-0.59.4-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "ee8882f2e6c9d6957ad9592fe69df69fec2365b3e1baa99051300768654f4c63"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.4/enterprise-codex-0.59.4-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "f89d01b07e800bb27e95369d750dde0faf8f1cba4de435e33c0a53cc6b0841bd"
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
