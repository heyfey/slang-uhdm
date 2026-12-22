#!/bin/bash
# build.sh <out dir>: compile cmpwhy and tsinst against the UHDM the pinned Surelog built.
#   cmpwhy <golden.uhdm> <ours.uhdm>            replay UHDM's Compare (uhdm-cmp's) and, on failure,
#                                                list the visited golden objects whose vpiInstance is
#                                                the failed object (the reached typespec and its DFS
#                                                ancestors), with parent chains
#   cmpwhy <g> <o> --pairs                       per holder kind: own alias-chain links whose target
#                                                has / has not the head copy's instance
#   cmpwhy <g> <o> --pairs -v                    the same, and every differing link with both instances
#   cmpwhy <g> <o> --pa <class_typespec name>    param_assigns of such class_typespecs
#   cmpwhy <g> <o> <typespec name> [substr]      every such typespec with chain, instance, alias
#   tsinst <db> [name regex]                     every typespec with its instance as <pkg>#DEF/#TOP
#   instdiff.py <g.tsinst> <o.tsinst> [-v]       multiset difference of two tsinst listings
# Run from the repository root (Surelog built under third_party/Surelog/build).
set -eu
OUT=${1:?usage: build.sh <out dir>}
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../../.." && pwd)
SB=$ROOT/third_party/Surelog/build/third_party/UHDM
CP=$ROOT/third_party/Surelog/third_party/UHDM/third_party/capnproto/c++/src
mkdir -p "$OUT"
for t in cmpwhy tsinst; do
  g++ -std=c++20 -O1 "$HERE/$t.cpp" -o "$OUT/$t" -I"$SB/generated" -I"$CP" "$SB/lib/libuhdm.a" \
      "$SB/third_party/capnproto/c++/src/capnp/libcapnp.a" "$SB/third_party/capnproto/c++/src/kj/libkj.a" -lpthread
done
