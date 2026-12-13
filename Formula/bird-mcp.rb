class BirdMcp < Formula
  desc "MCP server for the BIRD Internet Routing Daemon"
  homepage "https://github.com/rmoriz/bird-mcp"
  url "https://github.com/rmoriz/bird-mcp/releases/download/latest/bird-mcp-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "232f0f50c0a5f45bb30532b543a9239405a9111086e599281024a7363a0e3433"
  license "MIT"

  livecheck do
    skip "upstream publishes only a rolling `latest` release"
  end

  on_macos do
    on_arm do
      url "https://github.com/rmoriz/bird-mcp/releases/download/latest/bird-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "232f0f50c0a5f45bb30532b543a9239405a9111086e599281024a7363a0e3433"
    end

    on_intel do
      url "https://github.com/rmoriz/bird-mcp/releases/download/latest/bird-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "a8d84281fad85d188b622d352e2c2f965a307cbfc7103a218ec89a32cf40c79f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmoriz/bird-mcp/releases/download/latest/bird-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49bcad96689a157bb55c3eab6c36eea78a77491f1a5bc2f719404f899c4ae641"
    end

    on_intel do
      url "https://github.com/rmoriz/bird-mcp/releases/download/latest/bird-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d865f1dae44f8fa780f105bfac0da814eda7b343e4b3b5783eaa652d40cafbe7"
    end
  end

  def install
    bin.install "bird-mcp"
  end

  test do
    assert_match "bird-mcp #{version}", shell_output("#{bin}/bird-mcp --version")
  end
end
