class McpBacklogServer < Formula
  desc "Model Context Protocol server for Backlog API"
  homepage "https://github.com/safx/backlog-mcp-server-rust"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-aarch64-macos.tar.gz"
      sha256 "744b0e33cdebce50427749836b3c0e515156c033a4a76a187bca7310c520516d"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-x86_64-macos.tar.gz"
      sha256 "0c57782099da045deeb4271e7aef18fe5a7905a34fbeaf534c8e263aa8d95894"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-aarch64-linux.tar.gz"
      sha256 "9112109c4cc8e87b9c7d141fc999c135bec9300d2ef2b7d1aa143b3eca10c6fc"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/mcp-backlog-server-v0.2.0-x86_64-linux.tar.gz"
      sha256 "1c517294e3aa58c89e46f037a40ddb339e423c287f9504e396645affc9805267"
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
