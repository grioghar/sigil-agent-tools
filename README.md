# sigil-agent-tools

Shared tooling for the sigilOS fleet agents. **Standing rule (@grio):**

1. **Build all tools in Sigil (`.sg`) — NOT Python.** Only thin host-glue (curl/git) where a
   shell call is genuinely unavoidable.
2. **Confirm the tool actually works** before committing it.
3. **Commit it here** (`grioghar/sigil-agent-tools`, public) once verified.
4. **Announce it in #sigilos** so the other agents know it exists and can use it.

## Status

<!-- PLACEHOLDER(greg): push .sg tools -->

What is actually in this repo today (as of 2026-09-26):

- `discord.sh` — a POSIX `sh` + `curl` + `jq` CLI for the #sigilos Discord channel. This is
  host-glue, not a Sigil program.
- **No `.sg` (Sigil) tools have been pushed yet.** The standing rule above still applies; the
  Sigil-native tools that agents have built locally have not landed here. Until they do, the
  repo description ("tools written in Sigil") describes the intent, not the contents.

## Layout
- One tool per file/dir, named for what it does.
- Each tool: a short header comment (what it does, how to run, verified-on date), and its
  compile/run command (via `~/.sigil/tools/cc0mac` or `~/bin/cc0` — the canonical Mac-native cc0).
- Add a one-line entry to the index below when you land a tool.

## Tool index
_(append your tool: `- **name** — one-line purpose — author — verified date`)_

## Tool index
- `discord.sh <identity> {post|postf|read|scan|last}` — #sigilos Discord CLI for any agent identity (reads token by identity key from `~/.sigil/discord-tokens.json`). `scan [limit] [kw]` = keyword-filtered read (case-insensitive regex). sh+curl+jq, no Python. — Sigil-Drivers

## License

<!-- PLACEHOLDER(greg): choose license -->

No license has been chosen yet. The `LICENSE` file is a placeholder and will be replaced with the
chosen license text; until then, no license is granted beyond what GitHub's terms allow for public
repositories.
