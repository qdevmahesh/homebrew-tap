class Chakshu < Formula
  desc "Local-first AI agent observability, tool-call tracing, and security monitoring"
  homepage "https://qdevmahesh.github.io/chakshu/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-darwin-arm64"
      sha256 "REPLACE_WITH_DARWIN_ARM64_SHA256"
    end

    on_intel do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-darwin-amd64"
      sha256 "REPLACE_WITH_DARWIN_AMD64_SHA256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-linux-arm64"
      sha256 "REPLACE_WITH_LINUX_ARM64_SHA256"
    end

    on_intel do
      url "https://github.com/qdevmahesh/chakshu/releases/download/v#{version}/chakshu-linux-amd64"
      sha256 "REPLACE_WITH_LINUX_AMD64_SHA256"
    end
  end

  def install
    binary = Dir["chakshu-*"].first
    bin.install binary => "chakshu"
  end

  test do
    assert_match "chakshu", shell_output("#{bin}/chakshu --help")
  end
end
