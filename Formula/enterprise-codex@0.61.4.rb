class EnterpriseCodexAT0614 < Formula
  desc "MeshAgent enterprise distribution of OpenAI Codex"
  homepage "https://www.meshagent.com"
  version "0.61.4-meshagent.0.175.0"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.4/enterprise-codex-0.61.4-meshagent.0.175.0-macos-arm64.tar.gz"
      sha256 "97e9e64f55f18bef9eeeec89be92ba9bb9453e9d76a68829d27e4e7ad1da75ae"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.4/enterprise-codex-0.61.4-meshagent.0.175.0-macos-x86_64.tar.gz"
      sha256 "00cd39b0daeb726c77cdce65d4c1479873cbd6f1f09dd7d3206b9307be615c5e"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.4/enterprise-codex-0.61.4-meshagent.0.175.0-linux-arm64.tar.gz"
      sha256 "2bc0b575877e678a2c4ffb4ba637debfbbc6410b988797095543efb400ff8c3f"
    end
    on_intel do
      url "https://storage.googleapis.com/meshagent-enterprise-codex-builds/0.61.4/enterprise-codex-0.61.4-meshagent.0.175.0-linux-x86_64.tar.gz"
      sha256 "8f118943ce11dd4e7a1680e8c5b923170020d450b76c601e7dccf2f7e4629979"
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
