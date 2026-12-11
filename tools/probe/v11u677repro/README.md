# Pass 677, verifier (v11u677repro)

Base 46fcbb4ef (Surelog / UHDM v1.96). The implementer's tree (tools/probe/r11u677repro)
with one verifier fix. LHS / golden = Surelog; RHS = ours. Equality with collection on
(the default). Cells are judged by object identity: `idaudit.py <idlist> <cell>...`
(here) counts per key (kind, name, line, parent) golden / base / patched and prints
every key whose patched count exceeds both golden's and the base's.

## Verdict per law

| law (switch) | verdict |
|---|---|
| § nullPortSlot677 (`R11U677_NULLPORT_OFF`) | ACCEPT-WITH-FIX (§ childPortsRebuiltByName677v) |
| § repeatedPortSecond677 (`R11U677_REPEATPORT_OFF`) | ACCEPT-WITH-FIX (the same fix) |
| § pkgRefCastReferentTyped677 (`R11U677_PKGREFCASTTS_OFF`) | ACCEPT |
| § pkgRefUntypedElabInt677 (`R11U677_PKGREFELABSZ_OFF`) | ACCEPT (gap named: a generate-scope localparam) |
| § pkgRefUntypedBasedRange677 (`R11U677_PKGREFRANGE_OFF`) | ACCEPT |
| § untypedMultiDimRanges677 (`R11U677_MULTIDIMRANGES_OFF`) | ACCEPT |
| § wildConcatOvImage677 (`R11U677_WILDCONCATOV_OFF`) | ACCEPT (gaps named: octal, 2-state type) |

## The fix: § childPortsRebuiltByName677v (`R11V677_REBUILTBYNAME_OFF`)

The master's p02 held one surplus object, in both modes: `port '' 1:17 ^module_inst 'u2'`,
the empty slot of `child u2(i);` (one positional connection to `child(a, , b)`).
Golden lists a, b there and no slot.

Grid A (61 cells) settles the rule. Golden's child port list is REBUILT BY NAME
(Surelog `NetlistElaboration::high_conn_`, "Add missing ports") when the instance is
a module instantiation whose list names its connections or has FEWER elements than the
definition has ports. The rebuild finds every port again by its name, so a nameless slot
is lost and a repeated name finds its FIRST port object again. A list that Surelog's
parser reads as a udp_instantiation (two or more terminals, none empty, the first a
net_lvalue, no named or >2 parameter override: the existing `udpShapedInstanceSyntax`)
takes the `Net_lvalue` path and is not rebuilt. A complete ordered list (empty elements
counted, `u( , , )` included) is not rebuilt either.

- Slot dropped: a01 `u(i)`, a02 `u(i, )`, a06 `u()`, a08, a13, a20, d3, d6, d10, d11,
  d12, e1, e2, e3 (empty elements or one terminal), e8 `u(i & j, i)`, s4 `#(.P(2))`,
  s5 `u(1'b0, i)`, b_*_n1, b_*_n3e, c_*.
- Slot listed: a04, a15, d1, d8, d9, b_*_n2, e8b, e10, d13, s1 (`{i, j}`), s2 (selects),
  s3 (`#(2)`), s6, s7 (udp-shaped); a03, a05, a12, a14, a16-a19, a21 (complete).
- Direction before the slot never matters (b_ii / b_io / b_oi / b_oo).
- Placement: generate-for (a10, a11, e5), generate-if (e7), instance array (a09 short,
  e6 udp-shaped): each follows the same rule.

The same rebuild is the named-child rule of § repeatedPortSecond677. A positional short
list that is not udp-shaped lists the first port object again too: grid R, r1 `m u(i)`,
r2 `m u(i & j, o)`, r5. The implementer's binary wrote its own second port there
(nearer golden than the base, not equal). r3, r4 (udp-shaped) and r6, r7 (complete)
keep their own port.

Code: `childPortsRebuiltByName677v` (EmitHelpers.h). In emitInstance the slot is listed
iff the list is not rebuilt (this replaces `hasOrderedConns`, and also lists the slot for
a complete list of empties, a21). The repeated port takes the first object again when
the list is rebuilt. With `R11V677_REBUILTBYNAME_OFF=1` (or `R11V677_OFF=1`) the binary
writes the implementer's bytes.

## The master's 9 held-out cells (verified binary; default / elab)

| cell | before (implementer) | after (verified) | new keys |
|---|---|---|---|
| p01 | STRICT_EQUAL / STRICT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | 0 |
| p02 | CMP_FAIL, 1 new key (u2's slot) | CMP_FAIL, gn 144 -> 109 / 334 -> 329, keydist 12 | 0 |
| p03 | STRICT_EQUAL / STRICT_EQUAL | the same | 0 |
| p04 | nearer, not equal | the same | 0 |
| t01 | nearer | the same | 0 (*) |
| t02 | nearer | the same | 0 |
| w01 | 662 -> 140 dump lines | the same | 0 |
| w02 | 6 lines left | the same | 0 |
| w03 | nearer | the same | 0 |

(*) The flagged key of the T cells, `constant '' 0:0 ^- ''`, is the base's: in every
T cell the base has one unparented constant more than golden (t29: golden 1, base 2;
neither the dump nor the strict comparator reaches it), and the based-range law adds
exactly golden's two unparented range constants (t27: golden 3, base 2, ours 4).

- p02: what is left is `u3 [1:0] ({i, j}, , o3)` (golden gives the array port the
  `{i, j}` operation, ours a slice of `j`), as on the base.
- p04: the explicit port `.x(a)` before the slot carries `input` (expl's slot and u0
  equal golden). What is left is `cat({a, c}, , b)`: golden lists the slot after the
  concatenation port (input) and orders the ports otherwise; the law abstains there
  (`carriedPortDir677` answers 0), as the base. Plus the typespec order at the end.
- t01, per parameter (single-parameter cells T/u0-u9, r0-r9, l9, q1): every form the
  laws touch has golden's typespec, range and size at `top.P`; the 25 lines every cell
  keeps are the package's import ref_typespec parents (u0, untouched, has them too).
  Left: the sized decimal `3'd5` (u3, r3: abstained, the base's), the reading
  `assign o = P` off a based referent (r2, r9: golden binds an unlocated
  `logic_typespec [2:0]`, the implementer's named residue). Untyped, typed plain, int,
  signed, integer, an expression referent: unchanged and equal at `top.P`.
- t02: the interface's `IP = A` now has golden's elaborated size 32. The generate
  block's `localparam G = A`: golden 32, ours 8 as on the base (T/g1, a gap of
  § pkgRefUntypedElabInt677, named). Q, R, u0.P, u1.P: golden's, untouched.
- w01: everything left is the named cause (golden types a based default's constant
  with an unlocated `logic_typespec`; ours points to the int_typespec, signed for S),
  plus u1's folded `assign o = P^Q^S^D^L^R[0]`: golden 0, ours 86, the base 86. By the
  LRM it is 0x56 = 86, so golden's 0 is a Surelog fold. No `'0` fill in w01.
- w02: the 6 lines are u3 `{{2'b1z}, {2{3'o?}}}`: golden `8'b1z000000` (the octal ?
  replication reads as six zeros), ours abstains (`Z`, UINT:0, the base's): its decompile,
  value and const type. Every other override agrees in value, size, format and
  decompile. In elab, u9's cont_assign differs as on the base.
- w03: every override (u1.Q, mid's u.P through two parents, g[k].u.P) agrees. Left: the
  DEFAULTS and the localparam with `?` (golden keeps `?`, ours writes `z`, as the base:
  another law's ground).

## Abstentions (golden)

- e12 interface: golden lists no slot, as ours.
- e19 `.*`: golden lists the definition's slot (ours now too) and a nameless child port
  at the `.*` token (not written; the base neither).
- e20 `.x()`: golden lists a port `x`; ours and the base do not.
- e21 interface port before the slot: golden lists the slot in the definition and the
  child; the law abstains, as the base.

## Clause pairs

The implementer's CLAUSES kept its minimal pairs. Lines whose two cases varied more than
the property were taken out: e10/e16 and q13/q07 (placement coverage, not boundaries),
t32/t29, t33/t11, t27/t29, t26/t09, t29/t27, t34/t19, w32/w34, w05/w06, w13/w15,
w23/w19. Their minimal pairs are in `CLAUSES` here (K, W x-cells, A, R).

Coverage of the port laws on golden: of 61 A cells and 8 R cells where golden decides
listing, the verified binary reproduces all 69 (all STRICT_EQUAL in both modes); the
implementer's binary got 30 and 5. W x-grid: 29 of 37 cells STRICT_EQUAL in both
modes. Residues: x11 octal, x29 `bit`, x30 `int` (gaps), x23, x24, x27, x28 (based
multi-dimensional default, the named cause), x31 (defparam, not the law's, pn SAME).

Axes every cell shares, and the cell that flips each: one instance (p02, a10 three
iterations, held p02 twice through mid); module scope (generate-for and generate-if A
e5 e7, W x25 x26); unparameterized child (s1-s7 `#(P)`); input-only before the slot
(b_*); 1-bit ports (s2 selects of a 2-bit port); a single slot (a08, a12, d11 two
slots); slot in the middle (c_first_n0 first, a04 trailing).

## Switch-off identity

- `R11U677_OFF=1` on the verified binary against the pristine binary, byte for byte:
  466 / 466 (every case of both pass directories and the 9 held-out cells, both modes).
- `R11V677_REBUILTBYNAME_OFF=1` and `R11V677_OFF=1` against the implementer's binary:
  932 / 932.
- The implementer's binary with `R11U677_OFF=1` and with all seven law switches,
  against pristine: 408 / 408.

## Gate prediction (written before the gate)

- probe: regressions=0, conversions=0; only-fresh = 179 (73 implementer, 106 verifier).
- surelog: conversions=6: PortRepeatedEmpty, ParamTypespec and WildcardConcatExtend, both
  modes; no other mover.
- uhdm2rtlil: conversions=0. param_packed_2d_elem_select_int_typespec moves content
  toward golden (§ untypedMultiDimRanges677) and stays open.
- svtests: no mover. No sv-tests source has an empty or repeated slot in a non-ANSI
  module header (header scan through fence.py); the parameter laws may move content
  only.

## Residues by cause

| cause | cells |
|---|---|
| child of a `.*` list: golden's nameless port at the `.*` token | e19 |
| port before the slot an interface or a concatenation (abstained) | e21, held p04 |
| `.x()` explicit empty port | e20 |
| instance-array port with a concatenation actual | held p02 |
| a reading `assign` off a based referent binds an unlocated logic_typespec | T r2, r9 (+ implementer's 9) |
| sized decimal referent | T u3, r3, K k2 (+ implementer's 3) |
| nested cast: package constant's typespec | K k6 |
| package constant / import ref_typespec (every T cell's shared 25 lines) | T u*, r*, l9, q1 |
| generate-scope localparam not sized 32 | T g1 |
| based multi-dimensional default (unlocated logic_typespec) | W x23, x24, x27, x28 (+ implementer's 6) |
| wildcard octal literal, golden zero-fills | W x11, held w02 u3 |
| 2-state parameter type with a wildcard concatenation override | W x29, x30 |
| defparam (not the law's) | W x31 |

No LRM question is decided against golden here, except w01's fold (golden 0, LRM 86;
the base and ours write 86).

## § untypedMultiDimRanges677 against pass 671's pass 671's implicitParamTsFirstDim671

Read side by side (this patch's makeParamTs against r11u671.verified.patch, both in
`src/ParamEmit.cpp` makeParamTs):

- Span: both set the untyped parameter's int_typespec location to the FIRST `[..]` when
  there is more than one packed dimension and no signing keyword (a signing keyword keeps
  the span at the keyword in both). The predicate is the same: `imp.dimensions.size() > 1`
  in the no-signing branch.
- Ranges: both write one range per written packed dimension, in written order. Each
  range is located at its own `[..]`, parented to the int_typespec, and has bounds from
  the element type's fixed range through the same `mkB` (a named bound stays a ref, a
  literal folds to UINT). Both also do this under a signing keyword. 677 rebuilds the
  first range inside its loop; 671 keeps the base's first range and appends the rest. 677
  checks `PackedArrayType` before the loop, 671 inside it (`hasFixedRange` besides). For a
  packed multi-dimensional untyped parameter these are the same objects.
- On golden: this pass's verified binary, run on 671's own cases (extracted from its
  patch), reads its 7 gate cases (i02, i11, i19, i20, i21, i23, i24) STRICT_EQUAL in both
  modes. Its 17 residues stay open. In i01, i04 (signed) and i18 (symbolic) the only diff
  left is golden's unlocated `logic_typespec` of the default's constant, 671's own named
  abstention, the same cause as w01/w33 here. The W cells w05 (symbolic), w06 (package),
  w09 (two), w32 (three) and w11 (one: neither law fires) are all inside 671's predicate,
  with the same reading. No form is covered by one law and not the other.

Ownership: 671 lands first and owns the site. At the rebase the master drops both
hunks of § untypedMultiDimRanges677 rather than guard them:

1. the span hunk `// § untypedMultiDimRanges677 -- spanning the FIRST dimension only`
   (the `if (imp.dimensions.size() > 1 && lawOn(677, "R11U677_MULTIDIMRANGES_OFF")) tr =
   imp.dimensions[0]->sourceRange();` inside the `else if (!imp.dimensions.empty())` of
   the location block). 671's `else if (firstDim671)` does it.
2. the range hunk `// § untypedMultiDimRanges677 (r11u677, R11U677_MULTIDIMRANGES_OFF)
   -- an untyped parameter with two or more packed dimensions ...` (`md677`, `nDim677`,
   `ct677`, the `for (size_t k677 ...)` loop around the base's first-range code and the
   `if (k677 + 1 < nDim677)` element step). Kept beside 671's loop, it writes every
   range and 671 appends ranges 2..n again: the range list written twice.

With both dropped, the law has no site: its CLAUSES lines (r11u677repro: w09/w11, w33/w01,
w28/w31; v11u677repro: x13/x14, x36/x37) go, and the LAW files of its cases (r11u677repro
W w05, w06, w09, w32, ...; v11u677repro W x13, x14, x18, x26, x36, x37) name
`implicitParamTsFirstDim671` instead. A stand-down guard (`!lawOn(671, ...)`) would also
work, but it is dead code once 671 is in: the predicates are identical.

WildcardConcatExtend on this base needs both § untypedMultiDimRanges677 and
§ wildConcatOvImage677: with `R11U677_MULTIDIMRANGES_OFF=1` or
`R11U677_WILDCONCATOV_OFF=1` the row reads NOT_EQUAL in both modes, and with neither
switch STRICT_EQUAL. With 671 in the tree its ranges come from 671's law (same objects),
so only § wildConcatOvImage677 is needed for the conversion. That is a reading of the two
sites, not a run: 671's binary was not built here.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`): exit 0

- probe: EQUAL=47979 NOT_EQUAL=623 SLANG_FAIL=1 STRICT_NOTEQUAL=2314;
  regressions=0 conversions=0 changes=0 only-fresh=179 (as predicted).
- surelog: regressions=0 conversions=6: ParamTypespec, PortRepeatedEmpty,
  WildcardConcatExtend, default and testflags, CMP_NOTEQUAL -> CMP_EQUAL (as predicted).
- uhdm2rtlil: regressions=0 conversions=0 changes=0 (as predicted).
- sv-tests: BOTH_REJECT=330 DIFFERENT=168 EQUAL=1791 SLANG_ONLY=1 SURELOG_CRASH=7
  SURELOG_ONLY=48 TIMEOUT=1; regressions=0 conversions=0 changes=0 (as predicted).

Suite rows, switch-off identity: 14 Surelog rows (a spread sample), the pristine binary
against the verified binary with `R11U677_OFF=1`, both run in this worktree: 14 / 14
byte-identical.

uhdm2rtlil param_packed_2d_elem_select_int_typespec: this pass moves it toward golden
through § untypedMultiDimRanges677 (span of the first dimension and the second range),
the objects pass 671's pass 671's implicitParamTsFirstDim671 writes. Together, once 671 is in and
the 677 hunks are dropped (above), the row is 671's: none of this pass's other laws
reads it.

## Content scan (gate against control/46fcbb4ef)

55510 pairs differ in bytes: 55118 STRICT_EQUAL, 4 RAW_STRICT_EQUAL (Tnoc both modes,
sv-tests tnoc, one probe canon case), 179 ONLY_SWEEP (this pass's new probe cases),
207 NOT_EQUAL and 2 STRICT_NOTEQUAL.

- 6 NOT_EQUAL are the gate's conversions (ParamTypespec, PortRepeatedEmpty,
  WildcardConcatExtend, both modes).
- 2 NOT_EQUAL are the open row this pass moves: uhdm2rtlil
  param_packed_2d_elem_select_int_typespec, both modes. Toward golden: key distance
  9 -> 6, no key above golden's and the base's (object audit on golden, base and
  verified).
- Everything else is the checkout path in a `__FILE__` string (or ApbSlave's column).
  The pristine binary and the verified binary were rerun on each row's own command line
  in this worktree and compared with `uhdm-strictcmp --canon-fullname 2`. Results:
  36 / 36 ibex and prim_lfsr_perm rows, 9 / 9 Surelog UVM-family and ApbSlave rows
  (Tnoc: RAW_STRICT_EQUAL in the scan, not rerun), and a spread sample of 16 of the 156
  sv-tests rows (every tenth; all UVM-family: chapter-16, chapter-18, generated uvm_*,
  testbenches), all STRICT_EQUAL. The pass does not touch them.
- uhdm2rtlil rows whose bytes moved while the verdict stayed not equal (where a
  downstream verdict could move): param_packed_2d_elem_select_int_typespec only.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 675 with pass 676 applied
(the two passes share one landing gate), landing binary against the
landing binary of pass 676: 9 held-out cells (`landing/`) and the
first pair of every clause table, 25 cells, both modes. Every run
exits 0 and no cell is further from golden. In each mode 17 convert
to STRICT_EQUAL, 1 stays equal and 7 stay open. No cell holds fewer
of golden's objects than the base, none a new object without a
parent that golden does not have the same way; reached objects
beyond golden over all cells 174 to 65. One key stands above
golden's and the base's count, in the default mode of the pair of
§ pkgRefUntypedBasedRange677 (a parameter reading a package
parameter given by a sized based literal): the unlocated, parentless
constant, golden 3, base 2, ours 4. The law adds golden's two range
bounds; the one beyond golden is the base's own (the verifier's
audit of the T cells names it), and both cells read STRICT_EQUAL
with a dump equal to golden's line by line.

### The landing gate

Full gate on the landing binary of passes 676 and 677 together (one
gate for the two passes), exit 0, regressions=0 on all five stages.
Of this pass: Surelog 6 conversions (ParamTypespec,
PortRepeatedEmpty and WildcardConcatExtend in both modes).
uhdm2rtlil: no row converts; the open row
param_packed_2d_elem_select_int_typespec moves toward golden in
both modes (the ranges of an untyped parameter of two packed
dimensions) and its downstream verdict goes from DIVERGENT to
IDENTICAL. sv-tests: no row changed. Probe: 179 new cases, all
equal; no older case moved. Content scan against the control sweep:
the converted rows and that one open row.
