# Pass 704, verifier (v11u704repro)

Verdict: **ACCEPT-WITH-FIX**.

| law | verdict |
|---|---|
| § genReadScopedPortStaysNet704 | ACCEPT |
| § genLpTableSelElemTs704 | ACCEPT |
| § ovBitsSelectMemberUnvalued704 | ACCEPT-WITH-FIX (four fixes: § ovBitsRootSelectNamed704v, § ovBitsCallOfOwnInstance704v, § ovBitsIndexParentLastOnly704v, § ovBitsRootArrayNet704v) |

Verified on the implementer's base (62712b48e, Surelog/UHDM v1.96), in place
in the implementer's tree. Cells run in both modes (default, `-elabuhdm` /
`--elabuhdm`). Each cell is judged by object identity: the keys kind, name,
line and parent kind, golden against base against patched (`lcobjects.sh`,
`idnew.py`), not by its verdict.

## Reproduction

- The implementer's 64 cells, both modes. 56 read STRICT_EQUAL, and the
  8 residues are as the implementer named them. No FLAG: idnew 0, no rise in
  golden's missing objects, no rise in reached objects beyond golden.
- Switch-off identity on the implementer's binary: 128 runs. With all
  three switches set, and with `R11U704_OFF=1`, every run gives the base's
  bytes.

## Attack grid (held out, 95 cells x 2 modes)

Axes:

- **Grid C/E (law C):**
  - sibling order: unvalued then valued, valued then unvalued, two unvalued
    with different selects, a literal equal to the `$bits` value before and
    after, unsized, a defaulted sibling;
  - the same child under two parents, in both orders;
  - a sibling in a generate block;
  - two children that both name the parameter `WID`, interleaved;
  - a child and a grandchild with the same parameter name;
  - generate-for loops of three: different members per iteration, two
    children, an expression index;
  - path shapes: member-select-member with and without a root select, a
    part-select, a bit-select after the member, a 2-D root select;
  - roots: port, net, variable, parameter, localparam, unpacked array,
    generate-local, shadowed;
  - overrides: named against ordered;
  - index forms: literal, parameter, `1+0`, `1+k`, `k+1`, bare genvar;
  - readers: in the body, in a generate of the child, a type parameter.
- **Grid A (law A):**
  - top against child ports, with and without generate reads;
  - body import;
  - generate-if; output port; enum, union and 2-D arrays; `wire`
    qualifier;
  - a child-instance actual and an always_comb in a generate; two ports.
- **Grid B (law B):**
  - localparam types: int, int unsigned, integer, shortint, longint,
    `logic [31:0]`, untyped;
  - index: literal, expression;
  - table: signed, bit, 3-D, narrow element, sized or unsized pattern, a
    localparam table;
  - generate-if; generate of three; read by always_comb or by a child
    actual;
  - default against override; other names.

### Breaks found on the implementer's binary (all fixed)

The numbers are default mode; the elaborated mode reads the same.

| cell | golden | base | implementer | verified |
|---|---|---|---|---|
| C/c2_mem_sel_mem, E/e2 `$bits(ow.in[1].lane)` | folds | STRICT_EQUAL | CMP_FAIL, 10 keys idnew | STRICT_EQUAL (base bytes) |
| C/c15, E/e4 ordered `#($bits(pv[0].hdr))` | folds | go 0 | go 4, idnew 10 | base bytes |
| C/b3, E/e16 parent and child both `WID` | each instance its own call | go 42/63 | go 4, idnew 4: the parent's net range holds the child's `lq[1].lane` call | STRICT_EQUAL |
| C/c5, E/e14 parameter root | call, argument = the parameter's value | go 28 | hier_path argument golden lacks, idnew 5 | base bytes (residue) |
| C/c1, E/e8b part-select `pv[0].hdr[5:0]` | call in every reader | go 27 | readers get a constant golden lacks, idnew 2 | base bytes (residue) |
| C/b4d, E/e3c, E/e3d expression index; E/e3 parameter index | index folded to a UINT constant at its first token | — | `pv[k + 1].hdr` names, operation index, idnew 1-7 | law abstains (law A still acts on the port) |
| C/c9, E/e1, E/e13 2-D root or a second select | index of every non-last select parentless | — | parent kept, idnew 1 | idnew 0 (STRICT_NOTEQUAL fullname: other cause) |
| C/c6, E/e15 unpacked root | `vpiExpr: array_net` | — | missing | STRICT_EQUAL |

After the fixes, all 318 cell/mode runs show no FLAG: idnew 0 everywhere,
and no cell is further from golden than the base. The implementer's 56
cases are still STRICT_EQUAL in both modes. 65 of my cells are STRICT_EQUAL
in both modes (tests/probe/v11u704repro). 30 are residues
(tools/probe/v11u704repro): none holds fewer of golden's objects than the
base, and none has a key above both golden and the base.

### The fixes (`fixOn(704, ...)`, all inside the law's code paths)

- **§ ovBitsRootSelectNamed704v** (`R11V704_OVBITSSHAPE_OFF`, ParamEmit.cpp).
  - The law fires only when the root is selected first and the override is
    a named assignment.
  - It abstains on a parameter root, a part-select, and an index that is
    neither a literal nor a bare genvar.
- **§ ovBitsCallOfOwnInstance704v** (`R11V704_OVBITSINST_OFF`, ParamEmit.cpp,
  TypeEmit.cpp, ModuleEmit.cpp, LawState.h).
  - Answers weak point (b). The reader takes the call keyed by (instance
    object, parameter name) of the instance being emitted.
  - `emitInstance` resets that instance on entry and restores it on exit
    (`OvBitsCurGuard704v`).
  - The implementer's lookup took the call of the last instance emitted
    under that name. It broke as soon as a child with the same parameter
    name was emitted between the parent's param_assign and the parent's net
    range.
- **§ ovBitsIndexParentLastOnly704v** (`R11V704_OVBITSIDXPAR_OFF`,
  ParamEmit.cpp). In the param_assign copy, every select that is not the
  last path element has a parentless index; the last select keeps its
  parent.
- **§ ovBitsRootArrayNet704v** (`R11V704_OVBITSARRNET_OFF`,
  UhdmExporter.cpp). The root lookup also reads `Array_nets()`.

### Item 1: the stale-scope clause and the name lookup

**(a) The stale scope.** `currentScope` is not set by `emitInstance`. This
is documented at UhdmExporter.h's `castSiteScope57`: every elaborated port
range is built under the body emitted last. The clause in TypeEmit.cpp
re-reads the parameter by name in the declaration's own scope.

- Resetting `currentScope` at the root would move every law that relies on
  it, so it was not done.
- The sibling orders were all tried. These read STRICT_EQUAL in both modes:
  unvalued then valued, valued then unvalued, two unvalued, a literal equal
  to the value before and after, unsized, defaulted, a sibling in a
  generate, and the same child under two parents with the unvalued parent
  first (a4).
- One order the clause does not cover: a valued instance under ANOTHER
  parent emitted first (a4b, a4c). The readers never reach the splice and
  keep the base's fold: golden's objects missing go from 21 to 16 (a4b) and
  from 42 to 16 (a4c). Nothing is added. This is a named residue (A line).

**(b) The lookup by name** was a break (b3, e16). It is fixed by
§ ovBitsCallOfOwnInstance704v. With the fix:

- two children that both name `WID`, in both orders: STRICT_EQUAL;
- one child with two selects: STRICT_EQUAL;
- a child and a grandchild: STRICT_EQUAL;
- a generate of three with different members per iteration and two
  children: STRICT_EQUAL.

The trace shows no reader without an own call on these cells.

**Which selects golden leaves unvalued** (named override, per pair):

| actual | golden |
|---|---|
| `v[0].data` (root select, then member) | unvalued |
| `v[0]` | folds |
| `s.data` | folds |
| `r.a[1]` (member, then select) | folds |
| `ow.in[1].lane` (member, select, member: root not selected) | folds |
| `ow[0].in` | unvalued |
| `ow[0].in[1].lane` | unvalued |
| `q[1].a[0]` | unvalued |
| `pv[0].hdr[3]` | unvalued |
| `pv[0].hdr[5:0]` | unvalued (law abstains) |
| `pw[1][0].hdr` | unvalued |
| ordered `#($bits(pv[0].hdr))` | folds |
| the same with a port, a net, a variable, an unpacked port as root | unvalued |
| the same with a parameter or localparam as root | unvalued, argument replaced by the parameter's value (law abstains) |

The rule: a named override whose `$bits` argument starts with a select on
the root and reaches a member later.

**y03, its twelve overrides** (golden / base / verified):

| # | instance and override | golden | base | verified |
|---|---|---|---|---|
| 1 | u0.W `v[0].data` | call | fold | fold (c_reader abstention: `V = W + 1`) |
| 2 | u1.W `s.data` | fold | fold | fold |
| 3 | u1.U `q[1].a` | call | fold | call (6 hier_paths = golden's 6) |
| 4 | u2 `r.a[1]` | fold | fold | fold |
| 5 | u3 `plain` | fold | fold | fold |
| 6 | u4 `p::kd_t` | fold | fold | fold |
| 7 | u5 `loc[1].data` | call | fold | fold (c_reader) |
| 8 | u6 `vec[0]` | fold | fold | fold |
| 9 | u7 `v[0].data + 1` | call | fold | fold (c_plus) |
| 10 | g[0..1].ug `v[k].data` | call | fold | fold (c_reader) |
| 11 | first.uf.W `q[k].a[1]` | call | fold | fold (c_reader) |
| 12 | first.uf.U `v[k]` | fold | fold | fold |

y03's remaining distance (golden's objects missing: 256 default, 292
elaborated) is that abstention. The hier_path counts show it:
`v[0].data` 51 in golden against 15 in ours, `loc[1].data` 18 against 6,
`q[0].a[1]` 15 against 3. y03 numbers on the verified binary are unchanged
from the master's: go 277 to 256 (default), 313 to 292 (elaborated),
idnew 0.

### Item 2: § genReadScopedPortStaysNet704

"Top" is not a clause. The base already writes golden's net for a CHILD's
port in every form:

- a2 (generate read), a2b (no generate read) and a2c (parameterized
  width) all read STRICT_EQUAL on the base.
- So y01, whose ports are child ports, keeps the base's bytes: there is
  nothing for the law to move.

The implementer's pairs were re-read on golden, which differs on each:

| pair | golden |
|---|---|
| h11 `p_pkg::kd_t` | net |
| h17 header import | var |
| h12 package | net |
| h14 `$unit` | var |
| h10 nested struct | var |
| h8 `input var` | var |

- h9_alias: golden writes var, and so does ours (the law abstains). It is
  a boundary held by abstention; the cell keeps a name difference of
  another cause.
- Held-out cells where the law fires: a1, a3 (body import), a4
  (generate-if), a8 (2-D), a9 (`wire`), a10, a11, a12. All are nearer to
  golden or STRICT_EQUAL.
- a5: an output port driven in a generate is a net in golden, and the law
  is not reached. A gap, named.
- a6 (enum) and a7 (union): golden writes var. Untouched.

### Item 3: § genLpTableSelElemTs704

y02: go 409 to 257, ours beyond golden 85 to 85, on my binary as on the
implementer's. No break in grid B.

The law fires and reads STRICT_EQUAL for: int, int unsigned, integer,
longint, a literal index, an expression index (`P[1-d]`), signed, a narrow
element, sized and unsized patterns, generate-if, a generate of three, a
localparam table, an overridden table, and other names.

Gaps, where golden binds the element typespec too and the law abstains:

- untyped (b3);
- `logic [31:0]` read through a cast (b2). gs02's direct read keeps its own
  typespec in golden, so the gs01/gs02 pair still separates the two;
- always_comb read (b12) and child-port actual (b14). Golden's typespec
  does not depend on being read: gs03 and b12 bind it the same way;
- `bit` (b8b): golden keeps the generate unrolled differently, another
  cause.

Applies, but the cell keeps another cause: shortint (b5, 16-bit value) and
3-D (b9, value).

### Item 4: switch-off identity

318 runs: 159 cells (the implementer's 64 and my 95) in two modes.

- `R11U704_OFF=1`: the base's bytes on 318 of 318.
- `R11V704_OFF=1`: the implementer's binary's bytes on 318 of 318.
- Each law switch alone gives either the verified bytes (the law does not
  act) or the bytes without that law.
- Each of my switches alone gives the verified bytes, or the implementer's
  where only that fix acts. Four runs read neither, on cells where more
  than one fix acts.

### Item 6: shortest first report (control sweep, both comparators)

const_func_case_chain is shortest in both modes: uhdm-cmp 15 lines,
strict 18.

| row | uhdm-cmp, strict (default) | testflags |
|---|---|---|
| param_2d_unpacked_default_map | 17, 20 | same |
| typedef_packed_alias_elem_dyn_row_select | 17, 20 | same |
| ParamUnpacked2DDefault | 17, 20 | 31, 34 |
| param_dyn_elem_select | 100, 103 | same |
| struct_param_member_bit_select | 100, 103 | same |
| loopvar_param_struct_elem_guard | 542, 545 | same |

## Prediction of the gate's movers (written before the gate)

- surelog: CONVERSION BitsSelectedPrimaryGenvar, default and testflags.
- uhdm2rtlil: CONVERSION packed_struct_array_member_read and
  param_default_pattern_packed_words, both modes.
- probe: only-fresh = 56 implementer cases + 65 verifier cases; no
  conversion, no change.
- svtests: no mover. No sv-tests design was named by the implementer, and
  the law-C shape (a named `$bits` override of a root-selected member) is
  rare there.
- regressions=0 in every stage.

## Gate (verified binary, probe surelog uhdm2rtlil svtests): exit 0

- probe: `regressions=0 conversions=0 changes=0 only-fresh=121`
  (56 implementer cases + 65 verifier cases)
- surelog: `regressions=0 conversions=2 changes=0`
  - BitsSelectedPrimaryGenvar, default and testflags
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`
  - packed_struct_array_member_read, both modes
  - param_default_pattern_packed_words, both modes
- svtests: `regressions=0 conversions=0 changes=0`

The movers are exactly the prediction above.

## Content scan against the control of 62712b48e

328 pairs moved:

- 121 ONLY_SWEEP: the new probe cases.
- The 6 converted rows.
- ibex_top, both modes: by object identity the only change is the two top
  ports `ram_cfg_icache_tag_i` and `ram_cfg_icache_data_i`. They go from
  packed_array_var / struct_var to packed_array_net / struct_net, 8 keys.
  All 8 are golden's keys; golden's objects missing go from 10189 to 10181.
  Nothing else in the row moved.
- The rest is path noise of the control's checkout. The pristine binary
  was run on each row's own command line in this worktree and compared
  with the gate's database (`--canon-fullname 2`). All read STRICT_EQUAL:
  - every other uhdm2rtlil row: 16 ibex rows and prim_lfsr_perm, both
    modes;
  - the Surelog rows: SimpleUVM, MiniAmiq, SeqDriver, Scoreboard and
    ApbSlave;
  - a sample of 13 of the sv-tests UVM and chapter-18 rows.
- No open row moved away from golden.

uhdm2rtlil rows whose bytes moved while the verdict stayed not equal:
ibex_top only. A downstream verdict can move there.

## Converted rows by object identity

The objects missing in ours are pristine / verified; the parent-only
differences are `--parent 3` records on the verified binary.

| row | golden objects | missing, pristine / verified | parent-only differences |
|---|---|---|---|
| packed_struct_array_member_read | 427 / 343 | 17 / 0 | 1 |
| BitsSelectedPrimaryGenvar | 399 / 367 | 34 / 0 | 2 |
| param_default_pattern_packed_words | 442 | 30 / 22 | 9 |

On param_default_pattern_packed_words the comparators read STRICT_EQUAL,
yet 22 objects stay short. The keys show why:

- golden's two parentless `cont_assign` trees at 21:12 (their
  `indexed_part_select`, operations, constants, `ref_obj d`, typespecs) are
  off every walk;
- the rest are parent-only: `bit_select RepWidths`, the constants at 23:16
  and 23:19, `logic_typespec` 19:5. Those are written unparented in ours.

All of it is the base's (the control had 30 missing).

## Residues ranked (by distance left, both modes)

1. c_reader (implementer): `V = W + 1` reads the overridden parameter. It
   is the bulk of y03's remaining distance.
2. a4b / a4c: a valued instance of the child under another parent is
   emitted first; the readers keep the fold (stale-scope order).
3. b4d, e3, e3c, e3d: index expressions. Golden folds them at the first
   token's span; the law abstains.
4. c5, e14: a parameter root. Golden's argument is the parameter's value.
5. c1, e8b: a part-select in the path.
6. c3, e14b: a declared `wire` root. Golden's hier_path carries an element
   typespec.
7. c9, e1, e13, e13b: a 2-D or nested root select. STRICT_NOTEQUAL
   fullname only.
8. Law B gaps: b2 (`logic [31:0]` read through a cast), b3 (untyped), b12
   (always read), b14 (child actual).
9. Law A gap: a5 (an output driven in a generate).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 698 to 705, on
top of pass 702 (landed under the same gate; no conflict), built
in the main tree, against the binary of pass 702. Four held-out
cells (`landing/`) and the fourteen cases of the seven clause
pairs, default and `-elabuhdm`: every run exits 0, no cell is
further from golden than the base by order-free distance, none
holds fewer of golden's objects or more objects beyond golden, no
key stands above golden's and the base's count and the object
lists flag nothing. Distance of the dumps to golden (base to
patched; golden's objects missing, base to patched), default mode
(the elaborated mode reads alike):

| cell | distance | verdict |
|---|---|---|
| y01 ports of package-scoped struct arrays on a top and on child modules, read in generate blocks and outside | 637 to 637 (the base already writes golden's net for a child's port) | CMP_FAIL |
| y02 generate localparams from selects of packed parameter tables: integer kinds, literal and expression indices, three dimensions, an overridden table | 2491 to 1599 (409 to 257) | CMP_FAIL |
| y03 twelve `$bits` overrides: selected and unselected roots, members, a second parameter that reads the first, a generate-for | 1667 to 1532 (277 to 256) | CMP_FAIL |
| y04 the three shapes in a chain of nested modules | 2567 to 22 (426 to 12) | CMP_FAIL to STRICT_EQUAL |

The clause pairs read as the laws state.

### The landing gate

Full gate on the binary that holds pass 702 and this pass (one
gate for the two; each is its own commit): exit 0, regressions=0
on all five stages. Movers of this pass: Surelog
BitsSelectedPrimaryGenvar, uhdm2rtlil
packed_struct_array_member_read and
param_default_pattern_packed_words convert (default and
testflags); the downstream verdict of
packed_struct_array_member_read moves from EQUIVALENT to
IDENTICAL; 121 new probe cases, all EQUAL; sv-tests: no mover.
Content scan against the sweep of the previous head: these rows
and the open row ibex_top (two ports become golden's nets; nearer,
as the verifier shows); every other database outside the two
passes is identical.
