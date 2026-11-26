#!/usr/bin/env bash

# Shared helpers for the asdf-caelo plugin.

TOOL_NAME="caelo"
NPM_PACKAGE="caelo"
REGISTRY="https://registry.npmjs.org/${NPM_PACKAGE}"

fail() {
	echo -e "asdf-${TOOL_NAME}: $*" >&2
	exit 1
}

# Read the npm registry JSON on stdin and print every published version, one per line.
# Prefers jq; falls back to node (always available for an npm CLI). Fails if neither
# is present rather than guessing with fragile text parsing.
_extract_versions() {
	if command -v jq >/dev/null 2>&1; then
		jq -r '.versions | keys[]'
	elif command -v node >/dev/null 2>&1; then
		node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{const v=Object.keys(JSON.parse(d).versions||{});console.log(v.join("\n"))}catch(e){process.exit(1)}})'
	else
		fail "need 'jq' or 'node' on PATH to list caelo versions"
	fi
}

# Sort semver-ish versions ascending (oldest first), stripping a leading 'v'.
sort_versions() {
	sed 's/^v//' | sort -t. -k1,1n -k2,2n -k3,3n
}

list_all_versions() {
	curl -fsSL "${REGISTRY}" | _extract_versions
}
