# @tavily/opencode-workflows-plugin

OpenCode plugin for the [Tavily workflows](https://github.com/tavily-ai/official-workflows) — agent skills that each produce one finished deliverable from the web, using [Tavily](https://tavily.com).

Supports OpenCode **v1.18.29+ (1.x)** and **v2** using OpenCode's [documented dual-version entrypoint](https://opencode.ai/v2/docs/build/plugins/migrate-v1): v1 calls `server()`, and v2 calls `setup()`.

## Installation

Add the plugin to your `opencode.json`. The configuration key differs between versions.

### OpenCode v2

```json
{
  "$schema": "https://opencode.ai/config.json",
  "plugins": ["@tavily/opencode-workflows-plugin"]
}
```

### OpenCode v1.18.29+

```json
{
  "$schema": "https://opencode.ai/config.json",
  "plugin": ["@tavily/opencode-workflows-plugin"]
}
```

OpenCode installs the package automatically on next launch.

The workflows build on the core Tavily skills. Add [`@tavily/opencode-plugin`](https://www.npmjs.com/package/@tavily/opencode-plugin) to the same array to get them. Without it, install the required core skills before invoking a workflow.

### Install the Tavily CLI

Then install the Tavily CLI globally (requires Node.js 20.1 or later):

```bash
npm install -g @tavily/cli
```

`pnpm add -g`, `yarn global add`, and `bun add -g` work the same way.

## Authentication

On first use, the agent will prompt you to authenticate. You can also set up in advance:

```bash
# Browser login (recommended)
tvly login
# Or set an API key
export TAVILY_API_KEY=tvly-your-api-key
```

Get an API key at [tavily.com](https://tavily.com).

If `TAVILY_API_KEY` is set in your environment, the plugin automatically passes it to shell commands.

## What It Does

This plugin registers the [Tavily workflows](https://github.com/tavily-ai/official-workflows) with OpenCode:

| Skill | Produces |
|-------|----------|
| `tavily-literature-review` | A literature review from papers and preprints |
| `tavily-market-research` | A market report with sourced, dated size estimates and players |
| `tavily-competitor-analysis` | A competitor comparison plus a pricing and changelog monitor |
| `tavily-due-diligence` | A diligence memo on one company, with red flags |
| `tavily-lead-gen` | A prospect list qualified against an ideal customer profile |
| `tavily-meeting-prep` | A one-page brief on a company and the people in a meeting |

It also tells the agent to pass `--client-name opencode` to `tvly` commands for request attribution.

## Development

The plugin lives in the `.opencode-plugin/` folder of [tavily-ai/official-workflows](https://github.com/tavily-ai/official-workflows). `./build.sh` copies the repo's skills into the package, and `npm pack` runs it automatically. Publishing a non-prerelease `opencode-v<version>` release from a commit on `main` publishes the matching package version through npm trusted publishing. Other release tags are ignored. Manual workflow runs are allowed on `main` only and perform validation and a publish dry-run. An npm organization member must bootstrap the first version and configure the trusted publisher before automated publishing can work.

```bash
cd .opencode-plugin
bun install
./build.sh
bun run check
bun test
```

## Links

- [Tavily](https://tavily.com)
- [Tavily Documentation](https://docs.tavily.com)
- [Tavily CLI](https://www.npmjs.com/package/@tavily/cli)
- [OpenCode Plugin Docs](https://opencode.ai/docs/plugins)
- [OpenCode Ecosystem](https://opencode.ai/docs/ecosystem)

## License

MIT
