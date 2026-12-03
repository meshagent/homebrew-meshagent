class EnterpriseCodexAT0597 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.59.7-meshagent.0.160.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.7/enterprise-codex-0.59.7-meshagent.0.160.0-macos-arm64.tar.gz"
      sha256 "82a3320cb64f5462052cc389a7c61871c6fd6ada5104f32160972def92d957a5"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.7/enterprise-codex-0.59.7-meshagent.0.160.0-macos-x86_64.tar.gz"
      sha256 "c67e6e5f503e2fdea3e8975aba1ae89f39645052ff90cf50e8b695eb7240b5cf"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.7/enterprise-codex-0.59.7-meshagent.0.160.0-linux-arm64.tar.gz"
      sha256 "471652b9ceca168b62a759217c92e20797ea53fb310d56cf1b284e518a3e2f8a"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.59.7/enterprise-codex-0.59.7-meshagent.0.160.0-linux-x86_64.tar.gz"
      sha256 "366b369ae23cb2d9a04f495261f9df998e7fb00eb0547163ddcd02e541c3b15d"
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
