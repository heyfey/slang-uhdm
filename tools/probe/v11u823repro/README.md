# Pass 823 (verifier): the class `$bits` fold and the unsized binary respell

Base: the pushed head d1744b020b (passes 818 and 819 in it); the
implementer's patch moved onto it with `git apply -3`.  Matrix slang v12.3,
Surelog and UHDM v2.3.  Direction everywhere: `g` / LHS = Surelog, `p` = the
base binary, `n` = the verified binary.  Both views (allModules / the
elaborated topModules copy) and both modes (`-sv`, `-sv -elabuhdm`; ours
`--single-unit`, `--single-unit --elabuhdm`; the two item-1 runs also
without `--single-unit`).

## Verdicts

| law | verdict |
|---|---|
| clsBitsKwPackedDims823 (R11U823_CLSBITSDIMS_OFF) | ACCEPT-WITH-FIX: the abstention widened to every unqualified bound name a scope enclosing the class declares (§ clsBitsEnclosingName823v) |
| unszBinOneElabRespell823 (R11U823_UNSZBINONE_OFF) | ACCEPT-WITH-FIX: seven fixes (below); one of them (§ unszBinWideMask823v) extends the mask to 64 bits |

Constants, sizes, texts or objects the verified binary writes that golden
holds otherwise where the base had them right: 0, over 703 cells in both
modes and the 3203 neighbour cases.  The implementer's binary had several
(fields the base had right and the law moved away): the package-reference
copy u22 and its grid (size 32 -> 1), a defparam'd instance (value 1 -> the
mask), the interface port view (`32'b01` -> UINT:1), a `'b1_` default and a
zero at a two-dimension target, each fixed below.

## The fixes (all inside law 2's predicate or law 1's abstention; `R11V823_OFF=1` gives the implementer's bytes)

| law | switch | what | pair or residue (cases/) |
|---|---|---|---|
| § unszBinTokenText823v | R11V823_TOKTEXT_OFF | the token is the WRITTEN single digit: `'b1_`, `'B1_`, `'b1__` are ordinary unsized literals (golden the mask), `'b0_` takes the width respell `w'b0`; `'b 1` with a space is the token (golden `1'b1`) | T/t_b1 against T/t_b1u; T/t_b0 against T/t_b0u |
| § unszBinRefInitKeeps823v | R11V823_REFINIT_OFF | a single digit whose written initializer is a reference (`localparam int Q = pk::P`) keeps the base's bytes: the token and `'sb1` cannot be told apart there (golden `32'b1` for `'b1`, 4294967295 for `'sb1`; the implementer wrote `1'b1` size 1 for both) | R/r_pkref_b1, R/r_pkref_sb1, r11u823repro U/u22 |
| § unszBinDefparamKeeps823v | R11V823_DEFPARAM_OFF | an instance a defparam sets keeps the base's bytes (golden the defparam's value: UINT:1, SCAL:1; the implementer wrote the default's mask or token) | D/d_def1_b01, D/d_def_b1 |
| § unszBinMultiDimZero823v | R11V823_MULTIDIM_OFF | a zero (`'sb0`, `'b0_`) at a target of more than one packed dimension keeps the base's bytes (golden the written `'sb0` at size 8; the implementer wrote `8'b0`) | M/m_l2x4_sb0, M/m_sarr_sb0 (boundary M/m_l8_sb0 `8'b0`) |
| § unszBinPortViewKeeps823v | R11V823_PORTVIEW_OFF | the mask in an interface port view keeps the base's bytes: a later step re-values a UINT constant there (golden 4294967295, implementer UINT:1, base `32'b01`) | V/v_ifc_b01, V/v_ifc1_b01 |
| § unszBinPkgCopyWidth823v | R11V823_PKGCOPY_OFF | a module's copy of a PACKAGE parameter respells the token at the target's width: `32'b1`, `8'b0`, `32'b1` for `'B1` (golden on every cell of the grid; base INT:-1 or `1'b<d>`, implementer `1'b<d>` size 1) | P/p_imp_int_b1 against P/t_int_b1 |
| § unszBinWideMask823v | R11V823_WIDEMASK_OFF | the mask of a value-1 literal without `s` holds to 64 bits (33: 8589934591, 48, 63, 64: 2^64-1, longint, time); above 32 bits an `s` literal and a single digit keep the base's bytes, above 64 every literal (golden a BIN of ones) | W/w31_b01, W/w33_b01, W/w64_b01 against W/w65_b01; W/w33_sb1, W/w33_sb0 |
| § clsBitsEnclosingName823v | R11V823_ENCLBOUND_OFF | law 1 abstains for every UNQUALIFIED bound name declared in a scope enclosing the class (the enclosing module's parameter, the class's own package, a `$unit` localparam or enum member): Surelog ERR:UH0700 there, golden has no constant; the implementer wrote the counted width | B/b_modW, B/b_pkgcls, B/b_unit, B/b_enum; counted: B/b_imp, B/b_imp2, B/b_expimp (import), B/b_qual (`pk::W`) |

Each switch alone isolates its cells (grid of 620 cells, both modes): WIDEMASK
10, TOKTEXT 18, REFINIT 5, DEFPARAM 9, MULTIDIM 11, PORTVIEW 5, PKGCOPY 34,
ENCLBOUND 8 cells, no other cell moves.

## Item 1: the merge (v1 = the verified binary; rebased = the implementer's)

- 17 targets, 41 own cases, 17 residue cells, 4 modes (with and without
  `--single-unit`): 300 lines; every exit status 0 (our binary, uhdm-dump,
  both comparators); `R11U823_OFF=1` = the base's bytes on 300 of 300;
  `R11U823_CLSBITSDIMS_OFF=1` alone leaves exactly law 2's cells moved
  (U cells, o, p) and `R11U823_UNSZBINONE_OFF=1` alone exactly law 1's (C
  cells, cb02, vq02).
- Conversions reproduced: cb02, vq02, r10earl_repro o and p STRICT_EQUAL in
  all four modes; the 41 own cases STRICT_EQUAL; the other 13 of the 17 keep
  the base's bytes.  Verdicts on v1 = verdicts on rebased on all 300 lines;
  bytes differ only on U/u22 (now the base's, § unszBinRefInitKeeps823v).
- Identity over all 703 cells of the item-1 set and the grids: `R11U823_OFF=1`
  = base bytes (702 SAME, d_b_1 rejected by slang in both), `R11V823_OFF=1` =
  the implementer's bytes (702 SAME).

## Item 2: law 2 (grid/gen2.py, gen3.py, gen4.py: 559 cells; elaborated param_assign constants)

Parse view (allModules): untouched everywhere (0 entries moved by the law).
Elaborated copies, parse mode (elab mode the same): 342 constants moved to
golden, 0 base-right-to-wrong, 1 partial move (x_chain1, below), 144 left as
the base wrote them (named below).  The verified binary's dumps differ from
the base's only in vpiDecompile / vpiSize / the value / vpiConstType lines
(0 added or deleted dump lines: no object added).

Digits, base, sign letter at `int` (golden / base / verified):

| literal | golden | base | n |
|---|---|---|---|
| `'b0` `'B0` `'b 0` | 1'b0 s1 | = | = |
| `'b1` `'B1` `'b 1` `'B 1` | 1'b1 s1 | INT:-1 s32 | golden |
| `'b00` `'b000` `'b10` `'b11` `'b1000` `'b1_0` `'b0_0` | 32'b<d> | = | = |
| `'b01` `'b0001` `'b0_1` `'b0_0_1` `'b 01` `'B01` `'SB01` 32-digit `0..01` | 4294967295 UINT s32 | 32'b<d> | golden |
| `'b1_` `'b1__` `'B1_` | 4294967295 | INT:-1 | golden (TOKTEXT) |
| `'b0_` | 32'b0 | 1'b0 | golden (TOKTEXT) |
| `'bx` `'bz` `'bx1` `'b0z1` | raw, s-1 / 32'b0z1 | = | = |
| `'b1x` `'b01x` | 4294967295 (law 427) | = | = |
| `'h1` `'h01` `'H1` `'sh1` | 32'h<d> | = | = |
| `'o1` `'o01` `'so1` | 1 UINT | = | = |
| `'d1` `'sd1` | 1 INT | = | = |
| `'sb1` `'Sb1` `'sB1` `'sb 1` `'sb1_` `'sb01` | 4294967295 | INT:-1 / 32'b01 | golden |
| `'sb0` `'Sb0` | 32'b0 s32 | 1'b0 | golden |
| `'sb00` `'sb10` `'sb11` | 32'b<d> | = | = |

Surroundings at `int`: `('b1)`, `(('b01))`, `('sb1)`, a macro of `'b1`,
`'b01`, `'sb1`, `1 ? 'b01 : 'b0`, a default `Q` whose own default is
`'b01` or `'sb1`: golden on n.  `'b1 + 0`, `-'b1`, `int'('b1)`,
`int'('b01)`: golden on base and n.  `~'b1` (golden UINT:0, ours
4294967294) and `{'b01}` (golden the mask, ours a 32-digit BIN): residues of
other folds, unchanged.  `P = Q` with `Q = 'b1` (x_chain1): golden `1'b1`
size 1 at P; n writes `1'b1`, BIN:1, type 3 (golden's) with the base's size
32: a partial move toward golden, P's copy takes its size elsewhere.

Targets (`'b1` / `'b01` / `'sb1` / `'sb0` / `'b0`), golden on n unless named:
int, int signed, int unsigned, integer, integer unsigned, shortint,
shortint unsigned, byte, byte unsigned, bit, logic, reg, logic [7:0],
logic signed [7:0], logic [0:7], logic [15:0], bit [30:0], a typedef of
logic [11:0], a packed struct of 8 and 4 bits, a type parameter
`logic [5:0]`, an enum through a cast (no change).  The mask at width 1
(bit / logic / reg: UINT:1 s1), 8 (255), 16 (65535), 31 (2147483647), 32,
33, 48, 63, 64.  Named residues: implicit-type `[31:0]`, `[32:0]`,
`signed [7:0]` and untyped parameters (golden the same respell, another
code path: base bytes), a multi-dimension target's token (golden the raw
`'b1` without a size; base bytes, unchanged by the law), `'sb1` above 32
bits (golden 4294967295 at size w), `'sb0` above 32 bits (golden `w'b0`
at size 32), above 64 bits (golden a BIN of ones with a size prefix).

Declarations: ANSI header and body parameter, body and header localparam,
an interface (top and instance), a program, a class parameter and
localparam (another site, unchanged), a package parameter (package views
unchanged, module copies golden with PKGCOPY), a sub-instance, two
instances, a generate-if, a generate-for of three, an instance array, a
mixed header: golden on n.

Written literal against value (item (b)): two instances one overriding with
`'b1`, `1`, `'sb1`, `'b01` (the overriding instance is another site, base
bytes; the plain one golden), a positional override, an instance array
override, a generate-for instance `#(.P(i))`, an interface instance with a
modport reader (port view: PORTVIEW keeps the base), a defparam with `'b1`
and `1` (DEFPARAM keeps the base).

## Item 3: law 1 (grid/gen1.py, 54 cells + gen4.py B 8 cells)

Type forms counted, golden on n: `bit`/`logic`/`reg [7:0]`, `logic [1:0][3:0]`,
`logic [1:0][1:0][1:0]`, `logic [6:0][2:0]`, `logic [0:7]`, `logic [15:8]`,
`logic [-1:-8]`, `logic [8-1:0]`, `logic [2+3:0]`, `logic [(7):0]`,
`logic [$bits(byte)-1:0]`, `logic [pk::W-1:0]`, a name through an import.
Kept 1 by golden and by n: `bit signed`, `reg signed`, `logic unsigned`,
`logic`, `bit`, `int`, `byte`, `integer`, `int unsigned`.  Residues of
another construct (golden folds, base and n write no constant): a typedef
name, a struct, an enum, a class property initializer `int v = $bits(...)`.
Places, golden on n: alone, `+ 1`, `2 *`, twice in one default, a
conditional, parenthesized, a typed localparam, a class `parameter`, a
parameter port (first and second), a localparam read by another; the class
in a package, a module, an interface, nested in a class, a derived class
reading the base's parameter, a parameterized base specialized in the
extends clause, a class with an object in the module.  A specialization
actual `C #($bits(logic [5:0]))`, a member's range, a method body, a module
parameter, a module localparam, a module function: the base's bytes (the
law silent), golden on both.  y01 (the master's): 6 constants to golden in
each view, 0 away, 1 residue (a class member's range folds from slang's
value).

## Item 4: LAW files and neighbours

The four older LAW files name the new laws on a line of their own; the law
index lists cb02 and vq02 under clsBitsKwPackedDims823 and o, p under
unszBinOneElabRespell823; `law_index.py --check` passes after this README.
Neighbours, byte for byte, base against v1, both modes: 3203 probe cases
(every case with an unsized binary literal or a `$bits(bit/logic/reg` call,
and the whole directories of passes 130, 410, 424, 427, 432, 459, 690, 742,
755, 804, 815, 819 and r10earl): 3161 identical with exit 0, 4 rejected by
slang in both, 38 moved: 29 of r11u823repro, the four targets, and five
tools/probe residue cells of older passes, all toward golden
(r11u459repro UD/ud08, v11u459repro VA/va01 and VA/va06, v11u623repro
L/l_bu now STRICT_EQUAL; r11u407repro BK/bk04 one constant to golden).

## Item 5: dropped cases and the nine causes

- ew03 (pass 819 now in the base): still open on base and n with the same
  bytes; first difference the elaborated `R = (B|C)` of enum members
  `(1<<16)`, `(1<<17)`: golden `81'b0..0110..0` size 81, ours 196608 UINT
  size 64 (the shift size has to reach the OR through the enum members).
- vm05: Surelog bug, not a defparam one: `#(.A(20))` gives the same
  (tools/probe/v11u823repro/cases/S/v2: golden B = 21, LRM 6.20.2 converts
  the override to `logic [3:0]`, A = 4, B = 5; `defparam u.A = 4` v3
  STRICT_EQUAL).
- a26: Surelog bug, minimal source S/a5 `localparam int W = $bits(~a);` with
  `logic [7:0] a`: golden 0; IEEE 1800-2017 11.6.1 (the operand of `~` keeps
  a's width) and 20.6.2 give 8; `x[$bits(~a)]` reads equal (S/a1),
  `x[$bits(a[$bits(-a)-1:0])]` folds to 2 as well (S/a4), S/a2 is a26 and
  S/a3 the control `a[$bits(a)-1:0]` (golden 8).
- T, X1, X2, X3, W, N, V, L, U: the base's bytes on v1 in every mode
  (item 1, pn=SAME on all their cells).

## Item 6: suite rows

Rows whose sources hold an unsized binary parameter default or a `$bits` of
a keyword type: Surelog number_test_4 (`int foo = 'b0`), number_test_5
(`'b 0`), wav-lpddr ddr_rx (`parameter [0:0] SYNC = 'b0`, implicit type),
the same two number tests in uhdm2rtlil and sv-tests, uhdm2rtlil
bits_of_anonymous_packed_type (module scope, not law 1's site).  None of
them takes a new value (the token `'b0` keeps `1'b0`).  Read from the gate
and the content scan.

## Gate (stages probe, surelog, uhdm2rtlil, svtests; binary verified.bin)

Prediction (written before the gate): probe CONVERSION r10earl_repro/o,
r10earl_repro/p, r11u424repro/cases/CB/cb02, v11u424repro/cases/VQ/vq02;
fresh EQUAL: the 41 cases of r11u823repro and the 80 of v11u823repro;
no REGRESSION, no CHANGE; surelog, uhdm2rtlil, svtests: no mover (the three
recorded SLANG_CRASH rows of uhdm2rtlil unchanged).

Result (exit 0; golden cache 8272 of 8277 runs served):

- probe: `regressions=0 conversions=4 changes=0 only-fresh=121
  only-committed=0`; CONVERSION r10earl_repro/o, r10earl_repro/p,
  r11u424repro/cases/CB/cb02, v11u424repro/cases/VQ/vq02 (NOT_EQUAL ->
  EQUAL); the 121 fresh rows (41 + 80) EQUAL.
- surelog: `regressions=0 conversions=0 changes=0` (Earlgrey_f49474bc ran,
  no SLANG_CRASH).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`; SLANG_CRASH 3, the
  three recorded rows.
- svtests: `regressions=0 conversions=0 changes=0`; one TIMEOUT
  (uvm_tb_build_ss_tb, TIMEOUT in the baseline and the control too).

The movers are the predicted ones.

Content scan against the base's control sweep (scripts/content_scan.sh,
the strict comparator of the matrix): 72328 pairs with other bytes,
72201 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the known t07 probe case and the
sv-tests tnoc row), content moved 125: NOT_EQUAL the four conversions
(o, p, cb02, vq02) and ONLY_SWEEP the 121 new cases.  No suite row and no
other probe row moved; the three v11u730repro cases do not appear.

## Residues

1. x_chain1 (`P = Q`, `Q = 'b1`): golden size 1 at P's copy, n keeps the
   base's 32 (the other three fields golden's).
2. implicit-type and untyped parameters (t_impl32, t_impl33, t_impls8,
   t_untyped): golden applies the same respell, another code path.
3. above 32 bits with `s`, above 64 bits (W/w33_sb1, W/w33_sb0, W/w65_b01,
   u28, u32).
4. a token at a multi-dimension target (golden raw `'b1` without size),
   M/m_l2x4_b0u.
5. a reference initializer, a defparam'd instance, an interface port view,
   an override actual: the base's bytes (R, D, V cases; u36-u39).
6. law 1: a bound naming an enclosing scope's declaration (Surelog error,
   B cases); a typedef, struct or enum argument (another construct).

No Surelog bug beyond vm05 and a26 was found.  An independent verifier (this
pass) ran.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 820 landed (the merged
sources hold exactly the verifier's change; every other file equal to the
verifier's tree); the tree's build is the landing binary. Base binary:
that head's build.

- The pass's own 180 single-file cells (121 gate cases, the 4 converted
  targets and 55 residue cells), each in four views (parse and elaborated,
  with and without `--single-unit`). Gate cases and targets, every view:
  107 go from not equal to STRICT_EQUAL, 18 keep the base's bytes (equal
  before and after). Residue cells: 20 move in each view (one of them to
  STRICT_NOTEQUAL), none further from golden; the others keep the base's
  bytes. No run dies.
- 180 held-out cells of earlier landings and of this one, parse and
  elaborated view: 178 keep the base's bytes. `landing/z01` (`$bits` of
  keyword types with packed dimensions in class parameters of a package
  and a module) and `landing/z02` (unsized binary literals as defaults of
  typed parameters in a package, an interface and two instances) move
  toward golden and stay not equal (differing dump lines against golden:
  103 to 69 and 236 to 142 in the parse view, 207 to 173 and 611 to 462
  elaborated). Two older held-out cells have no golden in the elaborated
  view (Surelog v2.3 dies of a segmentation fault on them).
- By object keys: no cell-view holds a key above golden's count and the
  base's, and none loses a key golden holds.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0.

    probe       regressions=0 conversions=4 changes=0 only-fresh=121 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The four conversions are the pass's targets (`o` and `p` of r10earl_repro,
CB `cb02` of r11u424repro, VQ `vq02` of v11u424repro). The 121 fresh
cases are the pass's own (41 of the implementer, 80 of the verifier) and
read EQUAL. The three rows of uhdm2rtlil recorded as SLANG_CRASH read so,
unchanged.

The content scan against the sweep of the head before the pass: the four
converted cases and the 121 fresh ones. No row of a suite and no other
probe case moved.
