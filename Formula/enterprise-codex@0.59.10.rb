class EnterpriseCodexAT05910 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.10-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.10/enterprise-codex-0.59.10-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "7a2e3e8046cdf6aa0bfaae2516cf2f18d0197cd04a874dc69692368f143d3ddb"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.10/enterprise-codex-0.59.10-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "cba3db320a4364fe387bf35efcee64d966cdd7e1af70158dae0cd46614881133"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.10/enterprise-codex-0.59.10-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "05eec3b730e0f4b61b70d0e21b7960a6a585c9e4c1a0e86e2bf17d65bcb51598"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.10/enterprise-codex-0.59.10-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "f1fa75edb31589c8907c85dae58a3b4231678c3ccc1d327df83427247b651c31"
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
