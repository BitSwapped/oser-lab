#!/bin/sh
# tests/run.sh — golden-file regression tests for `say`
# Usage: ./tests/run.sh
# Exits 0 if all checks pass, nonzero otherwise.

set -u

# Always run from repo root so paths are predictable.
cd "$(dirname "$0")/.." || exit 1

BIN=bin/say
TESTS=tests
TMP=$(mktemp -d) || exit 1
trap 'rm -rf "$TMP"' EXIT INT TERM

# ---------------------------------------------------------------
# 1. Rebuild FIRST. A build failure must abort the whole check,
#    so we never end up testing a stale binary.
# ---------------------------------------------------------------
if ! make all >/dev/null; then
    echo "FAIL build (make all exited nonzero)"
    exit 1
fi

if [ ! -x "$BIN" ]; then
    echo "FAIL build (missing executable $BIN)"
    exit 1
fi

# ---------------------------------------------------------------
# 2. Compare one case: stdout, stderr, exit status — separately.
#    $1 = fixture basename (noargs | one | two)
#    rest = arguments passed to $BIN
# ---------------------------------------------------------------
fail=0

check() {
    name=$1
    shift

    "$BIN" "$@" >"$TMP/out" 2>"$TMP/err"
    st=$?

    # stdout
    if ! cmp -s "$TMP/out" "$TESTS/$name.out"; then
        echo "FAIL $name: stdout differs"
        diff -u "$TESTS/$name.out" "$TMP/out" || true
        fail=1
    fi

    # stderr
    if ! cmp -s "$TMP/err" "$TESTS/$name.err"; then
        echo "FAIL $name: stderr differs"
        diff -u "$TESTS/$name.err" "$TMP/err" || true
        fail=1
    fi

    # exit status (fixture holds the expected number as text)
    expected_status=$(cat "$TESTS/$name.status")
    if [ "$st" != "$expected_status" ]; then
        echo "FAIL $name: exit status $st (expected $expected_status)"
        fail=1
    fi
}

# ---------------------------------------------------------------
# 3. Run the three cases.
# ---------------------------------------------------------------
check noargs
check one  hello
check two  hello world

if [ "$fail" -eq 0 ]; then
    echo "PASS all checks"
fi
exit "$fail"
