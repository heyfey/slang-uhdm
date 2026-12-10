# v11u658repro: verifier of pass 658

Verifier of pass 658 (implementer: tools/probe/r11u658repro) on the matrix
slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4, base 5a785412f
(the implementer gated on 67a1a7ff3; its patch applied with `git apply -3`,
no conflict in the three sites). Direction everywhere: LHS, `-`, golden =
Surelog; RHS, `+` = ours. d = default mode, e = `--elabuhdm` (Surelog
`-elabuhdm`).

## Verdict

| law | switch | verdict |
|---|---|---|
| § ovActEnumConstInt658 | R11U658_OVENUMINT_OFF | ACCEPT |
| § pkgAggArrBoundReduce658 | R11U658_AGGARRBOUND_OFF | ACCEPT |
| § unpArrUnionElemVar658 | R11U658_UNIONELEM_OFF | ACCEPT |

No cell of the held-out grids (230 cells with a golden, both modes) nor of
the implementer's grid (125 cells, both modes) is right on the base and
wrong after; no cell adds an object (per key, golden / base / patched), no
cell leaves a new unreached object, no cell raises the excess beyond golden
(total or reached). No verifier fix: the verified binary is the
implementer's rebased binary (same md5), and no `R11V658` switch exists.

## 1. Reproduction (verified binary on 5a785412f)

- uhdm2rtlil, harness `verify_golden.py --mode both` with the filter of the
  five rows: CONVERSION packed_array_enum_alias_width d/t,
  packed_array_enum_alias_elem_read d/t, union_array_elem_member_write d/t,
  array_elem_union_member_read d/t (8 rows), regressions=0; the pristine
  binary on the same filter: 0 conversions. param_dyn_elem_select d/t and
  Surelog PackedEnumArrayPattern d/t stay CMP_NOTEQUAL.
- The implementer's grid (its 101 strict-equal cases and 24 residues),
  both modes: A 56 cells, 53 not equal on the base, 40 (d) / 43 (e) strict
  equal after; O 45 / 33 / 43 / 43; U 24 / 21 / 18 / 18. The numbers of
  its README, on the new base.
- Objects of the 12 target rows (golden / base / patched totals, both
  modes): every patched total equals the base's; excess beyond golden
  falls in union_array_elem_member_write (6 to 4) and
  array_elem_union_member_read (5 to 3), stays in the others; unreached
  objects base = patched in every row (0, 3, 3, 25/74, 11, 1).

## 2. Attack grids (held out: written from the constructs' axes before
reading the implementer's cases; drivers bin/gen_k.py, gen_b.py, gen_v.py)

Each cell run with the pristine and the verified binary against golden in
both modes (bin/grid.sh), then bin/ana.py: totals, excess beyond golden,
keys above both golden and the base, unreached objects base against
patched per key, reached excess beyond golden's reached set.

| law | cells with golden | not equal on the base | strict equal after | converted | moved, still open | right to wrong | cells with a key above golden and base |
|---|---|---|---|---|---|---|---|
| ovActEnumConstInt658 (K) | 89 | 70 | 75 (d) / 75 (e) | 56 | 5 | 0 | 0 |
| pkgAggArrBoundReduce658 (B) | 95 (+6 Surelog segfaults) | 93 | 65 / 65 | 63 | 9 | 0 | 0 |
| unpArrUnionElemVar658 (V) | 46 | 39 | 38 / 38 | 31 | 1 | 0 | 1 (v12, a reparenting, below) |

### Axes of K (law 1)

- The constant's value: implicit third (k01), implicit first, value 0
  (k02), implicit after an explicit member (k03), explicit plain decimal
  (k04), sized decimal `32'd2` (k05), unsized `'d2` (k06), unsized hex
  (k07), an expression (k08), a parameter (k09), after a negative explicit
  member (k10), sized binary (k11), range names `ITEM[3]` implicit (k101,
  k104 `ITEM[1:3]`) and `ITEM[3] = 5` (k102, k103), one explicit and one
  implicit constant overriding two instances (k105).
- The enum's base type: int (default), `logic [3:0]` (k12, k17 explicit,
  k18 after explicit), `bit [7:0]`, `int unsigned`, `integer`, `byte`.
- Where the enum stands and how it is reached (import axis): the module,
  a package by qualified name (k20), wildcard import with a bare (k21) and
  a qualified name (k22), explicit import (k23), import in the module
  header (k24), `$unit` (k25), an anonymous enum of a variable (k26), an
  alias typedef (k27), a class (k98), a package with an explicit value
  (k28).
- The operators: `-`, `+` with the constant on either side, unary plus
  (k32), unary minus, `<<`, `*`, a ternary inside and outside the `+`,
  a concatenation, a cast, `$clog2`, the bare constant, two constants, a
  localparam, every literal form on the other side (`4'd2`, `'d2`,
  `2'b10`, `'h2`), parentheses, `+ +`, `|`, `+BLUE+1` (k52).
- The place: named and ordered override, defparam (k61), generate-for of
  one, two and three iterations with a constant and a genvar operand
  (k62, k63, k68, k69), a generate-for with sized and unsized literals
  (k64, k106), a generate-if with a package import (k65, k107), an
  instance array (k66), two instances (k67), a localparam hop (k70, k71),
  a two-level chain (k72), a module instantiated three times in a loop and
  twice outside (k73), an interface instance (k99), a class
  specialization (k100), a type parameter's dimension (k97).
- The overridden parameter's type: int, int unsigned, logic [7:0],
  untyped, integer, bit [3:0], longint (k80..k85).
- A parameter's own default, no override (k90..k96): the helper's other
  caller, below.

### Axes of B (law 2)

- The operator of the bound: `-` `+` `*` `/` `<<` `%` `**` `&`, a
  comparison in parentheses (b07), three and four levels on the left
  (b08, b09), a parenthesized left operand (b10), an operation on the
  right only (b11), a parenthesized whole bound (b12), unary minus on the
  left (b13), `(N*2)-1` (b24), a bare name (b25), a literal (b26).
- The operands: a literal on the left (`4'd5-N`, `'d5-N`), `N-'h1`,
  `N-4'h1`, `$clog2(N)-1`, `$bits(op_e)-1`, `N+'d1` (b20), `N+4'd1`, a
  localparam, an untyped parameter, an int unsigned parameter, two
  parameters, a parameter of a parameter, an enum constant implicit (b32
  `-`, b33 `+`) and explicit (b34 `+`, b35 `-`), an explicit constant of
  another package by import and by qualified name (b100, b101), its
  implicit twin (b102, b103), an explicit constant in parentheses, under
  `-` and `*` inside a `+` (b104..b106), an explicit hex value (b108), an
  implicit value after an explicit member (b109), a parameter plus an
  enum constant (b110), an enum-typed localparam hop, implicit and
  explicit (b111, b112), a parameter of another package by qualified name
  and by import (b113, b114).
- Which bound: right ascending (most cells), left descending (b40), both
  (b41), left `+` (b42), left on an ascending range with a bare right
  (b43).
- The element: enum, packed struct, packed union, an alias of the enum
  (b50/b51), logic (b50/b51 logic: another arm), an inline struct (b52).
- The dimensions: two packed dimensions with the expression outer (b55)
  and inner (b56), an unpacked typedef (b57), a typedef of the typedef
  with one more dimension (b58), an alias of the typedef (b59).
- Where the typedef stands: a package (all), the module (b60), `$unit`
  (b61), an interface (b62), a class (b63).
- The use and the import axis: unused (b70), a parameter's type (b71), a
  port (b72), a struct member (b73, b116 a union element inside a struct
  member), wildcard import with a bare and a qualified name (b74, b75),
  explicit import (b76), header import (b77), a package variable (b78),
  two users (b79), a struct element through a wildcard import (b115).
- Generate scopes: a generate-for of one (b95), two (b94) and three
  iterations (b90, b92 unsized `'d1`, b93 sized `4'd1`), a generate-if
  (b91), a module in a three-iteration loop (b82, b96 `'h1`), in a
  generate-if beside a second instance (b97), twice outside (b83), a port
  of a module in a loop (b98). Surelog segfaults on a package-QUALIFIED
  type declared inside a generate block (b80, b81, b84..b87: no golden,
  not kept); the same blocks through an import are b90..b95.

### Axes of V (law 3)

- The array: `[4]`, `[0:3]`, `[3:0]`, `[2][3]`, `[1]`, `[N]`, a queue,
  a dynamic and an associative array (v19..v21: another site, equal on
  both binaries), two arrays (v43).
- The union: 4-state, 2-state (v05, v40, v46: the base wrote a `bit_var`
  sharing the array's ranges), a packed struct member (v06), a union
  member (v44), signed (v33), tagged (v16), 16-bit members (v45), unpacked
  (v15), inline (v14), packed dimensions over it (v17), a typedef of a
  packed array of it (v18).
- Where the typedef stands and how it is reached: the module, a package
  by qualified name, wildcard import bare and qualified, explicit import,
  header import, `$unit` (v12), an alias (v13), an interface (v32), a
  class (v26).
- The declaration: a variable, `var` (v35), a net (v22), a port (v23), an
  unpacked struct member (v24), a function, a task and an initial block
  local (v25, v39, v27), a written member (v34, v46), an initializer
  (v38).
- Generate scopes: generate-for of three iterations with the module's,
  the package's (v41) and the imported typedef (v42), 2-state (v40), a
  generate-if (v29), a module in a loop (v30), twice outside (v31).

### What every cell holds in common, and the cell that flips it

| common to the template | flipped by |
|---|---|
| K: one `leaf` instance named `u_leaf`, `int W` | k66, k67, k73 (several instances), k80..k85 (target types) |
| K: an override (not a default) | k90..k96 |
| K: the enum declared before the instance in the same module | k20..k25, k98 (package, `$unit`, class) |
| K: `+ 2` on the right | k31 (left), k42..k47 (other operand forms) |
| B: the typedef in package `regs`, used once by `regs::slots_t q` | b70..b79, b82, b83, b113..b116 |
| B: the right bound ascending | b40..b43 |
| B: `parameter int WIDTH` | b30, b31, b37, b38, b113, b114 |
| V: one array `mem [4]` of 4-state union `word_u` | v02..v04, v05, v36, v37, v43 |
| V: a module-scope variable | v22..v27, v32, v39 |

## 3. Generate scopes and the import axis: totals and the unreached split

Every cell below in both modes; T = total objects golden / base / patched,
U = unreached base / patched, X = excess beyond golden base / patched.

| cell | d: T | d: X | e: T | e: U | e: X |
|---|---|---|---|---|---|
| k62 genfor3 | 63/63/63 | 0/0 | 78/84/84 | 6/6 | 6/6 |
| k63 genfor3 genvar | 63/63/63 | 0/0 | 78/84/84 | 6/6 | 6/6 |
| k64 genfor3 `4'd2` `'d2` `'h3` | 107/107/107 | 0/0 | 140/152/152 | 12/12 | 12/12 |
| k65 genif | 27/27/27 | 0/0 | 32/33/33 | 1/1 | 1/1 |
| k68 / k69 genfor1 / 2 | 39 / 51 (all equal) | 0/0 | 44/46/46, 61/65/65 | 2/2, 4/4 | 2/2, 4/4 |
| k73 module in loop + twice | 104/104/104 | 0/0 | 134/146/146 | 12/12 | 12/12 |
| k21..k24 import forms | 30/32/32 (k23 38/32/32) | 3/3 (k23 4/4) | the same totals | 2/2 | 3/3 (4/4) |
| k107 genif + import + `'h2` | 35/37/37 | 3/3 | 40/43/43 | 3/3 | 4/4 |
| b90 / b92 / b93 genfor3 (`-1`, `-'d1`, `-4'd1`) | 110/103/103 | 3/3 | 110/118/118 | 17/17 | 18/18 |
| b91 genif | 84/77/77 | 3/3 | 84/81/81 | 6/6 | 7/7 |
| b94 genfor2 struct | 97/99/99 | 3/3 | 97/109/109 | 12/12 | 13/13 |
| b95 genfor1 header import | 96/89/89 | 3/3 | 96/94/94 | 7/7 | 8/8 |
| b82 / b96 module in loop | 95/86/86 | 0/0 | 95/104/104 | 18/18 | 18/18 |
| b97 genif module + twice | 95/90/90 | 5/5 | 102/98/98 | 3/3 | 6/6 |
| b98 port in loop | 111/102/102 | 0/0 | 111/156/156 | 54/54 | 54/54 |
| b74..b77 import forms | 77/70/70 (b76 61/54/54) | 3/3 | the same | 2/2 | 3/3 |
| v28 genfor3 | 77/77/77 | 6/0 | 101/107/107 | 6/6 | 18/6 |
| v29 genif | 35/35/35 | 2/0 | 43/44/44 | 1/1 | 5/1 |
| v30 module in loop | 97/103/103 | 13/7 | 124/136/136 | 6/6 | 25/13 |
| v31 twice | 58/58/58 | 4/0 | 58/60/60 | 2/2 | 6/2 |
| v40 genfor3 2-state | 77/77/77 | 6/0 | 101/116/107 | 9/6 | 27/6 |
| v41 genfor3 package type | 100/88/88 | 6/0 | 124/118/118 | 6/6 | 18/6 |
| v42 genfor3 import | 94/96/96 | 9/3 | 118/126/126 | 8/8 | 21/9 |
| v08..v11 import forms | 45/47/47 (v11 44/46/46) | 5/3 | 45/48/48 | 3/3 | 6/4 |

New unreached objects: 0 in every cell of every grid, both modes. The
reached excess beyond golden's reached set never rises. In v40 (e) the
patched database has 9 objects fewer than the base: the 2-state element
the base wrote as a `bit_var` sharing the array's ranges is gone, with
three unreached objects.

## 4. Objects beyond golden, leftovers, parents

- Keys above both golden's and the base's count (idnew): only
  `union_typespec '<name>' ^union_var` (array_elem_union_member_read, v12)
  and `logic_typespec '' 3:3 ^union_var` (u14 2, u15 1, u24 3). In each,
  the per-key diff base to patched is the same object under a new parent:
  the base's `union_typespec` / `logic_typespec ^logic_var` becomes
  `^union_var`, the base's `logic_var` key disappears, totals are equal
  (u15: golden 43, base 44, patched 44; excess 5 to 1). Golden parents
  the `union_typespec` at the design: base and patched both differ there.
- Leftovers: laws 1 and 2 rewrite the constant the base wrote (value,
  const type, size, span): the per-key constant counts and the totals are
  equal in every cell. In k98 (class enum) the bytes differ with identical
  dumps and STRICT_EQUAL: the base's own unreached `constant 4:33
  ^param_assign` (present in both, same key) now carries INT. Law 3: the
  base's `logic_var` (or `bit_var`) element is gone in every cell, no
  leftover (unreached base = patched).
- `uhdm-strictcmp --parent 3` on array_elem_union_member_read (both
  modes): 15 parent records, all on the module's `union_typespec` /
  `struct_typespec` objects golden parents at the design (the base could
  not be compared: it stopped at the element's kind). The `union_var` the
  law writes has golden's parent (`array_var`).

## 5. The shared helper law 1 changes (`ovRedIsInt73`)

`ovRedIsInt73` is called only from `ovEnc8`'s BinaryOp/UnaryOp arm, and
recursively from itself (unary plus, `+`, ternary, a parameter's
initializer). `ovEnc8` has five callers:

| caller | what reaches it | golden there | cells |
|---|---|---|---|
| ParamEmit.cpp ~20470, instance override, any target | an override actual | INT | k01..k85 convert |
| ParamEmit.cpp ~20780, the member-select override arm (memSelArm8) | an override whose origin is a struct member select | the arm accepts only a member-select hit; an enum `+` does not set it | not reached by the law's shape |
| ParamEmit.cpp ~32982, typed logic/bit elab default | an INTEGER LITERAL default only | not reached (no BinaryOp) | - |
| ParamEmit.cpp ~32998, an `int`-kind parameter's own default in the elaborated view | `parameter int W = BLUE+2` with no override | INT | k90, k92 (int unsigned), k94 (localparam int), k95 convert |
| ParamEmit.cpp ~33114, atom-typed literal default | an INTEGER LITERAL default only | not reached | - |

So the law acts at an own default of an int-kind parameter too, and
golden wants INT there (four cells converted). Where golden also writes
INT and the law does not reach: an untyped or `logic [7:0]` own default
(k91, k93: that caller takes int-kind targets only), a defparam (k61), a
package parameter's default (k96: moves toward golden, one of its
constants), a type parameter's dimension (k97). Named residues below.

## 6. Clause table (the implementer's, checked) and coverage

The implementer's tools/probe/r11u658repro/CLAUSES stands; my CLAUSES
adds the held-out pairs and the abstentions the grid found. Pairs (diff of
the two dut.sv is the one property):

| law | clause | pair (law writes / law leaves) | golden |
|---|---|---|---|
| ovActEnumConstInt658 | the value is implicit | K/k01_impl_third / K/k04_expl_dec (`BLUE` / `BLUE=2`) | INT:4 / UINT:4 |
| ovActEnumConstInt658 | one after an explicit member is implicit | K/k03_after_expl / K/k108_after_expl_last_expl (`BLUE` / `BLUE=6`) | INT / UINT |
| pkgAggArrBoundReduce658 | a binary operation, not a bare name | B/b01_sub / B/b25_bare | INT size 64 left span / size 32 |
| pkgAggArrBoundReduce658 | a binary operation, not a literal | B/b01_sub / B/b26_lit | reduced / the literal |
| pkgAggArrBoundReduce658 | an explicit enum value under `+` abstains | B/b33_enum_impl_add / B/b34_enum_expl_add | INT / UINT |
| unpArrUnionElemVar658 | a named type, not an inline union | V/v01_base / V/v14_inline | union_var / array_net over struct_net |

The "packed" word of law 3 is NOT a boundary: golden writes a `union_var`
element for an unpacked union typedef too (v15: golden array_var with
union_var; ours, base and patched, an array_net: another site) and for a
port (v23). The law is narrower than golden there: a named abstention with
its residues, the base's bytes kept.

Coverage (held-out cells where golden shows the law's behaviour and the
base does not / cells where the law reproduces it):
- Law 1: 67 / 58. 56 converted; k10 and k96 take golden's INT and keep
  another difference. Missed: k05, k06, k17, k102, k103 (explicit
  values), k61, k91, k93, k97 (other sites). Not counted: k32, k52 (golden
  keeps a unary-plus operation, the law retypes our constant: neither side
  golden's), k98 (only an unreached constant of the base's moved).
- Law 2: 79 / 72. 63 converted; b43, b50, b51, b55, b58, b71, b73, b116
  take golden's constant and keep another difference, b111 takes golden's
  span (golden INT, ours stays UINT). Missed: b07 (a comparison: golden
  size 1 at the inner left operand), b20, b110 (golden INT size 32), b34,
  b100, b104, b108 (explicit enum under `+`: golden UINT at the left
  operand; the law keeps the base's whole-bound span).
- Law 3: 35 / 32. 31 converted; v41 takes golden's union_var elements and
  keeps another difference. Missed: v15, v23 (another site writes an
  array_net), v17 (golden's packed_array_var over a union_var, the
  implementer's u08). v18 is golden's packed_array_var without a
  union_var (not the law's behaviour).

## 7. Residues, ranked by what they would convert

1. Law 1 at a defparam, an untyped / ranged own default, a package
   parameter (k61, k91, k93, k96): golden INT, the override pipeline does
   not take them; the widest family left.
2. Law 1's explicit sized or unsized decimal value (k05 `32'd2`, k06
   `'d2`, k17 `4'd2`, k102/k103 range names `= 5`): golden INT, the law
   abstains (the implementer's o52).
3. Law 3 for an unpacked union typedef and a port (v15, v23): golden
   array_var / union_var, ours array_net from another site.
4. Law 2's explicit enum under `+` (b34, b100, b104, b108): golden UINT at
   the LEFT operand's span; the law keeps the base's whole-bound span.
5. Law 2 at `N+'d1`, `N+C`, a comparison (b20, b110, b07): golden INT /
   size 32 / size 1 forms the shared table does not spell.
6. Law 1's negative explicit predecessor (k10): golden numbers the
   following members from 1 (value 4, ours 1); the const type is now
   golden's.
7. Unary plus (k32, k52): golden keeps the `+` operation unreduced.
8. Open cells of other causes the laws move toward golden: b43, b50/b51
   enum alias, b55, b58, b71, b73, b111, b116, v41 (package-qualified
   union inside a generate-for), k96.

### The two targets not converted (one line each)

- param_dyn_elem_select (u, d/t): agreed. On the base the first
  difference (uhdm-cmp) is the bound constant at 9:19 (golden INT:4 at
  the left operand); after law 2 it is the `packed_array_typespec
  (pdes_pkg::fmt_ut_t)` of the localparam `UT` typed by the package
  enum-array typedef: pass 646's named abstention. Object totals equal
  base and patched (338/338, golden 364), unreached 11/11.
- PackedEnumArrayPattern (s, d/t): agreed, the same shape: base first
  difference the bound at 13:24, after the law the
  `packed_array_typespec (fp_pkg::fmt_unit_types_t)` of parameter `Def`;
  totals 521/521 (d), 541/541 (t).
- Law 2 is worth its table with no row converted: it takes the first
  difference of both rows, and on the held-out grid it converts 63 cells
  and moves 9 more toward golden with no object added.

## 8. Switch-off identity

- The verified binary is the rebased binary (md5 62dcd68d95df...); the
  pristine binary of the base 4c50e024c05e....
- Grids (360 cells: mine, the implementer's tests and residues), both
  modes: `R11U658_OFF=1` gives the pristine bytes in 360/360; the three
  per-law switches together give the pristine bytes in 360/360; each
  per-law switch alone changes bytes only in its own law's grid (against
  the verified binary: OVENUMINT 92 cells, all K/O; AGGARRBOUND 125, all
  A/B; UNIONELEM 50, all U/V).
- Probe set, default mode, every case through the fence (48195 cases, each
  in its directory, `dut.sv --single-unit --nobuiltin`, bin/offcheck.py):
  `R11U658_OFF=1` on the verified binary gives the pristine bytes in
  48195/48195 (one case writes no database with either binary).
- No verifier switch exists, so `R11V658_OFF=1` is the verified binary
  itself, which is the implementer's rebased binary.

## 9. Gate

Predicted movers (before the gate):
- probe: 0 conversions, 0 changes; only-fresh = 279 (the implementer's 101
  cases and these 178).
- surelog: none (PackedEnumArrayPattern d/t: bytes move, stays open).
- uhdm2rtlil: CONVERSION packed_array_enum_alias_width d/t,
  packed_array_enum_alias_elem_read d/t, union_array_elem_member_write
  d/t, array_elem_union_member_read d/t (8); param_dyn_elem_select d/t
  bytes move, stays open.
- svtests: none. No open sv-tests row's own source holds an enum or a
  union, and a trace of the pass's laws on a UVM row (uvm_pkg plus the
  test) writes nothing.

Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, the
verified binary, through the sweep lock): exit 0.

    probe:      regressions=0 conversions=0 changes=0 only-fresh=279 only-committed=0
    surelog:    CHANGE Earlgrey_0_1 testflags CMP_NOTEQUAL -> TIMEOUT
                regressions=0 conversions=0 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil: CONVERSION array_elem_union_member_read default/testflags,
                packed_array_enum_alias_elem_read default/testflags,
                packed_array_enum_alias_width default/testflags,
                union_array_elem_member_write default/testflags
                regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Every mover is predicted except the Earlgrey_0_1 testflags TIMEOUT (the
load average was about 20 on six cores while the stage ran). Rerun alone
on the row's harness line: the verified binary CMP_NOTEQUAL (the
baseline's status); the pristine binary timed out once under the same
load, then wrote a database byte-identical to the verified binary's
(STRICT_EQUAL, 1343200 objects): the pass does not touch the row.

Content scan (`scripts/content_scan.sh` of the gate against the control
sweep of 5a785412f, through the sweep lock): 52968 pairs differ in bytes;
52472 STRICT_EQUAL, 279 ONLY_SWEEP (the pass's new probe cases), 4
RAW_STRICT_EQUAL, 2 STRICT_NOTEQUAL, 211 NOT_EQUAL.

| rows | count | reading |
|---|---|---|
| the 8 conversions (uhdm2rtlil, d/t) | 8 | gate CONVERSION |
| param_dyn_elem_select (u), PackedEnumArrayPattern (s), d/t | 4 | predicted; toward golden: the bound constant is golden's (INT size 64 at the left operand), the first difference is now pass 646's parameter typespec; totals equal base and patched (section 7). The uhdm2rtlil rows whose bytes moved while the verdict stays open: param_dyn_elem_select d/t |
| SimpleUVM, MiniAmiq, SeqDriver (s, d/t), Scoreboard (s, d), ApbSlave (s, d/t, STRICT_NOTEQUAL col), Tnoc (s, d/t, RAW_STRICT_EQUAL) | 11 | checkout path: the pristine binary rerun in this worktree on each row's command line writes the gate's bytes (11/11 BYTES_SAME) |
| the ibex rows and prim_lfsr_perm (u, d/t) | 36 | checkout path: pristine rerun 36/36 BYTES_SAME with the gate |
| sv-tests UVM, constraint and generated rows (chapter-16 26, chapter-18 63, generated 56, testbenches 11, uvm 1) | 157 | checkout path: a spread sample of 25 (six per group, the one uvm row) rerun with the pristine binary reads STRICT_EQUAL to the gate under `--canon-fullname 2`; a trace of the pass's laws on a UVM row writes nothing |
| probe r11u123canon/arms/t07_nested_struct_dag16 | 1 | RAW_STRICT_EQUAL: pristine and verified write identical bytes in this worktree, equal to the gate's; no law of the pass fires |

No open row moved away from golden.

## Slips of my own

- The first grid run gave relative cell paths to the runner (it changes
  into the worktree): every cell read SURELOG_FAIL; rerun with absolute
  paths.
- The first read of k98 took golden's diff for a base-to-patched one.

## Landing check (master, land-change 1a)

The verifier's base is the head, so the landing binary is the
verified sources built in the main tree; it ran against the binary of
the head, both modes.

28 held-out cells under `landing/` on what one source combines and
where the constructs stand: 12 on an override actual over an enum
constant (`k01` to `k12`: two overrides over two enums, two instances
with the same actual, two enum constants in one actual, a qualified
name without and with an import, an override in a generate-for of
three and in a generate-if with sized and unsized literals, an ordered
override over a module enum, `-` and `*`, a localparam and a parameter
beside the constant, a relay through two levels, an own default beside
an override), 9 on a package typedef of an aggregate array (`b01` to
`b09`: an enum and a struct array, both bounds operations, an
ascending range with two aliases, an unused typedef beside a used one,
a child in a loop of three and twice outside, a bare and a qualified
use after an import, a parameter of the type, a struct member of the
type, `N*2-1`), 7 on an unpacked array of a named packed union (`u01`
to `u07`: two arrays, a generate-for of three, a module instantiated
twice and in a generate-if, a package union bare and qualified, two
dimensions and a descending range, beside a logic array and a single
union, written in an always_ff).

| | default | elaborated |
|---|---|---|
| cells with a golden | 28 | 28 |
| STRICT_EQUAL on the base | 1 | 1 |
| STRICT_EQUAL on the landing binary | 12 | 12 |
| from CMP_FAIL to STRICT_NOTEQUAL (b01, b05) | 2 | 2 |
| nearer golden by dump lines and objects, verdict unchanged (k01 to k08, k10 to k12, b07, b08) | 13 | 13 |
| the base's bytes (b03, an ascending range whose alias chain the law does not reach) | 1 | 1 |
| further from golden than the base | 0 | 0 |

Objects, all of them, split into reached and unreached (68 cell runs
with the clause pairs): the totals of base and landing are equal in
every cell, no new unreached object, the reached objects beyond
golden fall wherever a law acts and rise nowhere. One key stands above
golden's and the base's count, in six union cells of both modes:
`union_typespec 'u_t' ^union_var`, 1. It is the base's
`union_typespec 'u_t' ^logic_var` (gone from the same cell) under the
var golden writes: the typespec's parent in golden is another object,
a difference the base has as well.

The first clause pair of each law rerun in both modes (6 cells): every
pair reads as its line says (a01, o01, u01 from CMP_FAIL to
STRICT_EQUAL; a15, o02, u03 strictly equal at the base's bytes). The
union pair varies the width with the type (a 4-bit union against
`logic [7:0]`); a twin with `logic [3:0]` reads the same.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: packed_array_enum_alias_width,
packed_array_enum_alias_elem_read, union_array_elem_member_write and
array_elem_union_member_read from CMP_NOTEQUAL to CMP_EQUAL in both
modes. No Surelog-suite row, no sv-tests row and no downstream verdict
moved (Earlgrey_0_1 read its baseline status); probe: the 279 new
cases, no existing case moved.

Content scan against the control sweep of the head: 291 pairs moved,
the 279 new cases, the eight converted rows and four open rows:
param_dyn_elem_select and PackedEnumArrayPattern in both modes. Read
against golden before and after: the strict comparator's first
difference moves from the typedef's bound constant to the
packed_array_typespec of the parameter typed by it; the lists of all
objects are equal by key before and after. The sv-tests rows that
differ in bytes read STRICT_EQUAL (171), one row RAW_STRICT_EQUAL.
