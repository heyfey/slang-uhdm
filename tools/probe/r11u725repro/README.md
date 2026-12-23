# Pass 725 (implementer): a value parameter typed by a type parameter, a cont_assign reading one member of a parameter array element, and the phantom of a shadowed import with a package-array default

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Round two (the pass came back because no row converted): the
LocalParamShadowsImport pair was followed to its end one divergence at a
time with scratch builds.  Distances: `all` = object keys (kind, name,
line:col, parent kind) golden and ours do not share, `vis` = the same
without the parent.  Base 59a7acd66 against this pass's binary.

| Test | Verdict before -> after (default / testflags) | all/vis before -> after (default) |
|---|---|---|
| LocalParamShadowsImport (s) | CMP_NOTEQUAL / CMP_NOTEQUAL -> STRICT_EQUAL / STRICT_EQUAL | 456/428 -> 368/348 (testflags 481/455 -> 387/369) |
| local_param_shadows_import (u) | CMP_NOTEQUAL / CMP_NOTEQUAL -> STRICT_EQUAL / STRICT_EQUAL | 456/428 -> 368/348 |
| valueless_param_ref_not_a_signal (u) | unchanged: out of reach (slang refuses `top`, a parameter without a default) | 480/460 -> same |
| struct_param_compare_genif (u), StructPatternCompare (s) | unchanged: left to passes 721 and 723 | same |
| genvar_param_slice_by_struct_array_member (u) | unchanged: left to passes 721 and 723 (law 496's fold of a concatenation of wide casts is not one width boundary: residue/x02, v63, v64) | same |

The chain on the pair, each law switched off alone on the s row
(default / testflags): § tpValueTsIsDefault725 off -> CMP_NOTEQUAL both
(the (Q) divergence of round one); § caElemMemberFoldsLeaf725 off ->
CMP_NOTEQUAL both (D); § phantomTakesPkgArrClone725 off -> CMP_NOTEQUAL
both (C); § relayOvArrTsOwnCopy725 off -> STRICT_EQUAL / STRICT_NOTEQUAL
actual (E: the relayed array copy's ref_obj `NbInstr` binds dut's object
where golden binds dec's, because golden gives the override its own copy
of the array typespec and the elaborator binds through the copy's
parents); § impCopyNestedPatAtTag725 off -> both still equal (it moves
eight parent keys toward golden: all 376 -> 368).  The two member
ref_typespec full names of (E) were not on the row once Q held; they
remain on residue/r02 (STRICT_NOTEQUAL fullname, -elabuhdm only).

Correction to round one: § caElemMemberFoldsLeaf725 abstained on the row
then (its element is typed by the type parameter `T`, the record found
no struct); the drop 456 -> 421 was the phantom law's.  The record now
looks the struct up through the type parameter's default and folds on
the row.

## Laws

### § caElemMemberFoldsLeaf725 (R11U725_ELEMMEMBER_OFF)

src/ModuleEmit.cpp: the record site in emitContAssigns (the shared-cell
branch beside § structParamCaDrain279's record) and the drain
caElemMemberDrain725, called from UhdmExporter.cpp after law
pkgArrParamRefValue538's clones.  A continuous assignment whose whole
right side is `P[i].m`, P a parameter of the module (an unpacked array,
range starting at 0, of a packed struct), i a constant index, m one
member: Surelog reduces it per instance to the member's leaf constant
(UhdmWriter writeCont_assign clones the cell when it reduces), sized by
CompileHelper::adjustSize against the left side: a DEC leaf keeps its
size; INT and UINT take the left side's width; HEX and OCT take it when
the value fits 64 bits, a wider one keeps its size; an unsized BIN takes
the left side's width, a sized one no wider keeps its own.  The leaf is
taken from the instance's own param_assign value (override or default,
after 538's package clone), keyed patterns by member name, positional
ones by member index; the constant is fresh per cell and typed by the
member's typespec through a ref_typespec named by the instance.

Pairs (CLAUSES): e01 / e07 (whole right side / operand), k01 / k05 (DEC
keeps / INT widens), k03 / k04 (sized / unsized BIN), k06 / k07 (64 /
65-bit HEX).  Cells (tests/probe/r11u725repro/cases/EM, all strictly
equal in both modes): keyed, reordered keys, positional, unsized,
binary, decimal, octal, signed hex, left side narrower and wider, int
left side, element 1, override at a second instance (f13), two reads of
one leaf (f15), a parameter index (f16), relay through a child override
(k23), three instances with an override (k24), a generate-for of three
instances (k25), a localparam in two instances (k27), two modules over
two structs (k29), a generate-if (k30), three elements (k32), an element
typed by a type parameter whose default is a package struct (k33; the
record looks the struct up through the type parameter) beside the written
type (k34).

Abstentions (residue/): a read in a generate-for block (f14; golden
folds there, the gen-scope site is not covered), a sized BIN wider than
the left side (k08), x or z digits (k09, k14), a UINT not fitting (k10),
a negative leaf (k13; the package listing's unary minus is the base's
difference), a `default:` key (k20), a range not starting at 0 (k21), an
unqualified imported default (k26), a two-member chain
(hx_two_member_chain), and an element struct declared in the module
(k22: law 721's ground).  Pass 721's law and this one do not write the
same object on k22 (721 writes the references of the param_assign's
pattern, this law the cont_assign's leaf), but this law now abstains on
a module-local struct so the two never meet there.  k28 (a pattern override at a second instance)
folds as golden does; its remaining difference (vpiSize 16 on the
override pattern's element operations) is the base's.

### § phantomTakesPkgArrClone725 (R11U725_PHPKGARR_OFF)

src/ParamEmit.cpp, the phantom loop of law ownParamPhantomElabPa547.  The
phantom param_assign of a parameter that shadows a wildcard-imported
name copies the own Rhs at emission time, before law
pkgArrParamRefValue538's drain replaces a `p::NAME` unpacked-array Rhs by
the package pattern; golden's phantom holds the pattern.  The law adds
the phantom to 538's records so the drain clones the pattern into it too.

Pairs: p02 / p03 (package default / literal default, golden's already),
p02 / p04 (shadow / no shadow).  Cells (cases/PH, strictly equal in both
modes): the same name (p01), two instances (p05), a localparam with a
body import (p07), a read of the parameter (p08), a generate-for of three
instances (p09), three instances with a pattern override (p10).  Residue:
p06 (an override written `p::CC` at an instance: the base's override
value already differs).

### § tpValueTsIsDefault725 (R11U725_TPVALDEFAULT_OFF)

src/ParamEmit.cpp records each type parameter's default typespec (D) and
each value parameter written with the bare name of a type parameter of
its own module (`parameter type T = ..., parameter T X = ...`); the drain
tpValueTsDrain725 in src/ModuleEmit.cpp, called from UhdmExporter.cpp
after caElemMemberDrain725, applies golden's typing (Surelog types the
value parameter by the type parameter's actual typespec, which is D
where T is not overridden):

- the definition view binds X's reference to D itself, and D moves under
  X (under the later one when two value parameters are typed by T, d07)
  unless D is a named typedef (a package typedef stays in its package);
- each instance view binds a copy of D parented at X's reference;
- the param_assign's right side is typed by D; a constant the definition
  left untyped (an enum member) gets a reference named by the module;
- an unpacked array typed by T binds D at its element reference (a copy
  per instance);
- a folded read in a continuous assignment is typed by a copy of D.

Golden pairs (CLAUSES): q01 / q05 (typed by T / by int), a02 / a06 (a
default moved under X / a package typedef left in its package), b06 /
a02 (a copy per instance), d04 / a02 (array element), q01 / q06 (a
folded read / none), a05 / a02 (an untyped enum constant).  Cells
(cases/TQ, strictly equal in both modes): logic, a sized vector, int,
bit, a package struct, a package enum, a package vector typedef, a type
parameter defaulting to another type parameter (a09), two and three
instances without override (b06, b07), an instance under a generate-if
(b09), value-only overrides (b10), a localparam typed by T (d01), X read
in a range bound (d02) and in a generate condition (d03), unpacked arrays
(d04, d05), a top-only module (d06, q01 to q04), T overridden without a
value typed by it (h01, h02).

Abstentions and residues: an anonymous struct or union default is law
tpAnonStructLastParamUser167's ground (a08, equal; without the
abstention 167's probe cases rs and 714's X/E cases moved away from
golden); an instance that overrides T or X (residue tq_b01 to b05,
h03 to h09: golden sizes the instance's value against the default's
width and the overriding type, not implemented); a relay of T to a child
(tq_c01, c02: golden's relayed copy of T stays under its type
parameter); a read under a nested XOR (tq_v3, tq_d07: golden types the
instance's constant by an unlocated copy, the base's operand-scan law
does not reach it); instances in a generate-for (tq_b08: the base folds
the gen-scope read golden keeps); a two-dimensional element abstains; a
default whose range reads a parameter (`parameter type T = logic
[WIDTH-1:0]`, tq_i03: golden renames the reference inside each copy by
the value parameter's path, `work@sel.DEFAULT.WIDTH`, and keeps a
range-less copy beside it) abstains.  The last abstention came from the
first gate's content scan: on Tnoc (tbcm_demux) the law wrote one copy
with an unreduced range per instance more than golden; with it the row
is back at the base's bytes there.
All residues are closer to golden than the base (strict listing lines
differing from golden, base -> ours: d07 90 -> 26, v3 46 -> 13, b03 126
-> 25, h08 178 -> 13; b08 by an order-free count 83 -> 27).

Pass 724's patch (read twice, last before the gate) holds only cast
laws (genCaOvrTypeParamCastBinds724, defGenPkgTdCastBindsListing724,
genCaPkgTdCastCopy724); it names the typing of a value parameter by an
overridden type parameter as a cause on StructParamPatternChildOverride
without a law.  No object has two writers.

### § impCopyNestedPatAtTag725 (R11U725_IMPCOPYNEST_OFF)

src/ParamEmit.cpp, inside law impCopyTagTsAtRef694's walk.  An import
copy of a package struct parameter whose member value is itself a
pattern: clone_tree parents the nested pattern's operation at its
tagged_pattern in golden; ours kept the package's operation as parent.
Pair n01 / n02 (nested pattern / flat member).  Cells (cases/IN): n04
(two instances), n05 (unread).  Residue in_n03 (an array of nested
patterns; other base differences).  On the pair's row it moves eight
parent keys toward golden.

### § relayOvArrTsOwnCopy725 (R11U725_RELAYOVTSCOPY_OFF)

src/UhdmExporter.cpp, after law 538's kind-2 override block: an
elaborated override of an unpacked-array parameter by the parent's own
parameter (`c #(.Y(X))`) gets its own copy of the array typespec,
parented at the override's reference; the copy's element follows the
source's element as § tpValueTsIsDefault725 leaves it.  UHDM's
elaborator then binds a reference in the copy's dimension through the
copy (r01 and the pair's row: strictly equal only with the copy).  Pair r02 / r06 (relay /
literal override: golden 4 / 2 copies of the array typespec).  Cells
(cases/RL): r01 (dimension named by a parameter), r04 (two instances).
Residue rl_r03 (a package array passed directly).

## Checks

All on the delivered binary, both modes:

- Switch-off identity: R11U725_OFF=1 gives the base binary's bytes on
  every scratch cell, case and residue (325 directories).
- Exit status 0 on every cell in both modes; no crash.
- Neighbouring passes' probe cases (279, 287, 289, 538, 547, 55, 643, 663,
  694, 69, 708, 714, 715, 716, 719, 720, 721, 723, 724, 278, 113, 260,
  167 and their verifiers, 1774 cases): 21 move in bytes, every one with
  the same verdict before and after in both modes (20 strictly equal,
  538's u06 STRICT_NOTEQUAL in default mode at the same distance).
- Object census (lcobjects): no new object key on any case.  On the h
  grid of law caElemMemberFoldsLeaf725 a `ref_typespec` under a constant
  counts one above golden: it is the fold's typed constant, which golden
  writes (golden 1, the base 4 surplus already, ours 5).  On g1 d06 one
  `ref_typespec` under an operation that law phantomTakesPkgArrClone725
  leaves is not reached from the design (listed weakly referenced); the
  reached ones equal golden's.

## Predicted movers

LocalParamShadowsImport (s) and local_param_shadows_import (u) convert in
both modes.  Content moves on rows with a value parameter typed by a type
parameter with a non-anonymous default, a cont_assign reading one member
of an element of a module's unpacked struct-array parameter, a shadowed
import with a `p::NAME` unpacked-array default, an import copy of a
package struct parameter with a nested pattern, or an elaborated relay of
an unpacked-array parameter.
