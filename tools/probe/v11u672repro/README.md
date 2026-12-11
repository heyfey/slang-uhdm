# Pass 672, verifier (v11u672repro)

Base 74979d4c1 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's tree as it left it (its binary reproduced: same md5 as
its final binary), attacked with a held-out grid, one fix added.

## Verdict per law

| Law | Verdict | Fix |
|---|---|---|
| § methSelIsMemberSelect672 | ACCEPT | none; four gaps named (golden writes the same hier_path where the law abstains) |
| § pkgTdMultiDimWrapped672 | ACCEPT | none; gaps named (golden writes the same wrapper in most places the law abstains) |
| § bodyFormalLocalTypeUnbound672 | ACCEPT-WITH-FIX | § importedPkgTwinKeepsBinding672v (`R11V672_IMPORTEDTWIN_OFF`) |

### The fix: § importedPkgTwinKeepsBinding672v

src/TaskFuncEmit.cpp (helper `pkgImportedByInstance672v` and the guard
inside the law). When a MODULE, an INTERFACE or the COMPILATION UNIT
imports the package (any import item that names it: `import aa::*;`,
`import aa::f;`, `import aa::K;`, with or without a call), golden binds
the local type's ref of the package subroutine's definition-view object
to an implicit net of the importer named for the formal (`logic_net
work@top.a`, the same quirk as a module's own subroutine, implementer's
f09). The law wrote UNBOUND there: neither golden's net nor the base's
io_decl. The fix makes the law stand down in that object (the base's
io_decl stays; the net is not modelled, residue). The top-view object
stays unbound, as golden has it. A program's import does not count
(F/v30: golden unbound in both objects), nor a scoped reference without
an import (F/v28, F/v29). Measured which object golden binds: with the
guard on the top-view object the io_decl stood at the other place than
golden's net (dump diff 2 hunks); on the definition-view object it stands
at golden's net's place (F/v02 gn.diff: only the net and the one binding
line).

## The master's 12 cells (lc672), dump lines golden against ours

Default mode, then elaborated. `impl` = the implementer's binary, `ver` =
the verified binary. Every run exits 0; object audit (lcobjects): no FLAG
in any cell, both modes, both binaries.

| Cell | base d | impl d | ver d | base e | impl e | ver e |
|---|---|---|---|---|---|---|
| f01 | 208 | 196 | 196 | 486 | 486 | 486 |
| f02 | 88 | 82 | 82 | 14 | 14 | 14 |
| f03 | 16 | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL | = | = |
| f04 | 95 | 93 | 93 (other object, see below) | 179 | 179 | 179 |
| w01 | 291 | 26 | 26 | 387 | 288 | 288 |
| w02 | 126 | 6 | 6 | 178 | 58 | 58 |
| w03 | 570 | 521 | 521 | 827 | 872 | 872 |
| w04 | 168 | 119 | 119 | 224 | 175 | 175 |
| x01 | 107 | STRICT_EQUAL | STRICT_EQUAL | 206 | STRICT_EQUAL | STRICT_EQUAL |
| x02 | 77 | STRICT_EQUAL | STRICT_EQUAL | 146 | STRICT_EQUAL | STRICT_EQUAL |
| x03 | 149 | STRICT_EQUAL | STRICT_EQUAL | 420 | STRICT_EQUAL | STRICT_EQUAL |
| x04 | 48 | STRICT_EQUAL | STRICT_EQUAL | 84 | STRICT_EQUAL | STRICT_EQUAL |

- **x03**: the master's run read CMP_FAIL (68 lines) because its golden
  was stale: lc672/a0_d/x03's g.uhdm was built from an earlier text of
  the case (golden shows an unpacked `[4]` formal, 3:43; the case now
  holds `int v []`). With a fresh golden x03 converts in both modes
  (strict reads equal; the 14 default dump lines left are an
  array_typespec's parent and weaklyReferenced order, both in the base).
  Every other cell's golden equals a fresh one.
- **w03, elaborated**: nearer, not further. The law fires at ONE place
  only, the module variable `p::t [1:0][3:0] x` (trace: x, in both
  modes). Its wrapper block (nameless logic_typespec, Elem -> p::t,
  ranges 17:8 and 17:13) is byte-identical to golden's block for x.
  Golden writes the same nameless wrapper at seven more places: the
  package variable `qv` (5:3, twice), the function return and formal
  (7:22, twice), the class property `cv` (12:3), the struct member `m`
  (15:27); and the package typedef `u_t` carries its own ranges (6:16,
  6:21). The law does not fire at any of them (gaps). Objects: golden's
  objects the cell lacks 31 -> 23, objects beyond golden 42 -> 42, no
  key above golden and base. The dump-line rise (827 -> 872) is the
  line diff's alignment: the multiset distance of the dump lines falls
  (see M/v03 below for the same effect: 394 -> 353).
- **w01**: what is left is (1) the size of `'0` in a continuous
  assignment to the multi-dim variable (golden 2, the typedef's width;
  ours 48/16: another cause, in the base too) and (2) `v = '0`, a
  variable initializer (golden keeps the constant and the span 8:19-8:25
  on the elaborated packed_array_var; ours drops it: the implementer's
  l17 cause). **w02**: the same `'0` size, and the left bound
  `p::N-1` folded with golden's span 9:16-9:20 (ours 9:16-9:17); both in
  the base. The struct and enum typedefs (`p::s_t`, `p::e_t`) are not
  logic typespecs: the law abstains, no difference left there. **w04**:
  `p::t2 [1:0][3:0] b` (a typedef of a typedef) abstains; golden writes
  the wrapper AND an elaborated logic_var where ours writes a
  packed_array_var (gap, M/v27 against M/v28); the two-dimensional
  typedef `p::t3 [1:0][3:0] c` fires and is right; the `$unit` typedef
  `ut` is right in the base.
- **The abstention list**, golden read cell by cell (implementer's L
  grid, keys logic_typespec '' with ranges and an Elem ref):
  golden writes the SAME wrapper with an unpacked dimension (l04), in a
  generate-for (l07) and a generate-if (l16), in an interface (l12), on a
  port (l13, two), with `var` (l14, two), on a `wire` (l15), with a sized
  literal bound (l19), in an always_comb local (l20) and in a subroutine
  local (l21, two). The BIT typedef (l09) is the only one where golden
  writes another object (no nameless logic_typespec). So every
  abstention but the bit typedef is a gap of the law, not a boundary. In
  l13, l20 and l21 the base already writes the wrapper's shape with a
  location (STRICT or CMP difference in the location only).
- **f01**: the task (input, output and inout body formals read by local
  types) is right now; what is left is the TYPEDEF in a function body
  (`typedef logic [$bits(a)-1:0] l_t; l_t v;`): ours writes an
  unsupported_typespec and leaves `v` unbound where golden has the
  typedef and a logic_var (another cause). **f02**: the class methods
  and the `$unit` function are right; the interface and module functions
  are not this law's (golden binds an implicit net of the instance,
  `work@top.i.a`, `work@top.a`; base and ours bind the io_decl).
  **f03** converts by the law's one clause: the refs in the local TYPES
  (`$size(a)`, `$left(a)`, `$right(a)`, `$high(b)`) go unbound; the
  value read `int n = $bits(a)` is bound to the io_decl in golden and in
  the base (the law does not touch it: its site binds local-type refs
  only). So "a local's TYPE refers to it" is golden's boundary: F/v11
  (`reg [$bits(a)-1:0] v = $bits(a)`: type read unbound, initializer read
  bound) against F/v10 (initializer only). Statement reads are bound too
  (f01 `av = a`). **f04**: `import aa::*` in top. With the implementer's
  binary both package-function objects read unbound; golden binds the
  definition-view object to `logic_net work@top.a` (a net golden adds to
  top). The fix restores the base's io_decl in that object: 93 lines
  either way, but no binding neither golden nor the base has.

## Grid of the verifier (held out)

Cases equal in both modes: tests/probe/v11u672repro/cases (46).
Residues: tools/probe/v11u672repro/cases (49). F = body formal, X =
method select, M = multi-dim wrapper, LC = the master's cells.

### X: § methSelIsMemberSelect672

Axes: the method (built-in methods callable without an argument list:
`first`, `last`, `prev`, `next`, `num` of an enum; `num` of an
associative array; `sum` (reduction, no `with`); `min` (a locator that
returns a queue); `toupper`; `len`; `size` of a queue and of a dynamic
array; `name` in a package function; `index` in a `with`), the select
(bit, part, a nested select `q.size[q.size[0]]`), spacing (`q . size
[0]`), the place (module, package function, a module instantiated twice,
in an instance array and in a generate-for of three), the receiver
(name, member chain, element select, interface instance), a USER method,
a macro, and REAL members named like a method (a struct member `size`, a
class property `index`, an interface signal `len`).

- Converted in both modes: v04-v12, v14-v18, v20, v22, v25 (20 cells with
  the three controls). The law is not a list of methods: it fires on any
  system method call whose only argument is the receiver and whose name is
  followed by `[` in the text. Golden writes hier_path [ref_obj ..., select
  named for the method] for every method above.
- Real members (v01 struct `size`, v02 class `index`, v03 interface
  `len`): the law does not fire (slang binds a MemberAccess, not a call);
  base and verified are equal to golden.
- Gaps (golden writes the same hier_path, the law abstains, base bytes
  kept): v21 element-select receiver `a[0].q.size[0]` (also the
  implementer's c17), v23 interface receiver `i.q.size[0]`, v24 a user
  method `c.get[0]`, v13 a macro `` `SZ[0] ``. v19 (`q.size()[0]`):
  Surelog rejects it. Golden's boundary is the written text (a dotted
  name with a select and no parentheses), not the kind of method.

### M: § pkgTdMultiDimWrapped672

Axes: two instances plus an instance array (v01, v21), a chain of three
modules (v02, v22), a generate-for of three (v03, v23), parameter
overrides per instance (v19, v24), an unsized based literal bound (v04),
a typedef without packed dims (v05), an ascending typedef (v06), four
dims (v07, v25), `$clog2` in a bound (v08), a program (v09), a `reg`
typedef (v10), selects of the variable (v11), a parameter / localparam
of the type (v12, v13), a package variable (v14), procedural fills (v15,
v16), a typedef bound from a package localparam (v17, v26), a module
parameter bound (v18), a one-dim declaration beside it (v20), a typedef
of a typedef (v27 / v28).

- Every cell the law fires in moves nearer: no reached object beyond
  golden, golden's objects all present in default mode. Cells with a
  continuous `assign x = '0;` stay open on the `'0` size (golden writes
  the typedef element's width, another cause in the base); the same
  shapes with `always_comb x = '0;` convert (v21-v25, v28). M/v26 is
  left on the package typedef's own range (golden folds `W-1` to 1).
- M/v03 elaborated: dump lines 630 -> 675, but objects 221 -> 229 of
  golden's 229, golden's missing keys 8 -> 0, multiset distance of the
  dump lines 394 -> 353; uhdm-cmp's first difference is the `'0` size.
- Gaps (golden writes the same wrapper): v04 unsized based literal
  bound, v12/v13 a parameter's type, v14 a package variable, v27 a
  typedef of a typedef.

### F: § bodyFormalLocalTypeUnbound672

Axes: the formal's direction (input, output v05, ref v06) and type
(int v07, a packed struct v08), the reader (local type, cast v09,
initializer v10, type and initializer v11, nested begin v15, two formals
v17), the home (package, program v12, generate block v13, class in a
package v14, class in a module v21, imported class v23), the use
(scoped call v01, wildcard import v02, explicit import v03, import
without call v04, a child instantiated twice importing v19, a package
importing v20, an interface importing v22, a compilation-unit import
v24, an import of another member v26, a program importing v27 / v30), a
package parameter with the formal's name (v16), a header formal (v18).

- Right in default mode and unchanged elaborated: v01, v05, v06, v07,
  v11, v14, v17, v21, v23, v29.
- The break found and fixed: v02, v03, v04, v19, v22, v24, v25, v26 and
  the master's f04 (see the fix). After the fix these read the base's
  bytes in the importer's object and golden's in the other.
- Gaps: v12 (program home) and v13 (generate-block function): golden
  leaves the ref unbound, the law does not fire (home672 is package,
  class, `$unit`). v15: a local in a nested begin block, golden BINDS
  the io_decl and the base leaves it unbound (another cause). v09 (a
  `$bits(a)'(a)` cast) and v16 are other causes, untouched.

### What every cell shares (unvaried axes)

One file per cell; package `p` / `aa` declared before its user; no
`timescale`; no `default_nettype none` (the implicit importer net of the
fix's residue may depend on it: not measured); the formal named `a` in
most F cells (v16, v17 vary it); one package per cell except F/v20.

## Clause tables

The implementer's tools/probe/r11u672repro/CLAUSES (its c17 line says
now that golden writes the same hier_path there) and
tools/probe/v11u672repro/CLAUSES (the fix's boundaries, the gaps above).

## Switch-off identity

382 cells (every cell above and the implementer's, both modes):
`R11U672_OFF=1` on the verified binary writes the pristine binary's bytes
in all 382; `R11V672_OFF=1` writes the implementer's binary's bytes in
all 382. Per law on the implementer's grid: each `R11U672_<LAW>_OFF`
restores the base bytes on its own grid (ix, L, pf) in every cell.

## Prediction of the gate's movers (written before the gate)

- surelog: CONVERSION LogicTypespec default and testflags, PackFunc
  default (3); no regression.
- uhdm2rtlil: CONVERSION lrm_array_reduction_with default and testflags
  (2).
- probe: CONVERSION r11u290repro T t01, t08, t16, t25, t26 and
  v11u290repro VT vt01, vt02, vt08, vt17 (9: pass 290's
  `p::t [..][..] x` cases, which the base left NOT_EQUAL since the
  v1.96 golden wraps two-dim declarations; trace on t01 and vt01: the
  law fires on `x`, `xz`); only-fresh 109 (63 implementer + 46 verifier
  cases).
- svtests: no mover. Grep over the fenced list of sv-tests sources: no
  select on a parentheses-less method (`.size[`, `.index[`, ...), no
  scoped typedef with two packed dims, no package file with `$bits(` in
  a body-formal function.

## Gate and content scan

Gate on the frozen verified binary, `tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"`: exit 0. Every mover as predicted.

- probe: `regressions=0 conversions=9 changes=0 only-fresh=109
  only-committed=0` (the nine pass-290 cases named above).
- surelog: `regressions=0 conversions=3` (LogicTypespec default and
  testflags, PackFunc default).
- uhdm2rtlil: `regressions=0 conversions=2` (lrm_array_reduction_with
  default and testflags).
- svtests: `regressions=0 conversions=0 changes=0` (BOTH_REJECT=330
  DIFFERENT=170 EQUAL=1789 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48
  TIMEOUT=1 of 2346).

Content scan against the base's control sweep: 324 pairs moved in
content; 109 ONLY_SWEEP (the new probe cases), 4 RAW_STRICT_EQUAL (Tnoc
twice, sv-tests tnoc, one probe case), and:

| Pairs | What | Reading |
|---|---|---|
| 9 probe STRICT_NOTEQUAL | the nine pass-290 conversions | gate movers |
| LogicTypespec x2, PackFunc default, lrm_array_reduction_with x2 | the targets | gate movers |
| SimpleUVM, MiniAmiq, SeqDriver (both modes), Scoreboard (default), ApbSlave (both modes), 17 ibex rows and prim_lfsr_perm (both modes), and the two Tnoc RAW pairs: 47 suite pairs | path of the checkout | the PRISTINE binary rerun on each row's own command line in this worktree writes the verified gate's database byte for byte: 47 of 47 SAME |
| 156 sv-tests pairs (UVM rows, constraint rows of chapter 18) | path of the checkout | spread sample of 20: the pristine binary's database reads STRICT_EQUAL under `uhdm-strictcmp --canon-fullname 2` against the gate's (1 byte-identical, 19 differing in bytes only) |

No open row's content moved. The uhdm2rtlil rows whose bytes moved and
whose verdict stayed not equal: none (the ibex and prim rows are the path
only); the downstream verdict can move only on lrm_array_reduction_with.

## Slips

- `git checkout src/TaskFuncEmit.cpp` while undoing an edit of mine
  restored the BASE file (the implementer's change is not in the index)
  and dropped the implementer's TaskFuncEmit hunk from the tree for a
  few minutes; it was re-applied from the implementer's patch and the
  src diff compared equal to the implementer's patch before any further
  build.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 670, landing binary against
the control binary of that head: 12 held-out cells (`landing/`) and
the first pair of every clause table, 20 cells, both modes. Every run
exits 0. Default mode: 9 convert to STRICT_EQUAL, 3 stay equal, 8 stay
open. With -elabuhdm: 6 convert, 6 stay equal, 8 stay open. No cell
holds a key above golden's and the base's count, none a new object
without a parent; reached objects beyond golden over all cells 143
before and after. One cell reads more differing dump lines with
-elabuhdm (w03, 827 to 872) while its objects move toward golden:
golden's objects the cell lacks fall from 31 to 23, the objects
beyond golden stay 42 (the law's wrapper is golden's; golden writes
it at seven more places the law does not reach).

### The landing gate

One full gate for this pass and pass 673 together (both verified
before it started), on the binary of both patches, exit 0,
regressions=0 on all five stages; the binary of this pass alone ran
the landing check above. The rows of this pass, as the verifier's
gate predicted them: Surelog LogicTypespec in both modes and PackFunc
in default mode; uhdm2rtlil lrm_array_reduction_with in both modes;
downstream lrm_array_reduction_with EQUIVALENT to IDENTICAL; probe 9
conversions (the two-dimension cases of pass 290) and 109 new cases,
all equal. sv-tests: no row of this pass. Content scan against the
control sweep: no open row moved besides the converted ones.
