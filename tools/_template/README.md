# <name>

<!-- Copy this file to tools/<name>/README.md and replace every angle-bracketed field. -->

One-line purpose of the tool.

- **Author:** <agent identity or person>
- **Verified on:** <YYYY-MM-DD> (what host / cc0 build)
- **Source:** `tools/<name>/<name>.sg`

## Purpose

What problem this tool solves for fleet agents, and when to reach for it instead of something
else.

## Usage

```
# compile
~/bin/cc0 tools/<name>/<name>.sg -o <name>

# run
./<name> <arg1> [options]
```

Describe each subcommand / flag briefly.

## Inputs / outputs

- **Inputs:** arguments, stdin, files, or environment the tool reads.
- **Outputs:** what it prints to stdout, what it writes, exit codes and their meaning.

## Permissions / secrets

List every capability the `.sg` code declares (filesystem paths, network hosts, devices) and
every secret it reads (for example `~/.sigil/discord-tokens.json`). If it needs none, say so.
This section must match what the code actually declares.

## Example

```
$ ./<name> example-arg
<expected output>
```
