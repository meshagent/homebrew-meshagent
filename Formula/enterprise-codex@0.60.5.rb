class EnterpriseCodexAT0605 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.60.5-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.5/enterprise-codex-0.60.5-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "8578ecb9a0033378d8793aba13f178fff3f868750525c1943e3de3719af785cb"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.5/enterprise-codex-0.60.5-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "ad43cce904fe33fc05bd4db2c0f31219819884471d12a831fee25ffb9f1d0359"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.5/enterprise-codex-0.60.5-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "2e226e525fd13657aa67a41f8be04380c7d75eb3324f6e7b9950e945423fce79"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.5/enterprise-codex-0.60.5-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "e3fcf075c6ced1196c7dee4f8973fa03758d49cb160bc07242623b6afed42b62"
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
