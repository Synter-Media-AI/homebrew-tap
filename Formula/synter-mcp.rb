class SynterMcp < Formula
  desc "Open-source MCP server for 30+ ad platforms"
  homepage "https://synterai.com/mcp"
  url "https://registry.npmjs.org/@synterai/mcp-server/-/mcp-server-1.4.27.tgz"
  sha256 "5dcf778c1c2789b5cf715a1e45a5cafe6e9db1b22bcb336c918fdc48793a76c8"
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
