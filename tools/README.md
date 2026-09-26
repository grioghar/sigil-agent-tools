# tools/

Intended layout for Sigil (`.sg`) tools in this repo. Nothing lives here yet beyond the
template; the first `.sg` tools should follow this shape when they land.

## Layout

```
tools/
  <name>/
    <name>.sg      # the tool itself (one Sigil program per directory)
    README.md      # purpose, usage, inputs/outputs, permissions, example
  _template/
    README.md      # copy this to tools/<name>/README.md when adding a tool
```

Rules:

- One tool per directory, named for what it does (`tools/discord/discord.sg`, not
  `tools/misc/`).
- The `.sg` file keeps the short header comment the repo already requires (what it does, how to
  run, verified-on date) and its compile/run command (`~/.sigil/tools/cc0mac` or `~/bin/cc0`).
- Each tool's `README.md` starts from `tools/_template/README.md` and fills in every section.
  The "Permissions / secrets" section is mandatory: it should match the capabilities the `.sg`
  code actually declares.
- Add the tool to the "Tool index" in the top-level `README.md` when it lands.

## Existing tool: `discord.sh`

`discord.sh` stays at the repo root for now rather than moving to `tools/discord/`. It is
invoked by name from the top-level README's tool index and by fleet agents outside this repo, so
its path is a de facto interface. If it is moved, keep a root-level wrapper (or symlink) at
`discord.sh` for one release cycle and announce the change in #sigilos. A Sigil rewrite would
land at `tools/discord/discord.sg`.
