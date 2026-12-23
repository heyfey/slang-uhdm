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
# up. The flag holds the process id of the gate that raised it: a flag whose
# process is gone is a landing that was stopped while it waited, and the
# first poller that sees it removes it (measured: a stopped landing gate left
# its flag up and every agent's sweep stood still for 30 minutes). A flag
# older than two hours is ignored whatever it holds.
set -u
D=${SWEEP_LOCK_DIR:?set SWEEP_LOCK_DIR to the lock directory all agents of this machine share}
[ $# -gt 0 ] || { echo "usage: SWEEP_LOCK_DIR=<dir> [SWEEP_LANDING=1] $0 <command...>" >&2; exit 2; }
if [ -n "${SWEEP_LANDING:-}" ]; then
    echo $$ > "$D/landing.wait"   # exec keeps this process id while it waits
    exec flock "$D/heavy.lock" sh -c 'rm -f "$0/landing.wait"; exec "$@"' "$D" "$@"
fi
# The pollers go in the order they came: each leaves a ticket named by its
# arrival time, and only the oldest ticket of a live process tries the lock.
# Without it the lock went to whichever poller woke first (measured: one
# gate waited 60 minutes while three later ones ran).
landing_up() {
    [ -n "$(find "$D/landing.wait" -mmin -120 2>/dev/null)" ] || return 1
    p=$(cat "$D/landing.wait" 2>/dev/null)
    [ -z "$p" ] && return 0            # raised by an older wrapper: no id to check
    kill -0 "$p" 2>/dev/null && return 0
    rm -f "$D/landing.wait"; return 1
}
Q="$D/queue"; mkdir -p "$Q"
T="$(date +%s%N).$$"; : > "$Q/$T"; trap 'rm -f "$Q/$T"' EXIT
exec 9>>"$D/heavy.lock"
while :; do
    while landing_up; do sleep 20; done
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
