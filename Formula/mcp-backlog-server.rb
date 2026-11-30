class McpBacklogServer < Formula
  desc "Model Context Protocol server for Backlog API"
  homepage "https://github.com/safx/backlog-mcp-server-rust"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-aarch64-macos.tar.gz"
      sha256 "c2c9dfa95cd969dfc61bd8449b1205a889c7944e4b542df403f950be6cc992ca"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-x86_64-macos.tar.gz"
      sha256 "d965899149fe790768b3e00d6844e0ce6f0e3f52a56493e3efe8792eb15f0cfe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-aarch64-linux.tar.gz"
      sha256 "a9def51b17714a8290acbbad774b86229e390eb8621798e7a9e7c35a1d31fb7b"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-x86_64-linux.tar.gz"
      sha256 "3bc772750e62c880af7467a75b0719a3ad2cc52b09286ad4bdc5063a954806ac"
    end
  end

  def install
    bin.install "mcp-backlog-server"
  end

  def caveats
    <<~EOS
      To use mcp-backlog-server, you need to set the following environment variables:
        export BACKLOG_BASE_URL="https://your-space.backlog.com"
        export BACKLOG_API_KEY="your-api-key"

      For MCP client configuration, see:
        https://github.com/safx/backlog-mcp-server-rust#mcp-server
    EOS
  end

  test do
    assert_path_exists bin/"mcp-backlog-server"
    assert_predicate bin/"mcp-backlog-server", :executable?
  end
end
