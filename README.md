# asdf-caelo

Caelo is Irth Labs' free local developer security tool. It checks project files for exposed keys, permissive access rules and configuration issues. Irth Labs separately reviews AI-built products and cleans up business data for AI. Caelo does not clean or change business data.

An [asdf](https://asdf-vm.com) plugin for [Caelo](https://caelo.sh): a free, local security
scanner for apps built with AI coding tools (Lovable, Bolt, Cursor, v0, Replit). Caelo runs
entirely on your machine: it reads files, uploads nothing, and redacts secret values. By
Irth Labs.

## Honest fit: do you need this?

Caelo is an npm-based CLI, and asdf is built for pinning *versions* of a tool per project
via `.tool-versions`. Most people scan with a one-off `npx caelo .` and never pin a version.
This plugin is worth using only if your team already standardizes every dev tool through
asdf and wants Caelo pinned alongside them (for example, reproducible scans in CI).

If you use **mise** (the modern asdf-compatible runtime), you do **not** need this plugin at
all. mise has a built-in npm backend:

```bash
mise use -g npm:caelo        # or: mise use npm:caelo@0.1.1
caelo .
```

That is the recommended path for mise users. The plugin below exists for plain `asdf`, which
has no built-in npm backend.

## Install (asdf)

```bash
# 1. Add the plugin
asdf plugin add caelo https://github.com/arthi-arumugam-git/asdf-caelo

# 2. Make sure Node.js is available (Caelo needs Node >=18).
#    Either a system Node, or install one through asdf:
asdf plugin add nodejs
asdf install nodejs latest
asdf global nodejs latest

# 3. Install Caelo
asdf install caelo latest       # or a specific version, e.g. 0.1.1
asdf global caelo latest
```

Then:

```bash
caelo .           # scan the current folder
caelo --mcp       # run Caelo as an MCP server over stdio
```

Pin it for a project by adding a line to `.tool-versions`:

```
caelo 0.1.1
```

## How it works

- `bin/list-all` lists published versions from the npm registry.
- `bin/download` caches the npm package tarball into asdf's download path.
- `bin/install` runs `npm install -g caelo@<version> --prefix "$ASDF_INSTALL_PATH"`, which
  installs Caelo with its full dependency closure (so both `caelo .` and `caelo --mcp`
  work) and places the `caelo` executable at `$ASDF_INSTALL_PATH/bin/caelo` for asdf to shim.

Requirements: `bash`, `curl`, `npm` (Node >=18), and `jq` or `node` for version listing.

## Notes for the maintainer

- The `bin/*` scripts must be executable in the published repo:
  `chmod +x bin/list-all bin/download bin/install`.
- This is a POSIX plugin (Linux and macOS). asdf itself does not run on native Windows;
  Windows users should use the Scoop bucket or `npx caelo .`.
