class EnterpriseCodexAT0615 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.61.5-meshagent.0.175.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.5/enterprise-codex-0.61.5-meshagent.0.175.0-macos-arm64.tar.gz"
      sha256 "660e2107bcdbb8495583093399c8d4b9a020f41bc297ac003968a23d93238c72"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.5/enterprise-codex-0.61.5-meshagent.0.175.0-macos-x86_64.tar.gz"
      sha256 "abbcaf53fd9578da49fd6ff1e585d659912e736995463e0f986faeb956f20c7f"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.5/enterprise-codex-0.61.5-meshagent.0.175.0-linux-arm64.tar.gz"
      sha256 "61c9dee5108d9c2a8d7241f11f374888e50705bb4f81a5a07283dba4e11158f3"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.5/enterprise-codex-0.61.5-meshagent.0.175.0-linux-x86_64.tar.gz"
      sha256 "ed809e29913fa014adc8bb9ff66255788b718d99cc40a2bfb47fd342fab61ffc"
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
