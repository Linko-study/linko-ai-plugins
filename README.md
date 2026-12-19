# Linko AI plugins

[Linko](https://www.linko.study) is a personal knowledge agent. It keeps your notes, links and books in your own library, files them under topics, links related notes, and brings them back when you ask.

This repository holds the Linko plugins for AI assistants. All platforms share one set of three skills:

- **save**: save a note, a web link or a book to Linko when you ask.
- **recall**: answer from your own notes and saved resources, with links, including what you saved in a given week.
- **get-started**: connect your account and save a first note.

The plugin talks to Linko's remote MCP server at `https://mcp.linko.study/mcp`. You need a Linko account; Claude asks you to sign in the first time.

## Install in Claude Code

```
/plugin marketplace add Linko-study/linko-ai-plugins
/plugin install linko-study@linko-ai-plugins
```

Then run `/mcp` to sign in to Linko, and ask Claude to save something or to find what you saved.

## Layout

- `claude/`: the Claude plugin (`.claude-plugin/plugin.json`, `skills/`, `.mcp.json`)
- `.claude-plugin/marketplace.json`: lets this repository be added as a Claude plugin marketplace
- `scripts/sync-from-linko.sh`: copies the skills from a Linko checkout

## License

MIT. See [LICENSE](LICENSE). Linko is at https://www.linko.study.
