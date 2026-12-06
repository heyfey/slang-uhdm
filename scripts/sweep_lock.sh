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
# while that gate waits for the lock it raises `landing.wait`, and no other
# caller queues until it has the lock. Without this a verified pass waits
# behind every agent's own gate (measured: 45 minutes for one landing), and
# the fix reaches the branch that much later. A flag older than two hours is
# a landing that died while it waited; it is ignored.
set -u
D=${SWEEP_LOCK_DIR:?set SWEEP_LOCK_DIR to the lock directory all agents of this machine share}
[ $# -gt 0 ] || { echo "usage: SWEEP_LOCK_DIR=<dir> [SWEEP_LANDING=1] $0 <command...>" >&2; exit 2; }
if [ -n "${SWEEP_LANDING:-}" ]; then
    touch "$D/landing.wait"
    exec flock "$D/heavy.lock" sh -c 'rm -f "$0/landing.wait"; exec "$@"' "$D" "$@"
fi
while [ -n "$(find "$D/landing.wait" -mmin -120 2>/dev/null)" ]; do sleep 20; done
exec flock "$D/heavy.lock" "$@"
