class Blg < Formula
  desc "Command-line interface for Backlog API"
  homepage "https://github.com/safx/backlog-mcp-server-rust"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-aarch64-macos.tar.gz"
      sha256 "dccf12e59eb9dc70e34ae10a8e131f801c17ede845675bb6e312c788fb242ede"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-x86_64-macos.tar.gz"
      sha256 "2230dfe7898aeebacea5058ef5f179adecafd6bfceff7af7acf0e1013385aef2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-aarch64-linux.tar.gz"
      sha256 "2ea82a4ced402e1a58e546dda639453ddc78edea6aed4498a27b07d1b8bd6d23"
    else
      url "https://github.com/safx/backlog-mcp-server-rust/releases/download/v0.2.0/blg-v0.2.0-x86_64-linux.tar.gz"
      sha256 "9e9a9e0d807b1712e11b9068d93ec71e7ecd8e96c8bbb76bd3b0cae9f3f13067"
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
