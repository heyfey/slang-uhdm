# v11u777repro: verifier of pass 777

Base: the pushed head 6c761c7929 (passes 769, 771 to 776 landed); pass 777
moved onto it by the master (three-way merge, no conflict). Base binary:
the master's landing build of the head. Pins: slang v12.2, Surelog and UHDM
v1.96, uhdm2rtlil v0.71.4.

## Verdict

| law | verdict | what the verifier changed |
|---|---|---|
| § cloneMethodArgBindsRecvActual777 | ACCEPT-WITH-FIX | widened to the select kinds UHDM's producer takes (§ cloneMethodArgSelectKinds777v, `R11V777_SELARG_OFF`); predicate otherwise unchanged |
| cloneHomeShadowLoopVar777 | REJECT (cut) | code, switch `R11U777_SHADOWLV_OFF`, clause lines and LAW files removed; cases b02, b03 moved to tools/probe/r11u777repro/cases/B beside b01 |
| § cloneRecvArgOverForVar777 | ACCEPT | unchanged |

Why law 2 is cut: it types an object golden lacks. Golden's home object
of the loop variable is, in every view, the class listing's own ref_var;
ours mints a second ref_var (§ cloneLoopVarHomeObject183) and law 2 only
typed that mint (in its own placeholder's place). Measured here on b01,
both views: `ref_var 'succ' ^foreach_stmt` golden 4, base 5, patched 5
(parse; 8/9/9 elaborated); the law changed only the mint's ref_typespec and
erased its placeholder (`unsupported_typespec 'succ' ^ref_var`: golden 1,
base 4, patched 3). That is one key toward golden and no key above it, on
b01, the L cells and every one of the 21 rows. But it is a reference
written on an object golden does not hold, it converts no case, and pass
781 removes the object (with 781's law on, `R11U777_SHADOWLV_OFF=1` gives
the same bytes on every B cell, the master's measurement). Without it the
19 rows that reached the hopper stop at the `type` difference of that same
object (uvm_phase_hopper.svh 756 class_typespec against 758 placeholder),
as on the base for that object. The mint is pass 781's first cause, not
fixed here.

## Item 1: the merge and the rows

- Merge: the source lines of the moved patch equal the implementer's patch
  line for line; it reverse-applies on the tree. The rebased build:
  rebased.bin (md5 6b79791c...). Hunks sit where the implementer put them:
  law 1 in drainCloneArrayRecvArgMint193 (before law 193's array_var
  branch), law 3 in drainPaNameCopySrc38's 238 loop after the 744 skip,
  the state cleared at the drain's end with 238's and 744's.
- The 21 open UVM rows (control base775 command lines; Surelog never run):

| build | verdicts | first divergence |
|---|---|---|
| base | 18 CMP_FAIL, 3 CMP_EQUAL STRICT_NOTEQUAL actual | 19 rows: uvm_phase.svh 1782:29 `visited.exists(succ)` (golden ref_var visited, ours ref_var succ); 2 rows (many_to_one, pipelined_get_put): `edges_t` 443 typedef_alias |
| rebased (implementer's three laws) | same verdicts; 3 rows STRICT_NOTEQUAL depth | 6 hopper 758 depth (the mint), 8 `uvm_resource_types::rsrc_q_t` 1694:3, 3 logic_net `work@hdl_top`/`work@hvl_top` 3341, ac_config_db uvm_reg_map.svh 2245, param_vif_config_db uvm_misc.svh 162, 2 edges_t: the implementer's table reproduced |
| verified (law 2 cut) | same verdicts; 3 rows STRICT_NOTEQUAL type | 19 rows: uvm_phase_hopper.svh 756/758 type (golden class_typespec, ours the mint's placeholder); 2 rows edges_t 443 |

- Order-free key distance of all objects (kind, name, line:col, parent
  kind and name) to golden: rebased = base - 1 on every row (law 2's
  placeholder); verified = base on every row (laws 1 and 3 change bindings
  only, no object). Keys above golden's count that the base lacks: 0 on
  every row, both builds. No row is further from golden than the base.
- Bytes: verified = rebased with `R11U777_SHADOWLV_OFF=1` on all 21 rows
  (two binaries, one md5 per row: the select fix does not reach the rows);
  verified with `R11U777_OFF=1` = the base's bytes on all 21 rows.
- Sampled rows: see the sample table below.

## Item 2: law 1 on a held-out grid

Grid (tools/probe/v11u777repro/cases G, H, K, X; equal ones moved to
tests/probe/v11u777repro/cases): one template (an out-of-body method of a
class in package `up`, a class-typedef `ph`-keyed set `visited` and an
int-keyed set `iv` as locals, formals `ph from, int fi`, an importing
package `ap`); each cell one body line and at most one declaration. H =
the same cells without the importer. Generators gen_g.py, gen_k.py;
argument bindings read by argbind.py (golden / base / patched per argument
reference of every method call), both views.

What golden does in the importer's copy, and the law (verified binary):

| axis | cells | golden | base | verified |
|---|---|---|---|---|
| method: exists / first / next / last / prev (ref arg) / enum `next(fi)` | g15, g20-g23, k03 | receiver's actual | own binding | = golden, EQUAL |
| statement call delete, push_back, insert; size/num/atoi without arg | a05, a15, g28, g29, g39, g46, g47, g49 | (no override seen) | equal | bytes kept |
| void cast, in a return, argument of another call | g24, g25, g26 | receiver (g24: equal both) | | EQUAL |
| class has a TASK named `first` / a FUNCTION named `exists` | k01, k02 | receiver | own | EQUAL |
| argument: property, base-class property, package variable, parameter, enum constant, `this`, function name | g01-g06, k24 | receiver | CMP_FAIL / own | EQUAL |
| argument: formal, local, loop variable, two args of one name | g14, g15, g34, g16 | receiver | own (g16 already) | EQUAL |
| argument: constant, operation, call, cast, member (hier_path), `null` | g08, g09, g12, g57, g11, g07 | keeps | equal | bytes kept |
| argument: bit select (unpacked, packed) | g10, k32 | receiver | own | EQUAL |
| argument: part select, indexed part select, multi-index select | g13, k33, k34, k30, k31 | receiver | own | EQUAL only with the fix (below) |
| same selects inside a concatenation / operation | k35, k36 | keeps | equal | bytes kept |
| argument `up::gi` (package-scoped) | g58 | receiver | own | own (gap, earlier divergence) |
| receiver: local class typedef assoc, plain assoc (array_var, law 193), queue, dynamic array, ref formal, formal, enum var, struct member, package variable, `this.m` property, other object's property, a class property | g34, g40, g51, g55, x07, x08, k03, k04, g44, k21, g43, g42 | receiver / 193 mint / unbound | | EQUAL where the base was not; equal cells keep bytes |
| user method on a local / formal / property / `this` / chained handle / super / class scope; output formal arg; randomize(arg); other class's task in a task | g16-g19, g35, g36, g53, k06, k11, k23, k14, k05, k07 | receiver (already by § hierCallArgTakesBase39) | equal | bytes kept |
| placement: static method, task body, chain importer (bp imports ap), module importer, in-body, package function | x02, x03, x06, x05, x01, x04 | | | EQUAL (x02, x03, x06); x05 equal both; x01, x04 other first divergences, law silent |
| no importer | H twins | own binding | equal | bytes kept |
| elaborated view | every cell | | | moved cells STRICT_EQUAL before and after; dump lines toward golden |

Coverage: of the cells where golden writes the receiver's actual onto an
argument in the copy and the base does not (45 cells), the implementer's
law reproduces 40, the verified one 45 (the five select cells); g58 is
the one cell left (package-scoped argument: its name and our binding
differ, golden's clone-time binding was empty; its home listing diverges
earlier at the reference's name). Argument references the patched build
moved away from golden: 0 (argbind, every cell, both views).

a10 ("already right"): golden binds `a` of `t.f(a)` to the class_var `t`
in the copy; the base writes it by § hierCallArgTakesBase39 and the law
skips it (bound to the receiver already).

### The fix: § cloneMethodArgSelectKinds777v (R11V777_SELARG_OFF)

UHDM's `method_func_call::DeepClone` takes every argument
`any_cast<ref_obj*>` accepts: bit_select, part_select,
indexed_part_select and var_select all extend ref_obj in UHDM's model.
The law took ref_obj and bit_select only, so `iv.exists(bv[3:0])`,
`iv.exists(bv[fi +: 2])`, `iv.exists(md[fi][0])` and a property's part
select kept their own binding where golden binds the receiver (STRICT
actual on the base and on the implementer's build). The fix admits the
three kinds under the same clause (named, unbound or bound to its own
name). Pairs: K/k33 against K/k35 (`{bv[3:0]}`, golden keeps), K/k31
against K/k36 (`md[fi][0] + 1`, golden keeps). g13, k30, k31, k33, k34 go
to STRICT_EQUAL in both views; k35, k36 keep the base's bytes.

## Item 3: law 3 and the neighbours

- e01 converts, e02 keeps bytes; held-out: g33 (string getc of a for
  variable), g37 (exists of a for variable on a ref_var receiver), k27
  (nested for loops), k28 (`s.substr(i, i)`), k29 (exists(i) and
  `la[i + 1]`) STRICT_EQUAL; g38 (`exists(i + 1)`) keeps bytes.
- Byte scan, base against verified, both views, 2241 probe cells: every
  cell of passes 184, 193, 238, 753, 774 (r11u, v11u), r11u244, r11u248,
  v11u238, v11u244, v11u252, v11u258, v11u265, plus every probe cell with
  a wildcard import, a subroutine and a method call (fenced list). Moved:
  tools/probe/r11u774repro X/x01 (STRICT_NOTEQUAL actual to STRICT_EQUAL
  parse; elaborated equal both) and tools/probe/v11u252repro VR/vr02
  (CMP_FAIL to STRICT_EQUAL parse; CMP_FAIL to STRICT_NOTEQUAL fullname
  elaborated: a constraint's full name, a field the walk reaches now).
  Both: key distance unchanged, no new key. Exit status: 0 on both
  binaries everywhere except 5 cells slang rejects on both (rc 3 or 4,
  the same on the base).

## Item 4: what bounds law 1

The call is a method_func_call element of a hier_path inside a
wildcard-import clone subroutine (§ 16's registry); the receiver is the
element before it, a ref_obj or bit_select bound to an object that is not
an array_var (law 193's branch) and not a ref_var element (UHDM reads the
last path element with `any_cast<ref_obj*>`, which a ref_var is not:
ref_var extends variables); the argument is of a ref_obj kind, named, not
claimed by law 184, unbound or bound to an object of its own name. The
state `cloneArgTookRecv777` is filled only under `R11U777_FORARGRECV_OFF`
unset, read and cleared in drainPaNameCopySrc38, which has no early
return. Objects: patched and base object lists (kind, name, span, parent
kind) are identical on every cell laws 1 and 3 move; 0 cells with a key
above both golden and the base; 0 parentless objects added (163 cells,
both views).

## Item 5: y01, y02

- y01 parse: every argument of a method call in the two copies (ap, bp)
  takes golden's binding: `visited.exists(succ)`, `visited.first(key)`,
  `visited.next(key)` to ref_var visited; `path.substr(i, i)` both `i` to
  io_decl path; `seen.exists(m_kids[i])` (a ref formal receiver, bit
  select argument) to io_decl seen. CMP_FAIL before and after; the strict
  walk past stage one moves from `succ` 24:27 to the `list_t`
  array_typespec copy in scan (cause C's family). Elaborated: the same
  first divergence before and after, objects 2122 to 2119 (golden 2066).
  The in-body twin `v.exists(x)` (elaborated: golden array_var v, ours the
  193 mint) is unchanged.
- y02: `seen.exists(succ)` in deep's copy takes ref_var seen (golden).
  The home loop-variable objects of count (bare) and deep (dotted): the
  minted object and its placeholder, as on the base (law 2 cut);
  STRICT_NOTEQUAL type at count's home object in both views, as the base.

## Item 6: the Surelog error

Minimal source (bug/b5 in the scratch, kept out of the tree):

    package up;
      class ph;
        bit m_set[int];
        extern function int walk(int x);
      endclass
      function int ph::walk(int x);
        return m_set.exists(x);
      endfunction
    endpackage
    package ap;
      import up::*;
    endpackage
    module top;
      up::ph o;
      initial begin o = new; $display(o.walk(1)); end
    endmodule

`surelog -parse -elabuhdm -nobuiltin`: `[ERR:UH0725] dut.sv:7:12:
Unresolved hierarchical reference "m_set.exists".`, exit 4. Controls,
each clean (exit 0): without package ap; the method in-body; `this.m_set`;
parse view only. Not tied to `protected`, to the key type or to the
built-in: a user method on a handle property (G/g18 `m_nxt.f(fi)`) gives
the same error. LRM 1800-2017 8.24 (an out-of-block method body resolves
names in the class scope) with 7.9.3 (`exists`); a wildcard import (26.3)
does not change resolution in the class's own package.

## Item 7: --parent

On the cells uhdm-cmp reads equal on the base, the `--parent 3` count
rises on 33 cell-modes; every rise is the walk going past the base's
earlier stop (the base's walk diverged at the argument's actual, the
verified one reads the rest of the copy and meets the same parent
differences the home listing already shows). Laws 1 and 3 write no parent
and add or remove no object (object lists identical, base against
patched).

## Switch-off identity (163 cells, both views)

- `R11U777_OFF=1`: base bytes on 163/163 cells and 21/21 rows.
- `R11U777_RECVACTUAL_OFF=1 R11U777_FORARGRECV_OFF=1`: base bytes 163/163.
- `R11V777_SELARG_OFF=1`: the rebased build's bytes (law 2 off) 163/163.
- `R11U777_RECVACTUAL_OFF=1`: rebased with the same switch (law 2 off)
  163/163.
- `R11U777_FORARGRECV_OFF=1`: same 158/163; the five select cells differ by
  the fix alone, as they must.

## Residues

1. The minted home ref_var of a shadowed loop variable (b01, L cells,
   19 rows): pass 781.
2. `uvm_resource_types::rsrc_q_t` 1694 (8 rows), logic_net full name (3),
   uvm_reg_map.svh 2245, uvm_misc.svh 162, edges_t (2): the implementer's.
3. g58: a package-scoped argument (named gap, A line).
4. L/l06, L/l13: a local shadowing the loop variable of a fixed-size
   array (golden the local's int_typespec, ours the array_typespec):
   not law 2's shape.
5. K/k22: a local of a package array typedef in the copy (typedef alias).

## Gate and content scan

Prediction, written before the gate (verified.bin, md5 834c8ef9...):
probe `regressions=0`, no conversion and no change among the baseline's
rows, only-fresh = the pass's 12 cases (tests/probe/r11u777repro A, E)
plus these 36 (tests/probe/v11u777repro), all STRICT_EQUAL; surelog and
uhdm2rtlil: no mover (the suite UVM rows keep the base's bytes); svtests:
no status mover (the three STRICT_NOTEQUAL rows stay STRICT_NOTEQUAL, from
`actual` at 1782 to `type` at the hopper 756). Content scan against the
control base775: the 21 UVM rows of sv-tests (bindings only) and this
pass's own probe cases; nothing else.

Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`,
verified.bin), exit 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=48 only-committed=0`
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- svtests: `regressions=0 conversions=0 changes=3`: uvm_messaging_example,
  uvm_priority_arbitration, uvm_priority_grab_lock `STRICT_NOTEQUAL
  differ:actual(3) -> STRICT_NOTEQUAL differ:type(1)` (status kept; the
  1782 binding fixed, the walk stops at the mint's typespec at the hopper
  756). The one TIMEOUT row is the baseline's.
- As predicted. No uhdm2rtlil row moved bytes in content.

Content scan against control base775 (the tree's uhdm-strictcmp): 69
moved = 48 ONLY_SWEEP (the pass's 12 cases and these 36) + 21
STRICT_NOTEQUAL `actual` (the 21 open UVM rows of sv-tests; content equal
to the row runs above, read against golden: the argument bindings of the
importer copies move to golden's, keys equal to the base's, no key above
golden's count). RAW_STRICT_EQUAL: t07_nested_struct_dag16 and tnoc, the
two of every scan. Nothing else.

## Verifier's slips

- b02 and b03 were moved with `mv` before the master's note asked for
  Write plus a removal call.
- One compound command held a stray `rm -f /dev/null`; it failed for want
  of permission and removed nothing.
- The content scan ran with the tree's own uhdm-strictcmp (the variable
  the script reads is `UHDM_STRICTCMP`, not the one I set).

## Landing check (master, land-change 1a)

The verifier's base was the pushed head, so the verified patch
applies on the head directly: no conflict, the line counts of the
three sources equal the patch's and each file equals the
verifier's tree. On the landing binary, against the landing
binary of the head, both modes, every run of our binary exits 0:

- The 48 equal cases of this pass (12 of the implementer, 36 of
  the verifier): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`. z01
  (an out-of-body method with a local set, a queue and handles:
  `exists`, `first` and `next` with a ref argument, a string's
  `substr` with a for-loop variable twice, a `ref` formal
  receiver, an in-body twin; two importing packages, one of which
  imports the other) stays not equal and moves nearer golden
  (order-free distance 346 to 314 parse, 566 to 536 elaborated;
  no key lost, none above golden's count): every method-call
  argument in both importers' copies takes golden's binding; its
  next difference is the copy of the `list_t` typedef, the family
  of the `edges_t` residue. z02 (loop variables shadowed by locals
  over a bare and a dotted array, with method calls on them) keeps
  its key counts and moves by the binding of `seen.exists(succ)`
  to the receiver (the dump's distance to golden falls by four
  lines in both views); its first difference stays the home
  object of the shadowed loop variable, the residue pass 781
  holds.
- 85 further held-out cells of passes 745 to 776 and seven pair
  cells of pass 750: the control's bytes in both modes. No cell
  holds an object neither golden nor the head has.

### The landing gate

One full gate for passes 777 and 778 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: its 48 cases fresh and
EQUAL, and three UVM rows of sv-tests that keep their status
(uvm_messaging_example, uvm_priority_arbitration,
uvm_priority_grab_lock: STRICT_NOTEQUAL at `actual` before, at
`type` now: the bindings of the method-call arguments are
golden's, and the first difference left is the home object of the
shadowed loop variable). The gate's 38 probe conversions are pass
778's. Content scan against the head's sweep: beside both passes'
cases and pass 778's conversions, content moved in the 21 open
UVM rows of sv-tests (this pass: bindings toward golden, key
counts the head's by the verifier's tables); nowhere else.
