# Pass 697, verifier (v11u697repro)

Base 4988b614e (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer: tools/probe/r11u697repro (three laws in src/ModuleEmit.cpp,
emitGenScopes). Verified in the implementer's worktree, the patch as it left
it; four verifier fixes added, each switched.

## Verdict per law

| Law | Verdict | What changed |
|---|---|---|
| § genCaGenArrayNetRefUnbound697 | ACCEPT-WITH-FIX | wider than golden on an ENUM element net array: golden's object is an array_var and the reference binds; the law unbound it. Fix § genArrNetEnumElemBinds697v (R11V697_GENARRNETENUM_OFF) abstains there |
| § genCaSelIdxGenLocalBinds697 | ACCEPT | no cell wider than golden; two gaps named (an index argument of a function or system call) |
| § genTpPackedVarRangesOnly697 | ACCEPT-WITH-FIX | three breaks: `var T [1:0] v` (golden: no ranges), a `localparam type` declared in the generate block (golden resolves it), bound forms the law folds where golden keeps another constant (based/sized literal, a module parameter at its default, a package parameter). Fixes § genTpVarKwNoRanges697v (R11V697_GENTPVAR_OFF), § genTpBlockLocalTypeAbstains697v (R11V697_GENTPBLKLOCAL_OFF), § genTpBoundFormAbstains697v (R11V697_GENTPLITBOUND_OFF) |

Both converted rows (uhdm2rtlil genfor_local_unpacked_array_pattern_assign,
genscope_fifo_dyn_write) still convert on the verified binary in both modes
(gate below); none of the fixes reaches them (no `var`, no enum net array,
no block-local type parameter, every bound a binary expression or a plain
decimal).

## Reproduction (implementer's binary = rebased.bin, md5 4fdf3048...)

- 112 implementer cells, both modes: STRICT_EQUAL 85 (default) and 87
  (elaborated), base 38 and 68; no base-equal cell leaves equal; the 83
  cases under tests/probe/r11u697repro are STRICT_EQUAL in both modes; the
  29 under tools/probe/r11u697repro are the named residues (27 not equal,
  sa02 and sa03 equal).
- Object identity (lcobjects, 224 mode-cells): no FLAG, idnew 0, unr_new 0.
  Order-free distance: no cell further from golden.
- The master's g01/g02/g03: default 40->8, 153->129, 771->155; elaborated
  190->178, 465->441, 1356->362; golden's objects missing g02 26/26 and 66/66,
  g03 100->18 and 146->26. All reproduced exactly.

## The master's items

1. § genCaGenArrayNetRefUnbound697, per reference (g01, both modes): every
   reference the law unbinds is NONE in golden (default: 16 references the
   base bound, all 16 now golden's; elaborated: 6). Port actual `.a(arr)`
   stays bound (golden bound, not a cont_assign); the Rhs `arr` of
   `assign tr = arr` was already NONE on the base; element selects and the
   hierarchical reads are not ref_objs (untouched, equal). Attack grid VA:
   process read (va01: golden bare too, the law covers cont_assign only,
   named gap), equality operation (va02), cast (va03, base cause), slices
   both sides (va04), package packed struct (va05), enum (va06, va21: the
   break, fixed), interface (va07), three levels (va08), wand (va10),
   $size (va12), streaming (va13), generate case (va15), unnamed block
   (va16), instance in a generate block (va17), ternary with a variable
   array operand (va18), `var` (va19), module-body net (va20).
   la23/la24: `wire [3:0] arr [2]` is an array_net in golden and the
   reference is bare (Surelog's bindVariable searches Variables and Nets,
   never Array_nets); `logic [3:0] arr [2]` is an array_var, found, bound.
   The 11 `$unit` struct cells: none is further than the base (object
   lists and order-free distance).
2. § genCaSelIdxGenLocalBinds697 (g02, per select, u0 and u1 alike):
   `mem[q]`, `mem[r + 2'd1]` (r inside the operation), `mm[q]`,
   `vec[q]`, `vec[q +: 2]` and the nested `mem[nq]`: golden binds each
   index reference to the block's logic_var; base NONE; patched = golden
   (6 references per instance, both modes). `mem[outer_q]` (module var)
   and `vec[wq]` (wire) stay as golden. The select's own name: no
   difference. The 26 / 66 golden objects still missing are not this
   law's: 8 constants under the init block's cont_assigns, the
   logic_typespecs of the block variables q, vec, nq, nm, and the second
   instance's ref_module ports (u1); elaborated adds the init gen_scope
   copies. Left side: a variable index is illegal on a cont_assign Lhs
   (slang rejects); `dst[1] = mem[q]` (vb01) and a module-array Lhs (vb02)
   bind like golden.
3. § genTpPackedVarRangesOnly697 (g03, per variable and instance): golden
   writes a logic_var with ranges and NO typespec also where T is the
   packed struct (u2) and where U is `bit` (u2.u): Surelog elaborates the
   block's signal against the unresolved type parameter; the law follows.
   Ranges are the instance's folded values. The 18 (26) objects left: the
   unpacked `arr` (golden's array_var holds a logic_var element with the
   ranges: a gap, the implementer's tq13 abstention, now stated as a gap),
   the top-level type parameter typespecs of `T`/`U` and `T s` (base
   causes). Abstentions: initializer (tq20) gap; unpacked dimension (tq13)
   gap; net (tq21) boundary (golden a logic_net over unsupported_typespec).
4. Converted rows: see the gate; both STRICT_EQUAL.
5. Switch-off identity, 176 cells x 2 modes (the implementer's 112, the
   verifier's 61, g01-g03): `R11U697_OFF=1` = pristine bytes 352/352; the
   four verifier switches set = the implementer's binary bytes 352/352; the
   verified binary differs from the implementer's in exactly 9 cells per
   mode (va06, va21, vc03, vc11, vc21, vc23, vc25, vc26, vc27), each a fix
   cell. Grid on the delivered binary: object identity 352 mode-cells, one
   FLAG (vc19 elaborated, below), order-free distance none further.
7. See the verifier's report (not written here).

## Attack grid (tools/probe/v11u697repro/cases, tests/probe/v11u697repro/cases)

Axes: where the net/variable stands (generate-if, -for of 2/3, case,
unnamed, nested 2/3 levels, interface, instance inside a generate block,
module body), net type (wire, wand, var, logic), element type (vector,
package struct, enum), the operand form (whole, slice, element, ternary,
equality, cast, streaming, $size), index forms (variable, int, bit, enum,
struct member, select, ternary, cast, concatenation, function call, system
call, unsized literal operation, indexed part select, two-dimensional,
genvar/localparam, shadowing name), type parameter forms (enum, packed
two-dimensional, signed, package typedef, struct), declaration forms
(`var`, two declarators, process local, block localparam type), bound
forms (binary, $clog2, cast, identifier default/overridden left/right,
scoped, based/sized literal).

Verified binary, 61 cells: 43 STRICT_EQUAL in both modes (moved to
tests/probe/v11u697repro), 18 residues here.

| Cell | default base>ours | elab base>ours | Reading |
|---|---|---|---|
| va01 | CMP_FAIL>CMP_FAIL | EQ>EQ | process read bound in ours, bare in golden: gap (A) |
| va03 | CMP_FAIL>CMP_FAIL | CMP_FAIL>CMP_FAIL | cast: base cause; nearer |
| va05 | CMP_FAIL>CMP_FAIL | CMP_FAIL>CMP_FAIL | package struct net: law right (binding equal), other cause |
| va06, va21 | CMP_FAIL>CMP_FAIL | same | enum element: golden array_var bound; fix abstains, base bytes |
| va18 | CMP_FAIL>CMP_FAIL | EQ>EQ | ternary's variable-array operand bare in ours, bound in golden: base cause |
| va22 | CMP_FAIL>CMP_FAIL | same | the pair of va21: law right (bare), other base cause |
| vb08, vb22 | CMP_FAIL>CMP_FAIL | EQ>EQ | index argument of a call: golden binds, law does not reach (A) |
| vb09 | CMP_FAIL>CMP_FAIL | same | generate-for of three in two instances: nearer (12->6 references), other causes |
| vc06 | CMP_FAIL>CMP_FAIL | CMP_FAIL>EQ | interface: law right; module port binding of the interface (base) |
| vc11 | CMP_FAIL>CMP_FAIL | same | block localparam type: fix abstains, base bytes |
| vc19 | CMP_FAIL>CMP_FAIL | same | process local `T [1:0] t`: golden ref_var; ours packed_array_var in every copy (base); elaborated the law restores golden's second gen_scope copy, whose `t` follows the base's road: the one key above (named) |
| vc21, vc25 | CMP_FAIL>CMP_FAIL | same | based/sized literal bound: fix abstains (A) |
| vc23, vc27 | CMP_FAIL>CMP_FAIL | same | default module parameter bound: fix abstains (B with vc28, vc29) |
| vc26 | CMP_FAIL>CMP_FAIL | same | package parameter bound: fix abstains (A) |

Breaks found (implementer's binary, all fixed):
- va06/va21: `wire e_t arr [2]` Lhs reference golden binds (array_var),
  the law unbound it. Pair va21/va22 (one line: the typedef).
- vc03: `var T [1:0] v`: golden no ranges, the law wrote two. Pair
  vc03/vc03b (one line: `var`).
- vc11: `localparam type LT` in the block: golden packed_array_var, the law
  logic_var (idnew 1). Pair vc11/vc11b (the declaration's place).
- vc21/vc25/vc23/vc27/vc26: range constants with a value or size golden
  does not write (UINT 64 for `'h1` / `2'd1`; 64 for golden's 32-bit
  typed default parameter). Pairs vc23/vc28, vc27/vc29 (the override).

## Residues ranked (by reach)

1. g02's other causes (block-variable logic_typespec, u1 ref_module ports,
   init-block constants).
2. Unpacked array of `T [..]` in a block (tq13, g03 arr): golden's element
   logic_var with ranges.
3. Bound forms (vc21, vc23, vc25, vc26, vc27) and the initializer (tq20).
4. Index arguments of calls (vb08, vb22); a process read (va01); vc19.

## Gate (verified binary, probe surelog uhdm2rtlil svtests)

Prediction, written before the run: probe regressions=0 conversions=0,
only-fresh = 83 + 43 (the implementer's and the verifier's cases); surelog
no mover; uhdm2rtlil conversions=4 (genfor_local_unpacked_array_pattern_assign
and genscope_fifo_dyn_write, default and testflags); svtests no mover.

Result: exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=126 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers (uhdm2rtlil): genfor_local_unpacked_array_pattern_assign default and
testflags, genscope_fifo_dyn_write default and testflags, CMP_NOTEQUAL ->
CMP_EQUAL; both STRICT_EQUAL. Exactly the prediction; only-fresh 126 = the
implementer's 83 and the verifier's 43 cases.

## Content scan against control/4988b614e

Pairs with different content: 331 = 126 new probe rows (ONLY_SWEEP), 203
NOT_EQUAL, 2 STRICT_NOTEQUAL, 4 RAW_STRICT_EQUAL (equal). Not movers: the
surelog UVM-class rows (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard) and
ApbSlave, the uhdm2rtlil ibex rows and prim_lfsr_perm (both modes, 45 rows),
Tnoc (RAW_STRICT_EQUAL) and 157 sv-tests rows (UVM, chapter-16/18,
generated). The pristine binary rerun in this worktree on each row's own
command line against the gate's database, `uhdm-strictcmp --canon-fullname
2`: all 47 suite rows STRICT_EQUAL (Tnoc overflows the canonical walk and
is byte-identical), a spread sample of 32 of the 157 sv-tests rows (every
fifth) STRICT_EQUAL. They moved by the checkout path alone (the control ran
in the main checkout). No open row's content moved; no uhdm2rtlil row moved
bytes while staying not equal.

No independent second verifier: this is the verifier's record.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 692 to 696, built
in the main tree, against the binary of that head. Three held-out
cells (`landing/`) and the fourteen cases of the seven clause pairs,
default and `-elabuhdm`: every run exits 0, no object neither golden
nor the base has, no key of golden lost, no key above golden's and
the base's count. Order-free distance of the dumps to golden (base
to patched; golden's objects missing, base to patched), default /
elaborated:

| cell | default | elaborated |
|---|---|---|
| g01 array nets in generate-if, generate-for and nested blocks, read and written by continuous assignments and a port | CMP_FAIL to STRICT_EQUAL | STRICT_EQUAL, 190 to 178 |
| g02 select indices of a child's generate blocks: bit, part and nested selects, a block variable, an outer variable and a wire as index | 153 to 129 (26 to 26) | 465 to 441 (66 to 66) |
| g03 packed variables of type parameters (logic, a packed struct, `bit`) in generate blocks | 771 to 155 (100 to 18) | 1356 to 362 (146 to 26) |

The clause pairs read as the laws state; the first cases of the
three verifier abstentions (an enum net array, a block-local type,
an identifier bound) keep the base's bytes, as an abstention must.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil genfor_local_unpacked_array_pattern_assign
and genscope_fifo_dyn_write convert (default and testflags);
downstream genscope_fifo_dyn_write moves from DIVERGENT to
IDENTICAL; 126 new probe cases, all EQUAL; the Surelog suite and
sv-tests: no mover. Content scan against the sweep of the previous
head: the two converted rows; every other database is identical.
