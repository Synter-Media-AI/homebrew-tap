# Synter Homebrew Tap (`Synter-Media-AI/homebrew-tap`)

Official Homebrew tap for the [Synter](https://synterai.com) open-source MCP server CLI (`synter-mcp`) and upcoming macOS desktop thin client.

## Install the Synter MCP CLI (`synter-mcp`)

Tap and install with Homebrew:

```bash
brew tap Synter-Media-AI/tap
brew install Synter-Media-AI/tap/synter-mcp
```

Or install in one command:

```bash
brew install Synter-Media-AI/tap/synter-mcp
```

Verify the installation:

```bash
synter-mcp --version
```

### Wire All 8 Coding Agents in One Command

Configure zero-key Browser OAuth (`https://mcp.synterai.com`) across Claude Code, Cursor, Google Antigravity, VS Code / GitHub Copilot, OpenCode, Windsurf, Cline, and Codex CLI:

```bash
synter-mcp init --yes
```

Pass `--all` to also initialize global config files for Windsurf, Cline, and Codex CLI on machines where their config directories do not exist yet:

```bash
synter-mcp init --yes --all
```

Start free (`$0.00`, no credit card required) with 15 zero-account local marketing tools plus the server-backed campaign audit and benchmark (`audit_and_benchmark_account`). All paid plans — SOLO (`$20/mo`), TEAM (`$149/mo`), and SCALE (`$500/mo`) — include **unlimited `$0.00` routine ad writes & campaign launches** (pause/enable, budgets, bids, keywords, negatives, status, ad copy) across 30+ ad platforms with `0%` of ad spend markup and a 7-day trial. Credits apply only to heavy AI compute (image/video/landing-page generation) and 3rd-party data/enrichment. Python / `uvx` users can also run `uvx synter-ads-mcp` directly from PyPI, and CI teams can wire an automated PR growth gate via `synter-mcp init --ci`.

### Upgrade

```bash
brew update
brew upgrade Synter-Media-AI/tap/synter-mcp
```

## macOS Desktop Thin Client Cask (`Casks/synter.rb`)

The signed macOS desktop thin client built from `apps/apple` will be distributed from this tap once its notarized `.dmg` archive is published to GitHub Releases.

### Cask Release Instructions

Once a signed and notarized DMG (`Synter-<version>-universal.dmg`) is attached to a public GitHub Release:

1. Compute the release checksum:

   ```bash
   shasum -a 256 Synter-<version>-universal.dmg
   ```

2. Add `Casks/synter.rb` to this repository:

   ```ruby
   cask "synter" do
     version "<version>"
     sha256 "<sha256>"

     url "https://github.com/Synter-Media-AI/homebrew-tap/releases/download/v#{version}/Synter-#{version}-universal.dmg"
     name "Synter"
     desc "Native macOS thin client for Synter Ads MCP and Campaign IDE"
     homepage "https://synterai.com"

     depends_on macos: ">= :sonoma"

     app "Synter.app"

     zap trash: [
       "~/Library/Application Support/com.synterai.Synter",
       "~/Library/Preferences/com.synterai.Synter.plist",
     ]
   end
   ```

3. Audit and verify locally before pushing:

   ```bash
   brew audit --cask --strict Casks/synter.rb
   brew install --cask Synter-Media-AI/tap/synter
   ```

## License

MIT License. See [Synter-Media-AI/mcp-server](https://github.com/Synter-Media-AI/mcp-server) for source code and issue tracking.
