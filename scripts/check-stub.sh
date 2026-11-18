#!/bin/sh
# Checks that every skill in skills/ names only commands, guide topics and
# flags the installed auretis CLI has. Exit codes of `auretis <cmd> --help`
# prove nothing (an unknown command prints the root help and exits 0), so the
# script reads the command list and each command's flags from the help text.
#
# Usage: scripts/check-stub.sh [path/to/auretis]
set -eu

AURETIS=${1:-auretis}
status=0

commands=$("$AURETIS" --help | awk '/^Available Commands:/{on=1; next} /^$/{on=0} on {print $1}')
topics=$("$AURETIS" guide | awk '/^  [a-z]+ /{print $1}')

fail() {
	echo "$1" >&2
	status=1
}

for skill in skills/*/SKILL.md; do
	# Every `auretis <word>` mention, quoted or not.
	for cmd in $(grep -oE 'auretis [a-z]+' "$skill" | awk '{print $2}' | sort -u); do
		echo "$commands" | grep -qx "$cmd" || fail "$skill: auretis $cmd is not a command"
	done
	# Flags and guide topics, from commands written in backticks or code blocks.
	grep -oE 'auretis [a-z]+( [^`#]*)?' "$skill" | while read -r _ cmd rest; do
		for arg in $rest; do
			case "$arg" in
			--*)
				flag=${arg%%=*}
				"$AURETIS" "$cmd" --help | grep -q -- "$flag" || {
					echo "$skill: auretis $cmd has no $flag flag" >&2
					exit 1
				}
				;;
			esac
		done
		if [ "$cmd" = guide ]; then
			topic=$(echo "$rest" | awk '{print $1}')
			case "$topic" in
			"" | "<"*) ;;
			*) echo "$topics" | grep -qx "$topic" || {
				echo "$skill: there is no guide topic $topic" >&2
				exit 1
			} ;;
			esac
		fi
	done || status=1
done

# The commands the stub runs must work, offline, with no token or config.
"$AURETIS" --version >/dev/null
"$AURETIS" guide workflow >/dev/null
cache=$(mktemp -d)
XDG_CACHE_HOME=$cache "$AURETIS" schema case --offline >/dev/null
rm -rf "$cache"

if [ "$status" -eq 0 ]; then
	echo "ok: every skill matches $("$AURETIS" --version)"
fi
exit "$status"
