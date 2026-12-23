# Verifier of pass 674 (v11u674repro)

Base 046327d5c (Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). The
implementer's patch applied as it left it (its final binary, md5 checked
against the frozen copy); one fix of the verifier on top of it.
Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § pkgSelIdxProcLocalUnboundGen674 | R11U674_PKGSELLOCAL_OFF | ACCEPT |
| § pkgParamSelIdxSelComputedName674 | R11U674_PKGSELSELNAME_OFF | ACCEPT |
| § ifaceArrConnNetMinted674 | R11U674_IFARRCONNNET_OFF | ACCEPT-WITH-FIX (§ ifaceArrConnWrittenActual674v, R11V674_IFARRWRITTEN_OFF) |
| § ifaceArrUdpShapedNoDefListing674 | R11U674_IFARRUDP_OFF | ACCEPT |

### The fix: § ifaceArrConnWrittenActual674v (src/ModuleEmit.cpp, emitModuleArray)

The break (the master's held-out cell a01, `pif ps[2] (.*)` after `pif
pn[2] (.t(t))`): the definition's module_array `ps` listed a port `t`
with a HighConn ref_obj `t` bound to the connection-site net `pn` minted.
Golden lists ONE nameless port whose HighConn is the constant `.*`
(`vpiDecompile:.*`, `STRING:.*`); the base listed nothing. Two keys above
golden's and the base's count (idnew 2: `port t ^module_array ps`,
`ref_obj t ^port t`), objects beyond golden 12 -> 14. The same for an
implicit named `.t` (w06: golden lists port `t` with NO HighConn, ours
added a HighConn) and for `.*` written before the minting array (w09).
The law now lists the port only for a WRITTEN actual (an ordered
connection, or a named one with a parenthesized actual); an implicit `.t`
and a `.*` keep the base's listing. After the fix: a01 idnew 0, objects
beyond golden 12 / 12 (the base's), 873 dump lines from golden (base 930,
implementer 876); w06, w07, w09 nearer than the base by 3 objects, no
object neither golden nor the base has.

## The master's 11 held-out cells (lc674), base -> verified binary

| cell | default | --elabuhdm | objects (golden/base/ours), beyond golden base/ours |
|---|---|---|---|
| a01 | CMP_FAIL -> CMP_FAIL (930 -> 873 lines) | CMP_FAIL -> CMP_FAIL (1094 -> 1037) | 612/494/503, 12/12, idnew 0 (implementer: 505, 12/14, idnew 2) |
| a02 | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL | 403/408/403 |
| a03 | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL | 788/846/788 |
| a04 | CMP_FAIL -> STRICT_NOTEQUAL line | CMP_FAIL -> STRICT_NOTEQUAL line | 556/553/556 |
| a05 | STRICT_EQUAL (both) | STRICT_EQUAL (both) | unchanged bytes |
| k01 | CMP_FAIL -> CMP_FAIL (90 -> 88) | CMP_FAIL -> CMP_FAIL (734 -> 732) | 316/322/322 |
| k02 | STRICT_EQUAL (both) | STRICT_EQUAL (both) | unchanged bytes |
| k03 | STRICT_NOTEQUAL fullname (base bytes) | the same | |
| k04 | STRICT_NOTEQUAL fullname (base bytes) | the same | |
| k05 | CMP_FAIL -> STRICT_EQUAL | STRICT_EQUAL (both; bytes moved) | 357/357/357 |
| k06 | STRICT_NOTEQUAL fullname (base bytes) | the same | |

Every run exits 0; no cell is further from golden than the base; no key
above golden's and the base's count; no new unreached object.

- **k03, k04, k06 (settled).** Every package-parameter select in the
  three cells is an OPERAND of `^` (`y[r] = y[r] ^ tp::TBL[k]`), and
  golden parents that select at the operation and BINDS the loop variable
  (k06: `ref_obj work@top.u0.g[0].k` -> `int_var work@top.u0.g[0].k`, in
  all six elaborated iterations; k03 and k04 the same). So golden does not
  leave it unbound in the operand form: the law's "held, not an operand"
  reading is golden's, not the exporter's arm. Golden's boundary is where
  it parents the select: at the parameter for a right-hand side, a case
  condition, a return value, a subroutine argument, a nonblocking or a
  compound assignment (R r02 to r07, all converted), at the operation for
  an operand of `^`, `==` and `?:` (k06, R r01, r18: bound). The one form
  that breaks the reading is a concatenation operand (implementer's k27:
  golden unbound): abstention, named. The strict comparator names in all
  three only `fullname`, pass 554's operand residue, base bytes:
  k03 `ref_obj k` golden `work@top.g.k` ours `tp::TBL::k` (and `tq::QT::k`);
  k04 `ref_obj k` / `r` golden `work@top.g.tp::TBL.k` ours
  `tp::TBL::tp::TBL::k`, `bit_select s` golden `work@top.g.tp::TBL.s` ours
  `work@top.g.TBL.s`; k06 `ref_obj k` golden `work@ch.g.k` ours
  `tp::TBL::k`.
- **k01 (what is left).** The law unbinds the task formal `i` in
  `o = tp::TBL[i]` (golden unbound: the two lines). Left, all base:
  the task call `t(a, z)` golden writes as `func_call` (implementer's
  k39); the foreach variable `k` (golden `ref_var` / `array_var` with an
  `unsupported_typespec`, ours `logic_var`), and in the elaborated view
  golden binds the foreach `k` of the operand `w ^ tp::TBL[k]`, ours not;
  the operand selects `tp::TBL[k]`, `tp::TBL[l] ^ tp::TBL[i]` parented at
  the operation in golden, at the parameter in ours (pass 554's residue).
- **a01.** The two objects were the `.*` port `t` and its HighConn
  `ref_obj t`; fixed (above).
- **a04 (strict-only).** The field is `line` (and `fullname` / `actual`
  of the port-view HighConn): the elaborated port-view interface_inst
  `work@top.g[0].p[0].t` of an interface array in a generate block is
  written at line 12 (the module header of top) where golden has 15 (the
  generate block's `types t ()`), and its HighConn `ref_obj` is
  `work@top.t` where golden has `work@top.g[0].t`. The base writes the
  same: the implementer's residue a09.
- **a02, a03 convert.** `JP #(4) jp[2] (w, v)` in a03 converts by the udp
  clause: an ordered override of at most two values reads as a delay2 to
  Surelog's udp grammar (u03, u17 `#(4, 2)`), where a named override
  (u20 `#(.W(4))`) or three values (u18) is a module instantiation and
  golden lists the array (equal on the base; the law abstains).

## Held-out grid (tools/probe/v11u674repro, 87 cells, both modes)

Built from the constructs' axes (written before reading the implementer's
cases), crossed with the master's notes. `grid/run.sh`; measurements
`grid/verified_default.txt`, `grid/verified_elabuhdm.txt`.

- R (law 1, 23 cells): the role of the select (if condition, case
  condition, return value, function and task argument, nonblocking,
  compound assignment, ternary operand), the index form (mixed module
  signal and loop variable, an unsized literal `k + 'd1`), the
  declaration (for-loop variable, while-loop block local, automatic local
  of an initial block, fork-join block local, function local and formal),
  the scope (generate-for of three, nested generate, generate-case, an
  interface's generate block, a child instantiated twice, module scope
  control, a module-scope function called from a generate scope), the
  parameter (package, module localparam, `$unit`), a shadowing module
  signal of the same name.
- Q (law 2, 8 cells): two and three levels of nesting, an imported outer
  name, module scope, an indexed part select, a constant part select in a
  continuous assignment, an if condition, an inner select of another
  package's parameter.
- U (law 4, 20 cells): instance range against size, ordered parameter
  override of one, two and three values against a named one, an empty
  position `(w, )`, constants, expressions, three terminals, a module
  array, a net then an interface instance, one terminal with a second
  port unconnected, a generate block.
- M (law 3, 16 cells): two arrays on one instance, a single instance then
  an array, a chain of three modules, a generate-for of three, a
  generate-if, an instance array of the parent, a modport-typed port and
  its plain control, a dotted modport actual, a two-dimensional array, the
  module's own interface port as the actual (three module names, two
  parents), an array element as the actual, a parameter assignment.
- W (law 3's connection forms, 9 cells): `.*` and implicit `.t` on
  interface and module arrays, before and after a minting array.
- L: the master's 11 cells.

What every cell shares, and the cell that flips it: one file (not
varied: every source is one file); `--nobuiltin` (not varied); package
named `tp` and parameter `TBL` (r22 a localparam, r23 `$unit`, q08 a
second package); a 4-bit element (k-cells of the implementer vary
widths); always_comb (r06 always_ff, r11 and r12 initial); an interface
`types` with one variable (m06, m08 with a modport); interface arrays of
two elements (m01 three, m09 two dimensions, u01 a range).

Results (default / --elabuhdm): 34 cells converted to STRICT_EQUAL in both
modes; 17 STRICT_EQUAL on both binaries (controls); 36 not equal on both
(residues, all nearer or the base's bytes); none equal on the base and not
on ours. Exit status 0 in every run (m14, a module array fed an unpacked
array, exits 4 on BOTH binaries: slang's own `Invalid` expression; dropped
from the grid). `idnew` empty in every cell after the fix; no new
unreached object in any cell.

Coverage (cells where the law writes, default mode): law 1 fires in the
17 R cells where golden unbinds (generate scope, procedural declaration,
held role): 15 convert, r10 and r19 stay open on base causes; it does not
fire on the operands r01, r18 (golden binds), the module scope r16, r20
(abstention), the localparam r22 (golden binds), `$unit` r23. Law 2: of
the 6 Q cells where golden computes an inner select's name, the law
writes 5 (q01, q02, q04, q05 convert, q06 nearer); q08 (another package's
parameter inside) is the gap. Law 3: fires in 12 of the 16 M cells (5
convert, 7 nearer); not in m04, m11 (generate blocks, which golden's
definition does not list either), m08 (dotted modport, abstention), m12
(array element actual, gap). Law 4: 6 of 6 udp-shaped cells convert; it
stays off in all 14 cells golden lists.

## Clause verdicts

The implementer's tools/probe/r11u674repro/CLAUSES stands (every pair
rerun and reproduced). Added in tools/probe/v11u674repro/CLAUSES: the
fix's two boundaries and abstention; law 1's package boundary (r21 / r22)
and the module-function and operand abstentions; law 2's two-level
boundary (q01 / q03) and the inner-package and operand abstentions; law
3's modport pairs (m07 / m06, m07 / m08) held out, the passthrough and
element-actual abstentions; law 4's override pairs (u17 / u18, u03 /
u20), the range-name and net-then-interface pairs and the constant /
operation first-terminal abstention.

## Residues (verifier's cells)

| cell | cause |
|---|---|
| W w01, w02 | `.*` on a module / interface array: golden's nameless `.*` port (base) |
| W w06, w07, w09 | implicit `.t` (golden: port, no HighConn) and `.*` (golden: `.*` port): the base's listing |
| W w03, w04, w05 | `.*` on net ports, `.u(u), .*`: base |
| M m03, m09 | chain of three, two-dimensional array: nearer, base causes left |
| M m04, m11 | interface array in a generate block (a09): line of the port-view instance |
| M m06, m08 | modport port, dotted modport actual (abstentions) |
| M m10, m10aa, m10zz, m15 | passthrough: HighConn not bound to the port's net |
| M m12 | array element actual: golden lists a bit_select HighConn |
| Q q06 | continuous assignment in a generate scope (implementer's k09) |
| Q q07, R r01, r18 | operand selects (pass 554's residue) |
| Q q08 | inner select of another package's parameter |
| R r10 | interface generate block in the definition view (base) |
| R r19 | while-loop: the definition view binds the local in `k < 2`, `k++` (base) |
| R r20 | module-scope function (module-scope abstention) |
| R r23 | `$unit` parameter (base) |
| U u06, u07 | constant / operation first terminal: ports not listed (base) |
| L a01, a04, k01, k03, k04, k06 | above |

## Switch-off identity

On all 183 cells (the implementer's 96 and the verifier's 87, m14
included), both modes: `R11U674_OFF=1` on the verified binary writes the
pristine binary's bytes (183 / 183); the four `R11U674_*_OFF` switches
together, the same (183 / 183); `R11V674_IFARRWRITTEN_OFF=1` writes the
implementer's binary's bytes (183 / 183); the fix moves 4 cells (a01, w06,
w07, w09). One law on at a time moves 37, 13, 29 and 9 cells.

## Reproduced

The implementer's 96-cell grid, both modes, with the frozen implementer's
binary: every verdict reproduced (final_default.txt, final_elabuhdm.txt).

## Predicted movers (written before the gate)

- probe: only-fresh 95 (the implementer's 44 and the verifier's 51 cases,
  all EQUAL), no other mover, regressions 0.
- surelog: no verdict mover; content moves in Tnoc (both modes, toward
  golden).
- uhdm2rtlil: conversions 6: genscope_comb_local_thread,
  genscope_parent_local_inplace_slice,
  iface_array_elem_member_named_pattern, default and testflags. Content
  moves in iface_array_port_elem_member_elem_read, ibex_top,
  ibex_top_tracing (toward golden).
- svtests: no verdict mover; content may move in the generated Tnoc copy
  and in interface-array tests (chapter 25) and package-parameter selects
  in generate scopes.

## Gate (verified binary, `probe surelog uhdm2rtlil svtests`, exit 0)

- probe: regressions=0 conversions=0 changes=0 only-fresh=95 only-committed=0.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=6 changes=0: genscope_comb_local_thread,
  genscope_parent_local_inplace_slice, iface_array_elem_member_named_pattern,
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL.
- svtests: regressions=0 conversions=0 changes=0.

Exactly the predicted movers.

## Content scan (the gate against the control sweep of 046327d5c)

54901 pairs differ in bytes; 54593 STRICT_EQUAL, 1 RAW_STRICT_EQUAL, 95
ONLY_SWEEP (the new probe cases), 212 moved in content (11 surelog, 44
uhdm2rtlil, 157 sv-tests). The control ran in the main checkout, so the
pristine binary was rerun in this worktree on every surelog and
uhdm2rtlil row and on 26 sv-tests rows (the tnoc copy and every sixth
other row), and its database read against the gate's (`uhdm-strictcmp
--canon-fullname 2`), with object-key distances to golden:

| row | golden-base keys | golden-ours keys | new objects | base vs ours |
|---|---|---|---|---|
| surelog Tnoc, default / testflags | 1098533 / 1098504 | 1098500 / 1098471 | 0 | moved (§ ifaceArrConnNetMinted674) |
| svtests generated/tnoc | 1098238 | 1098205 | 0 | moved (the same) |
| iface_array_port_elem_member_elem_read, both modes | 35 | 31 | 0 | moved (the same) |
| ibex_top, ibex_top_tracing, both modes | 19892, 24740 | the same | 0 | two indexed_part_select names in prim_subst_perm, now golden's `prim_cipher_pkg::PRESENT_SBOX4[_INV]::...::data_state_sbox` (§ pkgParamSelIdxSelComputedName674) |
| the 3 converted targets, both modes | 12, 8, 11 | 12, 8, 8 | 0 | converted (unread keys left, the implementer's C and NP) |
| the UVM surelog rows, ApbSlave, the other 15 ibex rows, prim_lfsr_perm (both modes), 25 sv-tests rows | | | | STRICT_EQUAL: checkout-path noise, not this pass |

uhdm2rtlil rows whose bytes moved and stay not equal (where a downstream
verdict could move): iface_array_port_elem_member_elem_read, ibex_top,
ibex_top_tracing, both modes. Every moved row moved toward golden; none
holds an object neither golden nor the base has.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 673, landing binary against
the control binary of that head: 11 held-out cells (`landing/`) and
the first pair of every clause table, 21 cells, both modes. Every run
exits 0 and no cell is further from golden. Default mode: 8 convert
to STRICT_EQUAL, 6 stay equal, one goes from a structural to a
strict-only difference (a04), 6 stay open. With -elabuhdm: 6 convert,
8 stay equal, one goes to a strict-only difference, 6 stay open. No
cell holds a key above golden's and the base's count, none a new
object without a parent; reached objects beyond golden over all
cells 387 to 227.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: 6 conversions (genscope_comb_local_thread,
genscope_parent_local_inplace_slice and
iface_array_elem_member_named_pattern, each in both modes). Surelog,
sv-tests and downstream: no row changed. Probe: 95 new cases, all
equal. Content scan against the control sweep: besides the converted
rows, Tnoc in both modes and its generated sv-tests copy,
iface_array_port_elem_member_elem_read in both modes and ibex_top
and ibex_top_tracing in both modes (two select names) moved, as the
verifier's scan read them (toward golden, still open); no other open
row moved.
