class SynterMcp < Formula
  desc "Open-source MCP server for 30+ ad platforms"
  homepage "https://synterai.com/mcp"
  url "https://registry.npmjs.org/@synterai/mcp-server/-/mcp-server-1.4.33.tgz"
  sha256 "bf4e3935d8b209692d48776fdb385e7560729c3cf65d541c1bbd5ce69fea733a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synter-mcp --version")

    init_request = {
      jsonrpc: "2.0",
      id:      1,
      method:  "initialize",
      params:  {
        protocolVersion: "2024-11-05",
        capabilities:    {},
        clientInfo:      { name: "homebrew-test", version: "1.0.0" },
      },
    }.to_json
    output = pipe_output("#{bin}/synter-mcp --stdio", "#{init_request}\n", 0)
    assert_match "synter-mcp", output
  end
end
