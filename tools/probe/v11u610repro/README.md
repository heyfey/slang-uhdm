# Pass 610 verification (v11u610repro), on the Surelog/UHDM v1.95 pins

Verifier of r11u610repro.  The implementer measured on v1.94 goldens; the
pins moved before this verification, so every number below is measured
again on v1.95 goldens (the golden cache and `scripts/converge.sh` with the
pinned Surelog 1.95).  Direction everywhere: A / LHS = golden (Surelog),
B / RHS = ours.  A cell is judged at every reference's bound object (field
`actual` of `tools/uhdm-strictcmp`: kind, name, file, span), records keyed by
(kind, full name, line:column), golden against ours; for cells uhdm-cmp
reads not equal this is the only evidence.

## Verdict

| law | verdict |
|---|---|
| `§ arrStructConnElem610` (R11U610_ARRSTRUCTCONN_OFF) | ACCEPT-WITH-FIX |
| `§ ifaceArrPortPassElemView610` (R11U610_IFARRPASS_OFF) | ACCEPT-WITH-FIX |

Fixes (both under pass 610's laws, `fixOn(610, ...)`):

- `R11V610_PAREN_OFF`: a connection written in parentheses is not the bare
  name.  `.p((a))` (head B) and `.p((p))` / `((p))` (head C): golden binds
  the parent's logic_net there; the law bound the struct_net (B) or the
  passing instance's view (C), a third object (pristine wrong, patched
  wrong elsewhere).  With the fix the parenthesized HighConn keeps the
pristine binding (head C cells: the pristine bytes; vb13: the top LowConn
still moves to golden's struct_net).  Head
  B reads the expression's syntax (slang keeps the ParenthesizedExpression
  syntax on the bound name); head C reads the instantiation's connection
  list (`Expression::tryBindInterfaceRef` unwraps the parentheses and keeps
  no syntax).
- `R11V610_GENERIC_OFF`: the passing port is typed.  A generic
  `interface.mp p[2]` header (`genericMpHeader600`, the existing predicate
  of what Surelog treats as a generic port): golden binds the port's
  logic_net; the law bound the view.  The view is no longer recorded for
  such a port.

## 1. The pass on the new pins

Targets (pristine binary of ffd2cebfa against the rebased binary, harness
`verify_golden.py`, both modes):

| row | baseline (v1.95) | pristine | rebased / verified |
|---|---|---|---|
| type_param_unpacked_port (uhdm2rtlil) | STRICT_NOTEQUAL actual(4) | same | CMP_EQUAL, both modes |
| unpacked_asc_field (uhdm2rtlil) | STRICT_NOTEQUAL actual(1) | same | CMP_EQUAL, both modes |
| BitsSelectedMember default (surelog) | STRICT_NOTEQUAL actual(1) | same | CMP_EQUAL |
| UnpackPort default (surelog) | STRICT_NOTEQUAL actual(1) | same | CMP_EQUAL |
| iface_array_of_one_port_passthrough (uhdm2rtlil) | CMP_NOTEQUAL (interface_array) | same | CMP_NOTEQUAL; HighConn `register_if` 71:19 binds golden's `interface_inst register_if[0]` 88:0 (pristine: `register_if_i[0]` 87:0) |
| iface_array_port_elem_count_deep (uhdm2rtlil) | CMP_NOTEQUAL (interface_array) | same | CMP_NOTEQUAL; HighConn `register_if` 55:74 binds golden's `register_if[0]` 71:0 (pristine: 65:0) |

v1.95 golden still binds the passing instance's first port view: the law
`ifaceArrPortPassElemView610` stays; the two rows stay open on the head that
stands before it, the `interface_array` object v1.95 writes for an array of
interface instances (pass 613).

Tnoc (default, rebased binary, `R11U610_TRACE`): the law fires on 290
HighConns (only ifaceArrPortPassElemView610; arrStructConnElem610 does not
fire).  Golden's and our record dumps (`uhdm-strictcmp --no-canon
--dump-a`, the canonical walk overflows on Tnoc) read for all 290 full
names the same bound interface_inst (kind, name, file, span), e.g.
`g_y[0].g_x[2].u_router.g_input_block[2].g.u_input_block.sender_if` 78:24
-> `sender_if[0]` tnoc_router.sv:78, `...g_switch[1].u_switch.receiver_if`
40:20 -> `receiver_if[0]` tnoc_output_block.sv:79,
`...g_vc_merging[4].g.u_merger.receiver_if` 25:20 -> `receiver_if[0]`
tnoc_route_selector.sv:115, `...g_dummy.u_dummy.sender_if` 16:21 ->
`sender_if[0]` tnoc_router.sv:97, `...g_internal_port_controller.
port_control_if` 64:26 -> `port_control_if[0]` tnoc_router.sv:139
(290 of 290, every instance of the 3x3 fabric).

The implementer's 60 grid cells on v1.95 (pristine / rebased):

- head B, 41 cells: every cell where golden's target differs from the
  pristine one (24) the law binds golden's object; 0 moved away.  33
  committed cases read STRICT_EQUAL.  `B/k_tparam_struct` no longer reads
  strictly EQUAL: v1.95 golden writes a `logic_net s_t` and reparents the
  struct typespec (uhdm-cmp differs before the law); the law still binds
  golden's struct_net there (both references).  Moved to
  tools/probe/r11u610repro/cases/B; its clause pair stands (k_tparam_struct
  struct_net | k_tparam_logic array_var).
- head C, 19 cells: every one reads NOT_EQUAL on v1.95 before and after the
  law (the interface_array object).  At the bound object: 12 cells where
  golden's target differs from the pristine one, the law binds golden's
  object in 11, c06_off keeps its earlier name difference (golden `p[0]`,
  ours `p[1]`, the same view), 0 moved away.  All 16 committed C cases moved
  to tools/probe/r11u610repro/cases/C (a committed case must read strictly
  EQUAL); no head-C case can read EQUAL until the interface_array head
  lands, since a passthrough needs an array of interface instances.
- every CLAUSES pair judged again on v1.95 golden: each B pair still shows
  its boundary at the bound object; the modport pair `c01_base | c10_nomodport`
  varied the modport of BOTH ports and is replaced by two minimal pairs
  (below).

## 2. Switch-off identity (verified binary, 104 cells: the implementer's
59 + 1 moved, the verifier's 44)

- `R11U610_OFF=1`: 104 / 104 databases byte-identical to the pristine
  binary's.
- `R11U610_ARRSTRUCTCONN_OFF=1 R11U610_IFARRPASS_OFF=1`: 104 / 104 identical
  to pristine.
- `R11V610_OFF=1`, and `R11V610_PAREN_OFF=1 R11V610_GENERIC_OFF=1`: 104 / 104
  identical to the rebased (implementer's) binary.

## 3. Attack grid (held out: written from the construct's axes)

Head B (`tests/probe/v11u610repro/cases/VB`, residues
`tools/probe/v11u610repro/cases/VB`):

| cell | axis | pristine | verified | reading |
|---|---|---|---|---|
| vb01_dotname | `.p` implicit named | STRICT actual | STRICT_EQUAL | law right |
| vb02_dotstar | `.*` | STRICT actual | STRICT_EQUAL | law right |
| vb03_pkg | package typedef, import in header | STRICT actual | STRICT_EQUAL | law right |
| vb04_localtd_childlogic | module-local typedef, child port `logic [7:0] p [2]` | STRICT actual | STRICT_EQUAL | law right |
| vb05_childstruct_parentlogic | parent logic array, child struct port | EQUAL | EQUAL | does not fire |
| vb06_signed | `struct packed signed` | STRICT actual | STRICT_EQUAL | law right |
| vb07_nested | struct member of struct type | STRICT actual | STRICT_EQUAL | law right |
| vb08_ifacechild | the child is an interface | NOT_EQUAL | NOT_EQUAL | the top LowConn moves to golden's struct_net; the HighConn into the interface instance (4:12) keeps the array_net where golden binds the struct_net: an abstention (another site), and the interface port's own LowConn differs before the law (golden struct_net, ours logic_net) |
| vb09_genfor_local | generate-for local array | NOT_EQUAL | NOT_EQUAL | the HighConn moves to golden's struct_net; residue: the assign's `n` (golden unbound) |
| vb10_childout | internal net driven by a child output | STRICT actual | STRICT_EQUAL | law right |
| vb11_twochildren | one array, two children | STRICT actual | STRICT_EQUAL | law right |
| vb12_size1 | `[1]` | STRICT actual | STRICT_EQUAL | law right |
| vb13_paren | `.p((a))` | STRICT actual | STRICT actual | **break, fixed** (R11V610_PAREN_OFF): the HighConn: golden logic_net, the law bound the struct_net, verified keeps the pristine array_net (residue); the top LowConn: law right |
| vb14_intmember | `int` member | EQUAL | EQUAL | does not fire |
| vb15_paramsize | `[N]` from a parameter override | STRICT actual | STRICT_EQUAL | law right |
| vb17_twoports_top | two struct-array ports, crossed names | STRICT actual | STRICT_EQUAL | law right |
| vb18_cast_conn | conditional operator actual | STRICT actual | STRICT_EQUAL | the top LowConn: law right |
| vb19_struct_union_member | packed-union member | EQUAL | EQUAL | does not fire |
| vb20_enum_member | enum member | EQUAL | EQUAL | does not fire |

Head C (all `tools/probe/v11u610repro/cases/VC`: every cell NOT_EQUAL
before and after, the interface_array head; judged at the HighConn's
bound object):

| cell | axis | golden binds | verified |
|---|---|---|---|
| vc01_dotname | `.p` | view p[0] | right |
| vc02_dotstar | `.*` | view p[0] | another HighConn shape, law does not fire: abstention |
| vc03_paren | `.p( p )` (spaces) | view | right |
| vc04_genfor / vc05_gennest | generate for / for+if | view | right |
| vc06_instarr | instance array `inner ui [2] (.p(p))` | view p[0] twice | other shape, does not fire: abstention |
| vc07_recvplain_innermp | passing port plain, inner modport | interface_array p | does not fire (right) |
| vc08_recvmp_innerplain | passing port modport, inner plain | view | right |
| vc09_twomodports | two modports, the second used | view | right |
| vc10_paramitf | parameterized interface | view | right |
| vc11_generic, vc21_generic_recv | generic `interface.mp` passing port | logic_net p | **break, fixed** (R11V610_GENERIC_OFF): = pristine (arr[0]; residue) |
| vc22_generic_inner | generic inner port only | view | right |
| vc24_generic_plain_recv | generic `interface p[2]` | logic_net p | does not fire |
| vc12_twoports | the passed port is the second port | view | right |
| vc13_inner2ports | one port to two child ports | view | right |
| vc14_size4 | size 4 | view | right |
| vc15_portnamed_diff | other names at each level | view | right |
| vc16_toplevel_conn_mp | top connects `arr.mp` | view | right |
| vc17_multidim | `p[2][2]` | view p[0] | does not fire: abstention |
| vc18_genshadow_nonport | generate-block passes a local array | r[0] | does not fire (an older location residue) |
| vc19_recv_in_gen | passing instance in a generate block | view | right |
| vc20_twoinst_mixed | one child gets a local array, one the port | view / loc[0] | right |
| vc23_paren, vc25_paren_positional | `.p((p))`, `((p))` | logic_net p | **break, fixed** (R11V610_PAREN_OFF): = pristine |

Coverage on v1.95, cells where golden binds the object the law names
(implementer's grid + attack grid): head B 24 + 15 = 39, the law binds it
in 38 and abstains in 1 (vb08's HighConn into an interface instance;
its top LowConn is right); head C 12 + 18 = 30, the law binds it in 26, c06_off binds the same
view under the older name, and it abstains in 3 (vc02, vc06, vc17: our
HighConn there is another shape; named abstentions).  Wider-than-golden cells after
the fixes: 0.

What every cell has in common, and the cell that flips it: head B: one
file (no cell flips it; the targets are multi-file rows of the suites);
the struct is packed (an unpacked struct array: not a struct_net in
golden, outside the law's predicate); the parent and child agree on the
element width (vb04 flips the type, not the width); the child is a module
(vb08 interface).  Head C: the interface has one variable (vc09 two
modports and two variables); the top passes a whole array (vc16 `arr.mp`);
one top (vc19 a generate block above the passing instance).

## 4. Clause table

`tools/probe/r11u610repro/CLAUSES` (the implementer's file with the
verdicts applied): every clause re-judged on v1.95; paths of moved cases
updated; the modport clause now has two minimal pairs (`c01_base |
vc07_recvplain_innermp`, `vc08_recvmp_innerplain | c10_nomodport`: the
PASSING port's modport is the boundary, the inner port's is not); added:
the bare-name clause of each law (`h_whole_struct | vb13_paren`,
`c01_base | vc23_paren`), the typed-port clause (`c01_base |
vc21_generic_recv`), the abstentions vc02 / vc06 / vc17 and vb08 (the
HighConn into an interface instance).

## 5. Predicted movers of the gate (written before the gate)

- surelog: CONVERSION BitsSelectedMember default, UnpackPort default.
  Tnoc, Earlgrey_0_1, Rggen bytes move with their status unchanged.
- uhdm2rtlil: CONVERSION type_param_unpacked_port and unpacked_asc_field,
  both modes.  Bytes move, verdict stays CMP_NOTEQUAL:
  iface_array_of_one_port_passthrough, iface_array_port_elem_count_deep,
  genfor_local_unpacked_array_pattern_assign (both modes).
- probe: CONVERSION of the 47 rows of the implementer's prediction that the
  v1.95 baseline records as STRICT_NOTEQUAL differ:actual (the other 12 of
  its 59 are NOT_EQUAL on v1.95: the 7 head-C rows and 5 r11u547 / v11u547
  rows); a CHANGE is possible on r11u199verify/cases/T/t04_struct_net,
  v11u547repro/cases/TR/r4_relay_parent_default_same,
  v11u244repro/cases/A/a06_gen, r10earl115repro/p1_pos115; 49 only-fresh
  rows (33 r11u610repro/cases/B, 16 v11u610repro/cases/VB).
- svtests: no conversion; a CHANGE only on a row that connects an unpacked
  array of packed structs or passes a modport interface-array port.

## 6. Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0:

    probe       regressions=0 conversions=47 changes=4 only-fresh=49 only-committed=0
    surelog     regressions=0 conversions=2 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

- probe: the 47 conversions are exactly the predicted list; the 4 CHANGE
  rows are the predicted ones (p1_pos115 endcol(15) -> endcol(13);
  t04_struct_net actual(7) -> fullname(3); a06_gen fullname(8) ->
  fullname(7); r4_relay_parent_default_same actual(5) -> endline(1)); the 49
  fresh rows are this pass's committed cases (33 + 16), all EQUAL.
- surelog: CONVERSION BitsSelectedMember default, UnpackPort default
  (predicted).  CHANGE Earlgrey_0_1 testflags CMP_NOTEQUAL -> TIMEOUT: the
  machine's load (load average 11 on 6 cores, three gates queued); run
  alone, the verified binary gives CMP_NOTEQUAL in 174 s of the harness's
  180 s per step (the pristine binary 180 s), and its database reads
  STRICT_EQUAL against the base binary's in the master's control sweep.
  Not a mover of the pass.
- uhdm2rtlil: CONVERSION type_param_unpacked_port and unpacked_asc_field,
  both modes (predicted).
- svtests: nothing moved (predicted).

## 7. Content scan (gate against the master's control sweep of the base binary)

`contentscan.sh <gate> controlsweep <out>`: 47142 pairs differ in bytes
(every database names its checkout's path); by content: 46807
STRICT_EQUAL, 83 STRICT_NOTEQUAL, 199 NOT_EQUAL, 4 canon overflow, 49
ONLYA (this pass's fresh cases).

- 199 NOT_EQUAL (svtests 156, uhdm2rtlil 36, surelog 7: the ibex rows,
  prim_lfsr_perm, the UVM rows SimpleUVM / MiniAmiq / SeqDriver /
  Scoreboard and sv-tests' UVM and constraint rows): uhdm-cmp's first
  divergence is, in all 199, a `__FILE__` string that holds the checkout's
  path (main checkout against this worktree).  The law traces
  (`R11U610_TRACE`) stay empty on all 18 ibex/prim rows, on a spread sample
  of 12 of the 156 sv-tests rows and on the 4 surelog UVM rows: neither law
  fires there.  Checkout noise, not the pass.
- ApbSlave (both modes, STRICT_NOTEQUAL col): the column of a macro
  expansion that holds the include path (245 against 192, the 53
  characters by which the two checkout paths differ); no reference moved.
  Checkout noise.
- canon overflow: Tnoc (both modes) and sv-tests' tnoc: the law trace
  sample of section 1 (290 of 290 HighConns bind golden's view);
  r11u123canon/arms/t07_nested_struct_dag16: no reference moved.
- 83 STRICT_NOTEQUAL: 47 probe conversions and the 4 + 4 suite conversions
  (their rows convert), and 29 open rows whose references moved, every one
  read against golden at the moved reference (key: kind, full name,
  line:column; base, patched, golden):

| row | moved | toward | away | other |
|---|---|---|---|---|
| probe r10earl115repro/p1_pos115 | 2 | 2 | 0 | 0 |
| probe r10rgg3repro/h1_two_level_arr | 1 | 1 | 0 | 0 |
| probe r10rgg3repro/n5_gen_scope_recv | 1 | 1 | 0 | 0 |
| probe r10rgg4repro/a7_ovr_pos_paramref | 1 | 1 | 0 | 0 |
| probe r10rggen7repro/t4 | 1 | 1 | 0 | 0 |
| probe r10vrgg3repro/x9_nested_iface_port | 1 | 1 | 0 | 0 |
| probe r11u155repro/cases/UP/u10 | 2 | 2 | 0 | 0 |
| probe r11u199verify/cases/T/t04_struct_net | 4 | 4 | 0 | 0 |
| probe r11u200dec/cases/I/i06 | 1 | 1 | 0 | 0 |
| probe r11u547repro/cases/TA/ta02_port_struct | 1 | 1 | 0 | 0 |
| probe v11u244repro/cases/A/a06_gen | 1 | 1 | 0 | 0 |
| probe v11u518repro/cases/ve/whole_pass | 1 | 1 | 0 | 0 |
| probe v11u547repro/cases/TA/d07_input_port_struct | 1 | 1 | 0 | 0 |
| probe v11u547repro/cases/TR/r1_relay_parent_default_leaf_logic | 4 | 4 | 0 | 0 |
| probe v11u547repro/cases/TR/r4_relay_parent_default_same | 4 | 4 | 0 | 0 |
| probe v11u547repro/cases/TR/r5_relay_parent_overridden | 4 | 4 | 0 | 0 |
| probe v11u547repro/cases/TR/r6_relay_chain_default | 4 | 4 | 0 | 0 |
| probe v11u577repro/cases/BS/a11_lhs_typed_var | 1 | 1 | 0 | 0 |
| surelog Rggen default / testflags | 2 / 2 | 2 / 2 | 0 | 0 |
| surelog Earlgrey_0_1 default | 1 | 1 | 0 | 0 |
| uhdm2rtlil genfor_local_unpacked_array_pattern_assign default / testflags | 2 / 2 | 2 / 2 | 0 | 0 |
| uhdm2rtlil iface_array_of_one_port_passthrough default / testflags | 1 / 1 | 1 / 1 | 0 | 0 |
| uhdm2rtlil iface_array_port_elem_count_deep default / testflags | 1 / 1 | 1 / 1 | 0 | 0 |
| svtests generated/rggen/rggen | 2 | 2 | 0 | 0 |

Every moved reference of every open row moves to golden's object: 0 away,
0 to a third object.  (Earlgrey_0_1 testflags: the gate row timed out
under load; its database from a run alone reads STRICT_EQUAL against the
base's.)  uhdm2rtlil rows whose bytes moved with the verdict unchanged (where
a downstream verdict could move): genfor_local_unpacked_array_pattern_assign,
iface_array_of_one_port_passthrough, iface_array_port_elem_count_deep (both
modes), every moved reference toward golden.

No residue of this verification needs a decision of the master.

## Landing check (master, land-change 1a)

Rerun pairs, base binary against the landing binary, golden of v1.95:

- `§ arrStructConnElem610`, the element is a struct_net:
  `h_whole_struct | h_whole_logic` differ in the element type of the two
  declarations and nothing else. The first goes from a strict difference
  (`actual`) to STRICT_EQUAL, the second is byte-identical to the base
  and equal. The parenthesis pair `h_whole_struct | vb13_paren` differs
  in `(a)` against `((a))`: on the second the HighConn keeps the base's
  target and only the top's LowConn moves.
- `§ ifaceArrPortPassElemView610`: at the passing reference golden binds
  `work@top.u.p[0]` on `c01_base` (base: `work@top.arr[0]`, landing
  binary: golden's), the port's logic_net on `vc23_paren` (`((p))`) and
  on `vc21_generic_recv` (`interface.mp`); on both of these the landing
  binary is byte-identical to the base.

Held-out sample, 29 cells written from the two base cases with one thing
changed, on the axes the grids varied least (the form of the declaration
and of the actual, the depth of the hierarchy):

- Head B, 17 cells: a positional connection, `[1:0]` and `[0:1]` ranges,
  a slice `a[0:1]`, a two-dimension array and one row of it, an
  unpacked-array typedef, three levels, an internal `wire` and an
  internal variable, an output port, an unpacked struct, an interface
  member, an instance array, an assignment pattern, a parameter-sized
  child port, a hierarchical actual. 12 go from a strict difference to
  STRICT_EQUAL, 1 moves one line toward golden (the internal `wire`,
  not equal before the law), 4 are byte-identical to the base (the
  array typedef, the unpacked struct, the interface member, the
  pattern: the law does not fire).
- Head C, 12 cells: a positional connection, three levels, `[1:0]`, a
  slice, one element to a scalar port, the passing module instantiated
  twice, the inner one instantiated twice, a parameter-sized port, other
  ports beside it, an interface as the child, size 1, a generate `if`.
  9 move toward golden by the one bound object each connection has (two
  where there are two connections), 3 are byte-identical to the base
  (the slice, the element, the interface child).

In the 29 cells the landing binary writes no line golden lacks and
removes no line golden has (dump lines, ids and directories removed):
right before and wrong after, 0.

### The landing gate

Exit 0, `regressions=0` in the five stages, the movers the verifier
predicted and no other: 47 probe cases to EQUAL and the 4 predicted
changes of a first difference, 49 new probe cases; BitsSelectedMember
and UnpackPort to equal in the default mode; type_param_unpacked_port
and unpacked_asc_field to equal in both modes. No sv-tests row and no
downstream verdict moves.

Content against the control sweep (`scripts/content_scan.sh`): beside
the converted rows, the pairs whose content moved are the 18 open probe
cases and the suite rows of section 7 (Rggen in both modes, Earlgrey_0_1
in the default mode, genfor_local_unpacked_array_pattern_assign,
iface_array_of_one_port_passthrough and iface_array_port_elem_count_deep
in both modes, sv-tests' rggen), each read against golden there: every
moved reference is golden's. Tnoc (both modes) and sv-tests' tnoc are
too large for the comparison by content; section 1 reads their 290
moved HighConns against golden. No other pair moved content.
