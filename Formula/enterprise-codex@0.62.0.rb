class EnterpriseCodexAT0620 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.62.0-meshagent.0.175.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-macos-arm64.tar.gz"
      sha256 "13bea2bf0b545e2c3f9d203c4864a7bb4b811ddd70df6367d2a124720da0fc9c"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-macos-x86_64.tar.gz"
      sha256 "bf912386cedc39dc94bd79e02a6d7c3a70114ab7f759fae1fec6464f8b9d8f47"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-linux-arm64.tar.gz"
      sha256 "d27f5cf976c4ca5269afe0717615b4d9aa94807b13c89dcce9fbd35fe12fd444"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.62.0/enterprise-codex-0.62.0-meshagent.0.175.0-linux-x86_64.tar.gz"
      sha256 "ce77e03cb03e39abd2e23b74c92537d8b349136e7607dd83eb2c6c82ff3ceefe"
    end
  end

  def install
    libexec.install "codex", "codex-code-mode-host"
    libexec.install "codex-resources" if OS.linux?
    bin.install_symlink libexec/"codex"
    pkgshare.install "LICENSE", "NOTICE"
  end

  test do
    assert_match "codex-cli 0.175.0-meshagent.1", shell_output("#{bin}/codex --version")
    system libexec/"codex-code-mode-host", "--help"
  end
end
