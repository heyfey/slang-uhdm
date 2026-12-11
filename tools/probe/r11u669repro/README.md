# Pass 669 (r11u669repro): the save collects what no walk from the designs reaches

Base 66ff7d707 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Written by the master after the user asked why the number of unreached
objects in our files cannot be zero. No independent verifier has run on
this pass yet.

## The cause

A UHDM file holds every object its serializer made. An object is
reached when a `UhdmListener` walk from the designs visits it. Both
tools make objects that end up unreached: the compile abandons some
(a first compile of a pattern, a copy of a typespec), and UHDM's
elaborator clones the definition lists into the instances and leaves
the copies it does not attach. Surelog saves with UHDM's garbage
collection on (its default; `-nogc` turns it off, and no test of any
corpus passes it): `Serializer::Save` erases every object the walk
does not visit. Our exporter called `SetGCEnabled(false)`, so the
leftovers of our compile and of the same elaborator stayed in the
file. Neither `uhdm-cmp` nor `tools/uhdm-strictcmp` reads an unreached
object, so no verdict saw them; the landing checks counted them by
hand, and passes 632 to 664 each added a save-time step that erased
its own.

## The law

saveCollectsUnreached669 (`R11U669_SAVEGC_OFF`), uhdm_main.cpp: the
serializer's collection is on, as Surelog's is. No predicate.

`--nogc` turns the collection off, as Surelog's `-nogc` does (`--gc`
is accepted as the default; added by the verifier at the user's
request, tools/probe/v11u669repro/README.md).

Why nothing kept can refer to an erased object: the walk the
collection uses visits the parent of every object it reaches
(`UhdmListener::listenBaseClass_`) and every object a reached object
holds in a field the listener knows, and what it visits is kept.

## The grid

`grid.sh` (beside this file; tools: `unreach.cpp` here and
`tools/probe/r11u608repro/idlist.cpp`). Objects in the file / of them
unreached; every run exits 0.

| Case | View | Surelog | Surelog `-nogc` | Base | Law |
|---|---|---|---|---|---|
| c01 | folded | 154/0 | 203/49 | 157/3 | 154/0 |
| c01 | elab | 229/0 | 419/190 | 373/144 | 229/0 |
| c02 | folded | 203/0 | 213/10 | 203/0 | 203/0 |
| c02 | elab | 231/0 | 279/48 | 269/38 | 231/0 |
| c03 | folded | 139/0 | 162/23 | 139/0 | 139/0 |
| c03 | elab | 139/0 | 240/101 | 217/78 | 139/0 |
| c04 | folded | 157/0 | 179/22 | 157/0 | 157/0 |
| c04 | elab | 161/0 | 205/44 | 183/22 | 161/0 |
| c05 | folded | 165/0 | 206/41 | 167/0 | 167/0 |
| c05 | elab | 193/0 | 251/58 | 212/19 | 193/0 |
| c06 | folded | 97/0 | 120/23 | 97/0 | 97/0 |
| c06 | elab | 113/0 | 142/29 | 119/6 | 113/0 |
| c07 | folded | 189/0 | 266/77 | 189/0 | 189/0 |
| c07 | elab | 189/0 | 299/110 | 222/33 | 189/0 |
| c08 | folded | 395/0 | 526/131 | 413/18 | 395/0 |
| c08 | elab | 491/0 | 824/333 | 711/214 | 497/0 |
| c09 | folded | 211/0 | 235/24 | 211/0 | 211/0 |
| c09 | elab | 243/0 | 304/61 | 280/37 | 243/0 |
| c10 | folded | 113/0 | 120/7 | 113/0 | 113/0 |
| c10 | elab | 120/0 | 152/32 | 145/25 | 120/0 |
| c11 | folded | 90/0 | 103/13 | 90/0 | 90/0 |
| c11 | elab | 102/0 | 124/22 | 111/9 | 102/0 |
| c12 | folded | 55/0 | 77/22 | 53/1 | 52/0 |
| c12 | elab | 63/0 | 88/25 | 65/4 | 61/0 |

c01 to c11 read STRICT_EQUAL in both views before and after (cases
under `tests/probe/r11u669repro/cases/gc`). With the law the file
holds golden's number of objects in every equal case but two: c05
folded (167 against 165) and c08 elaborated (497 against 491) hold
reached objects golden does not, which no comparator reads and the
collection does not touch. c12 (a constant function call, a residue
case under `tools/probe/r11u669repro/cases/gc`) is not equal before
and after.

## Held-out cells

The 225 held-out cells the master wrote for the landing checks of
passes 662 to 667 (ports, instance arrays, interface connections,
pattern parameters down a chain, subroutine formals, streams,
labels, interface members) and the 12 cases above, in both views
(228 with a golden):

| | Folded | Elaborated |
|---|---|---|
| Objects: golden | 47017 | 54934 |
| Objects: base | 46743 | 64453 |
| Objects: law | 45879 | 52960 |
| Unreached: golden | 0 | 0 |
| Unreached: base | 864 | 11493 |
| Unreached: law | 0 | 0 |
| STRICT_EQUAL before and after | 61 | 61 |
| Verdicts that changed | 0 | 0 |
| Runs that crashed | 0 | 0 |

The strict comparison with `--parent 1` prints the same line for the
base's and the law's file in every cell (measured on the first 216).
Switch-off: `R11U669_OFF=1` and `R11U669_SAVEGC_OFF=1` give the base's
bytes and exit status in all 474 runs (237 sources, two views).

## What the gate must show

The law changes the bytes of every file that held an unreached object
and the verdict of none. So: no row leaves its status in any stage;
the content scan against the control sweep reads every pair of
databases STRICT_EQUAL (no moved row, open rows included); the
downstream stage's verdicts stand (a consumer that walks from the
designs sees the same tree). The implementer ran no sweep: the
verifier's gate and the landing gate are the measurement.

## Residues

- The save-time steps of passes 632 to 664 (the leftover sweeps and
  erases in uhdm_main.cpp) now erase what the collection would erase
  anyway. They stay, each under its switch.
- Reached objects beyond golden (c05, c08) are other laws' ground.
