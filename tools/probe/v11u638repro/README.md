# v11u638: verifier of pass 638 (fold of a vector typedef's packed-array element and its port dims)

Base `972721929` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`, Surelog and
UHDM v1.96). The implementer worked on `0392a493e` (v1.95); its patch was applied on the base with
`git apply -3`. Verifier, slot E. Direction everywhere: `<` / LHS golden = Surelog v1.96, `>` / RHS ours.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § unitElemCloneRangeFolds638 | R11U638_ELEMCLONEFOLD_OFF | **ACCEPT-WITH-FIX** (§ unitElemCloneKeywordOnly638v, R11V638_CLONEKW_OFF) |
| § tdElemPortDimFolds638 | R11U638_TDPORTDIMFOLD_OFF | **ACCEPT** (four more named abstentions) |
| § unitVecArrayElabNetAnyDims638 | R11U638_ELABNETMULTIDIM_OFF | **ACCEPT** (the parent residue of the 1-dim form, named) |

## 1. Reproduced

- Target rows, uhdm2rtlil stage with `--filter packed_typedef_elem_leaf_width` on the implementer's
  rebuilt binary and on the verified binary: CONVERSION default and testflags, CMP_NOTEQUAL to
  CMP_EQUAL, `regressions=0`. The v1.96 goldens give the same verdicts the implementer measured on v1.95.
- The implementer's grid (52 cells, 41 under `tests/probe/r11u638repro`, 11 residues) on v1.96
  goldens, both modes: every one of the 41 STRICT_EQUAL on the patched binary in both modes; the 11
  residues read as the README says (c06, d05, d01, d07 nearer or changed, e11 STRICT_NOTEQUAL type,
  a4, b08, b16, c10, d08, e06 byte identical to the base).
- The two probe conversions the implementer did not predict (`tests/probe/v11u576repro/cases/TD/k2ifcport`,
  `TD/k2port`: `e_t [1:0][1:0]` ports over a $unit vector typedef) are § unitVecArrayElabNetAnyDims638's:
  only `R11U638_ELABNETMULTIDIM_OFF` changes their bytes (both modes). They are the law's rule (a 2-dim
  port over a $unit vector typedef binds the shared typedef), not a side effect.
- Switch-off identity: `R11U638_OFF=1`, and the three law switches set together, write the pristine
  binary's bytes on all 52 implementer cells in both modes (104 runs, 0 differ); repeated on the
  verified binary with `R11U638_OFF=1 R11V638_OFF=1` over the implementer's and the verifier's 142
  cells (284 runs): see section 6.

## 2. The break and the fix

`typedef T [1:0] U; ... U [1:0] x` (an element typedef written over another typedef with dims), port
or body variable: § unitElemCloneRangeFolds638 cleared `tfContext` for the recursive `makeTypespec`
of `U`, which then took the multi-dim arm itself (`!tfContext`) and minted a second `U` and a fresh
`T` clone with their ranges, ref_typespecs and constants: nine objects golden lacks
(`idnew golden base patched`: `logic_typespec 'U'`, `logic_typespec 'T' ^-`, two ranges, four
constants, two ref_typespecs; cells M/m10_aliasarr, M/m17_aliasarr_var, C/c20_aliasarr_wm1,
C/c24_aliasarr_var_wm1, both modes, the patched database 9 to 10 objects larger than the base's).
Golden's signal there is a `logic_var` typed `U` (a cause outside the pass), so the cells were
CMP_FAIL before and after: only the object reading showed the break.

Fix § unitElemCloneKeywordOnly638v (R11V638_CLONEKW_OFF), both sites (TypeEmit's per-use clone,
ModuleEmit's definition-net drain): the law fires only on an element typedef written with a keyword
vector type (`IntegerTypeSyntax`, `logic`/`bit`/`reg [..]`), as § tdElemMultiDimTs576's clone already
requires. The four cells are byte identical to the base on the verified binary. No implementer cell
moves (every implementer element typedef is a keyword vector).

## 3. Attack grid (held out: written before reading the implementer's cases)

`tools/probe/v11u638repro/cases/{P,C,M}` (52 cells) and `tests/probe/v11u638repro/cases/{P,C,M}`
(38 cells, STRICT_EQUAL both modes on the verified binary, base not equal). Default mode and
`--elabuhdm` read the same in every cell.

Axes:
- bound FORM (P): `2*N-1` (nested left), `N/2`, `N<<1`, `N%3`, `N**2-1`, `N>>1`, `8-N` (literal left),
  `N-32'd1` (sized literal), `$bits(TP)-1` (system call left), `f(N)-1` (user function left),
  `(N-1)` (parenthesized), `N>2?N-1:0` (conditional), `[N:-N]` (unary), `[N-1:M+1]` (low bound an
  expression), `[0:N-1]` (reversed), `N+M` (two parameters), `N=0` (negative value);
- the parameter: `int`, `int unsigned`, untyped, `logic [3:0]`, `bit [1:0]`, a header localparam,
  a $unit localparam, an imported and a package-qualified package parameter;
- the declaration: ANSI input / inout `wire` / output `var` port, non-ANSI child port, unpacked dim,
  packed plus unpacked, ANSI function argument, old-style task and function ports, interface port,
  program port, body variable, generate-block variable;
- the place: top, child once, twice with two overrides, instance array, child in a generate block,
  top and overridden child together, two ports with different bounds;
- the element typedef (C, M): $unit localparam, $unit `parameter`, macro, signed, reversed, `W+1`,
  `bit`, typedef of a typedef, typedef over a typedef with dims (U = `T [1:0]`), struct with a ranged
  member, enum with a base range, package (qualified and imported), interface, class and
  generate-block typedef, a procedural-block local, a struct member, a parameter's type;
- the dims (M): 1, 2, 3, 2 plus an unpacked dim; struct and enum elements; inout, output, child
  twice, generate child; other names (`word_t`, `bus_in`, `core`).

What every cell shares, and the cell that flips it: one file (not flipped: the gate's suite rows are
multi-file); a module named `top` (flipped: `dut_core`, `core`, `prg`, `ifc`); an output `o` read from
bit 0 (flipped: m14, p32 drive the typedef port as an output); `logic` (flipped: `bit` c12, m12,
p58); one top (flipped in p35/p57 by children; no multi-top cell: arrays03's multi-top rule is
the landed law's, not this pass's).

| cells | base | verified | reading |
|---|---|---|---|
| 38 (tests/probe/v11u638repro) | not equal | STRICT_EQUAL both modes | the laws work (29 P, 5 C, 4 M) |
| P p06, p16 | not equal | same bytes | golden folds at the INNER left operand (INT); ours a pre-existing whole-bound UINT fold; abstention |
| P p47 | not equal | same bytes | `f(N)-1`: golden INT at the call's span; abstention (no reduced value) |
| P p25, p27 | not equal | same bytes | old-style task/function port: golden INT at the left operand, ours UINT whole bound (pre-existing); law does not reach it |
| P p26 | not equal | same bytes | ANSI function argument: golden keeps the operation, ours folds (pre-existing) |
| P p05, p23, p24, p28, p42 | not equal | same bytes | other shapes (unary bound, unpacked dims, package typedef, program) |
| P p31, p32, p33, p45 | not equal | nearer | the fold lands where golden's is; left: `wire` net type (p31), output var (p32), interface extra typespec (p33, as e11), module-typedef non-ANSI extra net typespec, also folded now, count unchanged (p45, as e06) |
| C c14, M m06, m07, m13 | not equal | nearer | left: the definition clone's vpiInstance (as c06/d05), `wire` net type |
| M m09, C c22 | not equal | fewer duplicates | a typedef of a typedef: golden's signal is a var (another cause) |
| C m10, m17, c20, c24 | not equal | same bytes | the break of section 2, fixed |
| the rest | equal or not | same bytes | the laws do not reach them |

Object identity: on the verified binary no cell of either grid has more objects than the base, in
either mode. `idnew golden base verified` prints two kinds of key and nothing else:
- `constant '' <line> ^range ''` where an operation was: the operation is gone from the database
  (not left unreachable); the cells hold a pre-existing extra copy of the typespec (the base already
  writes more copies than golden, a5: six against three), whose bound now folds as golden's does;
- `logic_typespec 'T' ^logic_net 'x'`: see section 4.

## 4. The shared typedef's vpiParent (the master's question 1)

The implementer's README says the shared `T` "takes the net as its vpiParent, exactly as in the
1-dim form". Golden's `T` has the DESIGN as parent in every cell (2-dim d02, 3-dim m01, 1-dim). The
1-dim form on the base already writes the net (`typedef logic [3:0] T; ... input T [1:0] x`:
STRICT_EQUAL, `strictcmp.parent --parent 2` `parent=4`), by the landed reparent rule at the net's
ref_typespec (ModuleEmit, "single-top designs still re-parent at the last using net
(DotMultirange)"). § unitVecArrayElabNetAnyDims638 sends the N-dim net through the same collapse, so
it inherits that parent: the base's 2-dim database had `T ^design` (but the wrong typespec), the
patched one `T ^net`. A residue of the landed rule, read only with `--parent` (the gate does not
compare parents), named in CLAUSES; its boundary (DotMultirange against these cells) belongs to the
reparent rule, not to this pass.

## 5. Clauses

`tools/probe/r11u638repro/CLAUSES` (the implementer's, kept) and `tools/probe/v11u638repro/CLAUSES`
(the fix's abstention and the clauses this grid adds). § tdElemPortDimFolds638's condition, restated
as a property of the source: the typespec of an ELABORATED module port (a top's, a child instance's,
an instance-array element's, a generate child's, an overridden child's) folds a binary bound at the
left operand's span in reduceExpr's type (`-` `*` `/` `%` `**` INT; `+` `<<` `>>` UINT); the
definition port of an instantiated module and a body variable keep the operation (pairs b03/e04,
b03/e03). Coverage of the fold over the cells where golden folds a typedef-element port bound:
the law reproduces it in 29 of my 35 (abstentions p06, p16, p47, p25, p27; interface port p33
nearer) plus the implementer's.

## 6. Movers, predicted before the gate

- uhdm2rtlil: packed_typedef_elem_leaf_width default and testflags, CONVERSION to CMP_EQUAL.
- probe: v11u576repro TD/k2ifcport and TD/k2port, STRICT_NOTEQUAL type to EQUAL (§
  unitVecArrayElabNetAnyDims638); the 41 + 38 new cases only-fresh, EQUAL.
- surelog: none. sv-tests: none predicted (a typedef-element port with a parameter bound is rare
  there); the content scan reads every moved row.

Gate and content scan results: section 7.

## 7. Gate and content scan (verified binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen verified binary: exit 0.

    probe      regressions=0 conversions=2 changes=0 only-fresh=79 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0
    CONVERSION v11u576repro/cases/TD/k2ifcport STRICT_NOTEQUAL differ:type(1) -> EQUAL
    CONVERSION v11u576repro/cases/TD/k2port STRICT_NOTEQUAL differ:type(1) -> EQUAL
    CONVERSION packed_typedef_elem_leaf_width default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION packed_typedef_elem_leaf_width testflags CMP_NOTEQUAL -> CMP_EQUAL

The movers are the predicted ones, no other (79 only-fresh = the 41 + 38 new cases, all EQUAL).

Content scan (`scripts/content_scan.sh` against the base's control sweep): 284 pairs moved in
content; 79 are the new cases (ONLY_SWEEP), 2 the probe conversions, 2 the target row; ApbSlave
(`col`, both modes) and Tnoc (RAW_STRICT_EQUAL) are the known noise of a worktree scan; the other
199 read NOT_EQUAL at the checkout path (ibex rows and prim_lfsr_perm both modes, the surelog UVM
rows SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, 157 sv-tests UVM and constraint rows). Each was run
again with the PRISTINE binary in this worktree on its own command line and compared with the gate's
database under `uhdm-strictcmp --canon-fullname 2`: every suite row (45) and a spread sample of 26
sv-tests rows read STRICT_EQUAL; only packed_typedef_elem_leaf_width (both modes) differs. So the
pass moves no open row, and no uhdm2rtlil row's bytes move while its verdict stays not equal (no
downstream verdict can move except the target's).

## Landing check (master, land-change 1a)

26 cells under `landing/`, default and elaborated mode, on the
landing binary against goldens of Surelog v1.96, read by verdict, by
`idnew.py golden base patched` and by the list of all objects. The
cells combine axes the grid varied one at a time and add forms it
did not hold: a grandchild whose bound comes through two overrides
(h01), two element typedefs in one port list (h02), the typedef used
by the top and its child (h03), a `longint` and a `byte` parameter
(h04, h23), an override by `defparam` (h05), a for-generate whose
override depends on the genvar (h06), an array port beside a plain
port of the typedef (h07), a signed and a `reg` typedef (h08, h19),
two parameters on two dims (h09), three dims (h10), a slice as the
actual (h11), a port and a body variable of the same shape (h12), a
parameter without a default (h13), a header localparam derived from
a parameter (h14), one parameter in the typedef and in the bound
(h15), an inout (h16), two instances with the same override (h17),
an override by the parent's parameter (h18), a function argument of
the same shape as the port (h20), two ports in one declaration
(h21), an `always_comb` reader (h22), an output array in a child
instantiated twice (h24), a body variable in a child instantiated
twice (h25), a 2-dim body variable in a generate block (h26).

Result, both modes alike: 21 cells convert from CMP_FAIL to
STRICT_EQUAL; h10 (a bare parameter bound `[N:0]` beside the binary
one: the named abstention), h16 (inout) and h20 (the function
argument) stay not equal and move toward golden (objects beyond
golden 22 to 2, 4 to 1, 5 to 2 in default mode); h26 stays at the
base's bytes; h25 is equal before and after. No cell is right before
and wrong after, and no count of objects beyond golden or of
golden's objects missing rises.

idnew prints one key, in h09 and h10 (both modes): the shared `T`
with the net as its parent, where golden's `T` has the design. That
is the residue the verifier named: the base writes the same key in
the one-dim form (b03_unit_lit on the base and on the landing binary:
`logic_typespec 'T' ^logic_net 'x'` against golden's `^design`), the
gate does not compare parents, and the boundary belongs to the landed
reparent rule. No operation a folded constant replaced is left in
any database.

Clause pairs rerun on the landing binary, sources diffed: e01 / e02
(the typedef at file level or in the module), b03 / e03 (a port or a
body variable with the bound `N-1`), d02 / d06 (a file-level typedef
or a type parameter as the element of a 2-dim port): each reads as
its clause says.

### The landing gate

Full gate on the landing binary (Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4): exit 0, regressions=0 on five stages. uhdm2rtlil:
packed_typedef_elem_leaf_width converts in both modes; probe: 2
conversions (v11u576repro TD/k2ifcport, TD/k2port) and 79 new cases;
Surelog suite and sv-tests: no mover; downstream: no verdict moved.
The movers are the ones the verifier predicted.

Bytes against the control sweep of the base: the converted row in
both modes and its downstream database, nothing else in the Surelog
suite, uhdm2rtlil or the downstream stage. Content scan: 4 pairs
moved, the converted row in both modes and the two probe
conversions; no open row moved.
