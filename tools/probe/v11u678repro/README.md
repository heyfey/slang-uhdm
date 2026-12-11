# Pass 678, verifier (v11u678repro)

Verifier of pass 678 (implementer: tools/probe/r11u678repro), slot B, base
91559a297 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). The
implementer's binary was taken as built (md5 f7974f672c9698c615a51af63eef4dea,
the frozen rebased.bin); the verified binary carries one fix of the
verifier's (below).

Direction in every diff: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Verdict per law

| law | verdict |
|---|---|
| § pvIfacePortNestedView678 | ACCEPT-WITH-FIX: abstains for a parameterized nested interface (§ pvNestedViewParamAbstain678v) |
| § modAliasStructNetBindsBase678 | ACCEPT |
| § genIfLevelKept678 | ACCEPT (one named residue, a base cause) |

## The fix: § pvNestedViewParamAbstain678v (R11V678_NESTPARAM_OFF)

Site: `src/ModuleEmit.cpp`, `nestedViewHasParam678v`, called in the
predicate of § pvIfacePortNestedView678 (emitInterfaceInstance's port
loop).

What broke (the master's held-out cell lc678 n02, and v11u678repro N n10,
n12, n13, n14): the nested view `work@top.c0.t` of a PARAMETERIZED
interface `T #(parameter W = 2)`. The view is built through
emitInterfaceInstance with a port view set, so § modportPortViewParamDef164
replaces its param_assign Lhs by the parameter shared with an earlier port
view (pvShared164). The strict walk is then golden's (n02, n10 read
STRICT_EQUAL: golden's Lhs is an object the walk already visited, and so is
ours). But the view's own copy of `W` stays in the file: the Rhs
constant's int_typespec hangs under the copy's ref_typespec, and the save
keeps the parent chain of every object it keeps. Key counts in n02, default
and elaborated alike: `parameter 'W' ^interface_inst 't'` golden 0, base 2,
patched 4; `ref_typespec ^parameter 'W'` 3/5/7; `int_typespec
^ref_typespec` 4/8/10 (uhdm-dump lists them after `\_weaklyReferenced:`).
The base leaves the same copy for every port view (`parameter 'N'
^interface_inst 'i'` base 2, golden 0): the nested view added more of it.
This is Tnoc's growth (its nested `types` views are of a parameterized
interface).

Tried first and dropped (measured): (1) binding the nested view's Lhs to
the definition's own parameter made n02, n10, n12, n13 STRICT_NOTEQUAL
depth (golden's Lhs is not the definition's: the walk expands it there);
(2) unparenting the dead copy at the sharing site left it in the file (the
int_typespec the constant reaches is bound after the emission, so the
chain is formed later). A fix of the copy needs the late typespec binding
traced; that is the base's surplus for every port view and outside this
pass.

The fix: the law abstains when the nested interface declares a parameter
(a value or a type parameter, in its port list or body). There the cell is
the base's bytes. Golden builds the view there too, so this is a named
residue (N n10, n12, n13, n14, lc678 n02, the implementer's d07, moved from
tests/probe to tools/probe/r11u678repro/cases/D/d07_T_param because it now
reads CMP_FAIL, the base's verdict). No target is lost: the nested
interfaces of iface_port_void_method_member_write (`types`) and of
jeras_tcb_gpio carry no parameter.

Pair: N n11_tnoparam (built, STRICT_EQUAL both modes) against n10_tparam
(the same file with `#(parameter W = 2)` on T; abstained).

## The master's notes, settled

1. lc678 held-out cells (pristine against verified, both modes; gn/gp =
   dump lines golden-patched / golden-pristine):

   | cell | default | elaborated | reading |
   |---|---|---|---|
   | n01 | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL | no surplus key |
   | n02 | CMP_FAIL -> CMP_FAIL (base bytes) | same | abstained (parameterized T, I): the surplus above is gone with it |
   | n03, n04 | -> STRICT_EQUAL | -> STRICT_EQUAL | no surplus key |
   | n05 | 263 -> 163 lines | 272 -> 172 | moved: the nested view `t` under c0 (receiving through `I.mp`) and c2 (unused view), with the port `t` on the views `i`; left: J's modport-typed own port `T.m t` (the implementer's abstention d05). Nothing above golden: oo_n = 0 both modes |
   | g01 | 108 -> 8 | -> STRICT_EQUAL | the 8 lines: the ELSE survivor u1's `work@top.u1.e.o` ref lacks the vpiActual `logic_net work@top.u1.o` (base too: pass 48's replaced arm), and the order of three logic_typespecs after `\_weaklyReferenced:` |
   | g02 | 12 = 12 (untouched) | untouched | the arms are UNNAMED (`else if` is not a block arm; the final plain `else begin` is unnamed): outside the law by its clause "the arm is named" (pair g10 / g12); the 12 lines are the base's (an unbound q ref, the gen-scope variable typespec parent below) |
   | g03 | 626 -> 58 | 1196 -> 292 | NOT a double write. The seven keys above golden and base are a key collision: `u0.gb` (B=1, THEN survivor) is now golden's level (`work@top.u0.gb.z`, its cont_assign: golden 4/1, ours 3/1 mentions), and `u1.gb` (B=0, the first item takes no block) is the base's residue: golden writes NOTHING for that arm (pass 48's stated, not implemented case), base and verified both write `u1.gb` byte for byte the same. Keyed by (kind, name, line, parent kind) the two levels are one key: golden 1 (u0), base 1 (u1), patched 2. The one more parentless logic_typespec is u0.gb.z's: the residue below |
   | s01 | 39 -> 3 | 39 -> 3 | every net binds golden's struct now; the 3 lines are `vpiNetType:1` on the three explicit `wire` struct nets (base) |
   | s02 | 80 -> 50 | 82 -> 52 | n1 (`la_t`) and the program's `g.n` (`ga_t`) bind golden's `pk::ps_t` / `gs_t` now; n2 (`pk::pa_t` via `lb_t`) keeps `lb_t`: the vm07 abstention (golden binds pk::pa_t's clone); n3 equal before and after; `u.n` is a logic_net in ours (base: an interface net written through a hierarchical name) |
   | s03 | 389 -> 363 | 511 -> 485 | c0.n, c1.n, c0.uv, c1.uv bind golden's `s_t` / `us_t` now; c0.na and c0.nu were golden's already; c1.na and c1.nu are missing in ours (base: the overridden instance's arrays of the alias) |

2. Golden's weakly referenced copies: the top-level objects after
   `\_weaklyReferenced:` (counted g/p/n) move toward golden in every G and
   T cell of the grid, both modes (for example G g36 elaborated 28/13/28,
   g38 30/27/30); no cell holds fewer of golden's objects than the base
   (lcobjects go_n <= go_p in all 131 cells, both modes). The one cell
   above golden's count, g43 elaborated 20/18/21, holds golden's `gb` and
   `gb.z` objects the base lacked plus an extra weak `gen_scope_array` /
   `gen_scope gb.t` (the elaborated second copy); it reads STRICT_EQUAL.

3. § genIfLevelKept678 against pass 48's law: attack cells (all one
   instance unless said; P = pristine, N = verified):

   | cell | default | elaborated |
   |---|---|---|
   | g31 THEN branch an if-else chain | CMP_FAIL -> STRICT_EQUAL | -> STRICT_EQUAL |
   | g32 first item a generate-for | STRICT_EQUAL = (law silent) | = |
   | g33 first item a case | STRICT_EQUAL = | = |
   | g34 an assign first, then the if | STRICT_EQUAL = | = |
   | g35 two if-generates in the arm | -> STRICT_EQUAL | -> STRICT_EQUAL |
   | g36 the arm under a generate-for (3 iterations) | -> STRICT_EQUAL | -> STRICT_EQUAL |
   | g37 in a program | untouched (golden elaborates no generate in a program) | untouched |
   | g38 module twice, THEN and ELSE survivor | -> STRICT_EQUAL | -> STRICT_EQUAL |
   | g39 interface twice, THEN and ELSE survivor | -> STRICT_EQUAL | -> STRICT_EQUAL |
   | g40 interface, plain arm without an if (base cause) | CMP_FAIL = | STRICT_EQUAL = |
   | g41 interface, THEN survivor plus `assign z = v` | 78 -> 6 lines | -> STRICT_EQUAL |
   | g42 g41 without the assign | -> STRICT_EQUAL | -> STRICT_EQUAL |
   | g43 module, THEN survivor plus `assign z = v` | -> STRICT_EQUAL | -> STRICT_EQUAL |

   The older cases (passes 48, 95, the interface if-leaf collapse): the gate
   below names the probe rows that moved; none regressed. The ELSE survivor
   stays on pass 48's side (g22, g38 u1, g39 u1).

   Named residue (base cause): a variable of the kept arm that a
   continuous assignment drives (`logic z; assign z = v;`): golden parents
   its logic_typespec under the variable, ours leaves it unparented
   (§ contAssignLhsTsUnparented134 runs in every generate scope); in an
   interface golden also leaves the Rhs `v` unbound. The base writes the
   same in g40 and in G g32, g34 (pristine = verified). The law writes
   golden's object; its parent is the base's model (g31, g41, g43, lc678
   g03: one parentless `logic_typespec` above the base each, the only
   flags of the grid besides the g03 key collision and T t43).

4. § modAliasStructNetBindsBase678:
   - pair for "the net is in the alias's own definition": T t51_net_in_iface
     (`hdr_t m` declared in the interface: binds the struct, STRICT_NOTEQUAL
     -> STRICT_EQUAL both modes) against t52_net_in_child_via_port (the same
     declaration in the module through `typedef t.hdr_t hdr_t;`: golden keeps
     the alias, untouched, STRICT_EQUAL both). The t24 | or01 pair of the
     implementer differs in more than the property; t51 | t52 replaces it.
   - t50 (`typedef t.hdr_fields_t hdr_t;`, a single hop to the interface's
     struct through the port): untouched, STRICT_EQUAL: the foreign-scope
     abstention is golden's boundary for a one-hop chain too.
   - vm07 (the chain leaves at a package ALIAS): t49 (`typedef p::pa_t a_t`)
     untouched, the base's STRICT_NOTEQUAL fullname; s02's n2 the same:
     golden binds an unparented clone of the package alias. Named residue.
   - package then module (t40, `typedef p::s_t a_t; typedef a_t b_t;`):
     STRICT_NOTEQUAL -> STRICT_EQUAL both modes. Module then generate block
     (t41): untouched (the implementer's t15 abstention, base).
   - compilation unit: t42 (alias at $unit) untouched; t43 ($unit struct,
     module alias) moves the alias's struct_typespec parent from none to
     the module (golden's parent; golden's line 1:9 against ours 3:11 is
     the base's), nothing above golden (oo 3/3, go 4/4).
   - class alias (t48, `C::a_t n`): untouched. Enum and vector alias beside
     a struct alias (t44): only the struct net moved (go 19 -> 17).
   - non-ANSI port of the alias type (t45) and a function formal (t46):
     STRICT_NOTEQUAL -> STRICT_EQUAL both modes.
   - `wire a_t n = i;` in a module instantiated twice (t47): untouched; ours
     writes a struct_var for a net declaration assignment (base cause).

5. The content movers and Tnoc: see "Movers" below.

6. The implementer's worktree held only the patch and the regenerated
   tests/LAWS.md. Every case under tests/probe/r11u678repro reads
   STRICT_EQUAL in both modes on the verified binary except d07_T_param
   (abstained by the fix, moved to tools/probe/r11u678repro/cases/D).

## Switch-off identity (131 cells: implementer's, master's, verifier's)

With `R11U678_OFF=1` (default and elaborated), and with the three law
switches set together, the verified binary writes the pristine binary's
bytes in 131 of 131 cells. With `R11V678_NESTPARAM_OFF=1` it writes the
implementer's binary's bytes in 131 of 131.

## Grid axes (verifier's cells)

N: parameter present/absent on the nested interface (n10/n11), a value
parameter overridden at the instance, a typed and a sized parameter, a
type parameter (n13), an expression default and a localparam (n14), two
receiving ports of one module (n14), the receiver under a generate-for of
three iterations (n12).
G: the first item of the kept arm (if-else chain, generate-for, case, an
assign first, two if-generates), the arm under a generate-for, a program,
module and interface instantiated twice with the THEN and the ELSE branch
taken, with and without a continuous assignment in the arm.
T: chain across scopes (package then module, module then generate), the
compilation unit, a class, a package alias in the chain, enum and vector
aliases beside, a non-ANSI port, a function formal, `wire` with an
initializer, two instances with different parameters, the net in the
interface against the net in the module through the interface port.
Not varied: a nested interface connected through an interface array
element or a modport (the implementer's abstentions d12, d14 cover them).

## Gate

Prediction (before the run): probe: the implementer's 13 conversions and
the change of r11u484 RV rv23 (none of them has a parameterized nested
interface); plus the verifier's new cases as fresh. surelog: no mover.
uhdm2rtlil: the three targets in both modes (6 conversions). svtests: no
conversion; possible content moves in rows with an interface that has an
interface port or a named plain-else generate arm.

Result (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`, exit 0):

- probe: regressions=0 conversions=13 changes=1 only-fresh=87. The
  conversions are the implementer's 13 (r10earl48 a1, a3; r10earl95
  g5_hop95; v11u134 grid/ca15; v11u260 VC vc07; v11u442 VM vm02; v11u484
  VM vm02, vm04, vm05, vm06, vm13; v11u530 GI g_iface; v11u574 gs
  s05_iface); the change r11u484 RV rv23 fullname 22 -> 5. Fresh: the
  implementer's 70 gate cases and the verifier's 17.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=6 (TypedefAlias,
  iface_port_void_method_member_write, jeras_tcb_gpio, both modes).
- svtests: regressions=0 conversions=0 changes=0.

Prediction met: every mover is a row the pass names.

## Movers (object-key distance to golden, control sweep of 91559a297
## against the verified gate; oo = keys of ours golden lacks, go = keys of
## golden ours lacks; "above" = keys whose count is above golden's and the
## control's both)

| row | mode | control oo/go/sum | verified oo/go/sum | above |
|---|---|---|---|---|
| Earlgrey_0_1 | default | 9980/23686/33666 | 9918/23066/32984 | 0 |
| Earlgrey_0_1 | testflags | 13971/28349/42320 | 13847/27171/41018 | 0 |
| Tnoc | default | 340153/758353/1098506 | 340153/758353/1098506 | 0 |
| Tnoc | testflags | 340137/758340/1098477 | 340137/758340/1098477 | 0 |
| ibex_pmp | both | 648/1338/1986 | 400/842/1242 | 0 |
| iface_actual_child_port_name_outer_genscope | both | 44/37/81 | 44/7/51 | 0 |
| iface_actual_named_like_child_port | default | 14/22/36 | 14/2/16 | 0 |
| iface_actual_named_like_child_port | testflags | 14/38/52 | 14/2/16 | 0 |
| iface_array_port_elem_member_elem_read | both | 10/21/31 | 10/16/26 | 0 |
| the three targets | both | | equal | 0 |

Tnoc stands where the base stands (its nested views are of a
parameterized interface: abstained), so the implementer's growth is gone.
Golden's nested `types` views in Tnoc hold, like n02's, no vpiParameter and a
param_assign whose Lhs the walk has already visited.

Weakly referenced top-level objects of the three targets (golden / verified
/ control): the verified file holds as many of golden's as the control or
more in every kind (iface_port_void_method_member_write interface_typespec
8 / 8 / 7); the gaps left are the control's (TypedefAlias enum_typespec
2/0/0, logic_typespec 12/10/10; jeras int_typespec 37/33/33).

## Content scan (verified gate against the control sweep of 91559a297)

pairs with different bytes 55513: STRICT_EQUAL 55191, RAW_STRICT_EQUAL 4,
ONLY_SWEEP 87 (the new probe cases), STRICT_NOTEQUAL 15, NOT_EQUAL 216.

- STRICT_NOTEQUAL: the 13 probe conversions and the change rv23 (11 rows
  listed; the three r10earl rows read NOT_EQUAL), TypedefAlias in both modes
  (a conversion), ApbSlave in both modes (the known column noise).
- Real movers in open rows, every one named by the implementer and read in
  "Movers" above: Earlgrey_0_1 (both modes), ibex_pmp,
  iface_actual_child_port_name_outer_genscope,
  iface_actual_named_like_child_port,
  iface_array_port_elem_member_elem_read (uhdm2rtlil, both modes: the rows
  whose bytes moved while the verdict stayed not equal, where a downstream
  verdict can move). All nearer, no key above golden's and the control's.
- Tnoc is not in the list: its content is the control's.
- Checkout-path noise: the 201 other pairs (156 sv-tests rows, the ibex
  rows but ibex_pmp, prim_lfsr_perm, SimpleUVM, MiniAmiq, SeqDriver,
  Scoreboard, ApbSlave) were rerun with the PRISTINE binary in this
  worktree on each row's own command line: 201 of 201 read STRICT_EQUAL
  (`uhdm-strictcmp --canon-fullname 2`) against the verified gate's
  database. The pass did not touch them.

## Files

- patch: r11u678.verified.patch in the campaign's patches directory (the
  implementer's patch with the fix, d07 moved to tools/probe, the
  verifier's cases, README and CLAUSES; no results/, no tests/LAWS.md)
- verified binary md5 eb6157f10e6b7adb368f7ea5b16bc58e

## Landing check (master, land-change 1a)

The verified patch on the head after pass 671 with pass 679 applied
(the two passes share one landing gate), landing binary against the
landing binary of pass 679: 11 held-out cells (`landing/`) and the
first pair of every clause table, 19 cells, both modes. Every run
exits 0 and no cell is further from golden. Default mode: 7 convert
to STRICT_EQUAL, 3 stay equal and 9 stay open. Elaborated mode: 8
convert, 4 stay equal and 7 stay open. No cell holds fewer of
golden's objects than the base, none a new object without a parent
that golden does not have the same way; reached objects beyond
golden over all cells 124 to 100. One cell holds keys above
golden's and the base's count, named: `landing/g03` (seven keys,
both modes; golden's objects missing 24 to 1 and 38 to 1). The
interface is instantiated twice: the else arm of the instance whose
if-generate takes its THEN branch is now golden's level, and the
arm of the other instance, where golden writes nothing, is the
base's object, written byte for byte as before; the two share one
key, so the count stands one above golden's and the base's (the
verifier's "g03" paragraph).

### The landing gate

Full gate on the landing binary of pass 679 and this pass together
(one gate for the two passes), exit 0, regressions=0 on all five
stages. Of this pass: uhdm2rtlil 6 conversions (TypedefAlias,
iface_port_void_method_member_write and jeras_tcb_gpio in both
modes); downstream: TypedefAlias, jeras_tcb_gpio and the open row
ibex_pmp from EQUIVALENT to IDENTICAL. Surelog and sv-tests: no row
changed. Probe: 87 new cases, all equal; 13 older cases convert
(r10earl48 a1, a3, r10earl95 g5_hop95, v11u134 ca15, v11u260 vc07,
v11u442 vm02, v11u484 vm02, vm04, vm05, vm06, vm13, v11u530
g_iface, v11u574 s05_iface) and r11u484 rv23 moves nearer. Content
scan against the control sweep: the converted rows and five open
rows, all nearer in both modes by keys: Earlgrey_0_1 33666 to
32984, ibex_pmp 1986 to 1242,
iface_actual_child_port_name_outer_genscope 81 to 51,
iface_actual_named_like_child_port 36 to 16,
iface_array_port_elem_member_elem_read 31 to 26 (default mode).
