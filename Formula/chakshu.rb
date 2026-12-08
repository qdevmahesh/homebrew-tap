class Chakshu < Formula
  desc "Local-first AI agent observability, tool-call tracing, and security monitoring"
  homepage "https://qdevmahesh.github.io/chakshu/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-darwin-arm64"
      sha256 "f05b4d4906ff5dff2f048b275230a4b11f8cfdcf66fc3ecf8319ddd795b7e51d"
    end

    on_intel do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-darwin-amd64"
      sha256 "6f7ee3cb4df019a62fe14f989a3b2955624b23dd40fe6376fc969d7581f8879f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-linux-arm64"
      sha256 "600f1b53a7f1797ecce0c1f5bf1b9ce8ee352d1d09d7569e9de0cac0bce550eb"
    end

    on_intel do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-linux-amd64"
      sha256 "5d9f6c082c4b92d221125a9677228a26c7a86f43841a2985f10b9bbc28cce851"
    end
  end

  formula_version = version

  resource "license" do
    url "https://raw.githubusercontent.com/qdevmahesh/chakshu/v#{formula_version}/LICENSE"
    sha256 "4ef851b15a7935c20d5799aa1a50fc460f27944bafe593178ad5bccaad59c491"
  end

  resource "notices" do
    url "https://raw.githubusercontent.com/qdevmahesh/chakshu/v#{formula_version}/THIRD_PARTY_NOTICES.md"
    sha256 "ef8ccedf6e838ae2c88e96e118f1cc004b23609e274de727ed6a51326ab6bfba"
  end

  def install
    binary = Dir["chakshu-*"].first
    bin.install binary => "chakshu"
    resource("license").stage { prefix.install "LICENSE" }
    resource("notices").stage { prefix.install "THIRD_PARTY_NOTICES.md" }
  end

  service do
    run [opt_bin/"chakshu", "start"]
    keep_alive true
    working_dir HOMEBREW_PREFIX
    log_path var/"log/chakshu.log"
    error_log_path var/"log/chakshu.log"
  end

  def caveats
    <<~EOS
      Start Chakshu in the background (watcher + dashboard at http://127.0.0.1:7777):
        brew services start chakshu

      Stop or check status & logs:
        brew services stop chakshu
        brew services info chakshu
        tail -f #{var}/log/chakshu.log
    EOS
  end

  test do
    assert_match "chakshu", shell_output("#{bin}/chakshu --help")
  end
end
