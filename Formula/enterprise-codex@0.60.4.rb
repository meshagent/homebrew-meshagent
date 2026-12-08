class EnterpriseCodexAT0604 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.60.4-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.4/enterprise-codex-0.60.4-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "ceadce277a82068d5fb2bdead84cd75cf25ddaf7d9c0bb375aadc9d4a01d52b4"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.4/enterprise-codex-0.60.4-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "d72985bc5c032c9e57764ca72b80a4b175ecd10a790efd8710e6ed7c8b8856c2"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.4/enterprise-codex-0.60.4-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "9de0918003582cd4e5229f90f0a0738efbc30fd0c963942d88e31f54bfab7b4c"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.60.4/enterprise-codex-0.60.4-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "671dc82730d226555214dcb061ba45787029480aedd3c386d13cf2cabda35746"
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
