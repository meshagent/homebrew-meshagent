class EnterpriseCodexAT0600 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.60.0-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.0/enterprise-codex-0.60.0-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "11194b11177fde49c44dd41ef6db279ecbcd51b0068502db0d4d3d7a02436bbc"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.0/enterprise-codex-0.60.0-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "b438a5406ea26f5215b51dcb41185c93851b5f1853e71dbb556e115606c5b762"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.0/enterprise-codex-0.60.0-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "c68c0d88336beef3143e64960bcd0efaaba734bab2a307f9f312fa55bce77855"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.0/enterprise-codex-0.60.0-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "4a69a8263ee030880561a34032e38e40cce818111dd2ad154fa4961ec654f4ed"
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
