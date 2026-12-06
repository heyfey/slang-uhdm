#!/usr/bin/env bash
# sweep_lock.sh <command...>
#
# Run a sweep, or a harness run over more than about fifty rows, under the one
# sweep lock of a machine that several agents share (AGENTS.md, "Machine and
# operator settings": one sweep at a time). SWEEP_LOCK_DIR names the directory
# that holds the lock; it is an operator setting, the same for every agent of
# the machine, and outside every checkout.
#
# A landing gate goes first. The master starts its gate with SWEEP_LANDING=1:
# while that gate waits for the lock it raises `landing.wait`, and it takes
# the lock the moment the running sweep releases it. Every other caller
# polls the lock and does not block on it: a caller blocked in `flock`
# cannot be overtaken, so a landing gate stood behind every agent that was
# already queued (measured: 45 minutes behind three of them), and the fix
# reached the branch that much later. A poller steps back while the flag is
# up. A flag older than two hours is a landing that died while it waited; it
# is ignored.
set -u
D=${SWEEP_LOCK_DIR:?set SWEEP_LOCK_DIR to the lock directory all agents of this machine share}
[ $# -gt 0 ] || { echo "usage: SWEEP_LOCK_DIR=<dir> [SWEEP_LANDING=1] $0 <command...>" >&2; exit 2; }
if [ -n "${SWEEP_LANDING:-}" ]; then
    touch "$D/landing.wait"
    exec flock "$D/heavy.lock" sh -c 'rm -f "$0/landing.wait"; exec "$@"' "$D" "$@"
fi
# The pollers go in the order they came: each leaves a ticket named by its
# arrival time, and only the oldest ticket of a live process tries the lock.
# Without it the lock went to whichever poller woke first (measured: one
# gate waited 60 minutes while three later ones ran).
Q="$D/queue"; mkdir -p "$Q"
T="$(date +%s%N).$$"; : > "$Q/$T"; trap 'rm -f "$Q/$T"' EXIT
exec 9>>"$D/heavy.lock"
while :; do
    while [ -n "$(find "$D/landing.wait" -mmin -120 2>/dev/null)" ]; do sleep 20; done
    first=
    for t in $(ls "$Q" | sort); do
        if kill -0 "${t##*.}" 2>/dev/null; then first=$t; break; fi
        rm -f "$Q/$t"   # its process is gone
    done
    if [ "$first" = "$T" ] && flock -n 9; then
        rm -f "$Q/$T"
        "$@"; exit $?   # the command's own status, whatever it is
    fi
    sleep 5
done
