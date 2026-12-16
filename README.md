# Tavily workflows

Agent skills that each produce one finished deliverable from the web, using Tavily.
They build on the core and task skills in [`tavily-ai/skills`](https://github.com/tavily-ai/skills)
and add the job-specific parts: what to ask, which sources to search, the output
template, and the checks the output must pass.

| Skill | Produces |
|---|---|
| `tavily-literature-review` | A literature review from papers and preprints |
| `tavily-market-research` | A market report with sourced, dated size estimates and players |
| `tavily-competitor-analysis` | A competitor comparison plus a pricing and changelog monitor |
| `tavily-due-diligence` | A diligence memo on one company, with red flags |
| `tavily-lead-gen` | A prospect list qualified against an ideal customer profile |
| `tavily-meeting-prep` | A one-page brief on a company and the people in a meeting |

## Install

### Claude Code and Cowork

The workflows ship as the `tavily-workflows` plugin in the Tavily marketplace. It
depends on the core `tavily` plugin.

```bash
claude plugin marketplace add tavily-ai/skills
claude plugin install tavily-workflows@tavily-plugins
```

In Cowork, add the `tavily-ai/skills` marketplace under Customize, then install
`tavily` and `tavily-workflows` from it.

### Other platforms

| Platform | Installation |
|---|---|
| Codex | Run `codex plugin marketplace add tavily-ai/official-workflows` and install `tavily-workflows` from `/plugins`. |
| Antigravity | Run `agy plugin install tavily-ai/official-workflows`. |
| Gemini CLI | Run `gemini extensions install https://github.com/tavily-ai/official-workflows`. |
| Grok Build TUI | Clone this repository and run `grok --plugin-dir /absolute/path/to/official-workflows`. |
| Cursor | Load the local checkout using its `.cursor-plugin/plugin.json` manifest. |
| Grok Bot | Marketplace availability is pending. |
| OpenCode | Once published, add `@tavily/opencode-workflows-plugin` and `@tavily/opencode-plugin` to `plugins` in v2 or `plugin` in v1.18.29+. |

### Other agents

```bash
npx skills add tavily-ai/official-workflows
```

Install one workflow:

```bash
npx skills add tavily-ai/official-workflows --skill tavily-literature-review
```

## Setup and data use

The workflows use the core [Tavily skills](https://github.com/tavily-ai/skills).
If a skill or the CLI is missing, ask before installing it. The commands are
`npx skills add tavily-ai/skills --skill <name>` and `npm install -g @tavily/cli`.
These installs contact GitHub and npm.

The CLI sends queries, names, URLs, request options and client/session identifiers
to `https://api.tavily.com` or, for OAuth, `https://mcp.tavily.com/mcp`.
An existing Tavily MCP connection can also use that MCP endpoint. These
workflows do not bundle an MCP server. Search and extract support limited
keyless use. For higher limits, map, crawl or research, run `tvly login` or set
`TAVILY_API_KEY`. The OpenCode adapter forwards that variable to shell commands.

Reports, notes, CSV files and monitor snapshots are saved in the working
directory under `reviews/`, `reports/`, `intel/`, `monitors/`, `diligence/`,
`leads/` and `briefs/`. Reruns can update reports and monitor snapshots.
