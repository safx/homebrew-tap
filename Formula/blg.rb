class Blg < Formula
  desc "Command-line interface for Backlog API"
  homepage "https://github.com/safx/backlog-mcp-server-rust"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-aarch64-macos.tar.gz"
      sha256 "39c03a642e952e13eb364e006aeb55601e46c24cefc0e1fbf9cd6cf5cf503668"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-x86_64-macos.tar.gz"
      sha256 "0c0d16bb23a94f4412a8aff772293a38c54d14f4e2b590764b4092d1948629be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-aarch64-linux.tar.gz"
      sha256 "bee7f5d5c1d1950a974bcef96d55b6fe2f49c041225ca4ed2050da8944328d42"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-x86_64-linux.tar.gz"
      sha256 "445f3bb1e759d5f2b6b4cd0469e696f14320ce253d1ad079e805bca4a5970579"
    end
  end

  def install
    bin.install "blg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blg --version 2>&1")
    assert_match "USAGE", shell_output("#{bin}/blg --help 2>&1")
  end
end
