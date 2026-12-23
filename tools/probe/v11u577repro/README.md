# v11u577repro — verifier of pass 577 (six full-name laws)

Verifier pass of r11u577repro. Base e09d882df (the pushed branch head: passes 569, 574 and
575 landed; the implementer's base a02acbfd2 did not carry pass 574). Slang v12.2, Surelog and
UHDM v1.92, uhdm2rtlil v0.71. Direction everywhere: LHS / `-` / A / golden = Surelog v1.92,
RHS / `+` / B = ours. EQUAL = uhdm-cmp equal and STRICT_EQUAL.

## Verdict: ACCEPT-WITH-FIX

| law | verdict |
|---|---|
| § tpRelayCopyRefChainName577 | accepted, NARROWED (fix 2): it also fired on a type parameter whose default names another type parameter of the same module, a shape outside its grid |
| § modConnVarSelTrailSelName577 | accepted, EXTENDED (fix 1): an operation or select as an indexed part select's base or width is named through the indexed part select |
| § genCaCastOrphanOperandNames577 | accepted as delivered |
| § ipsWidthPathTrailBare577 | accepted as delivered; its source is now traced (below) |
| § elabCaSysCallRhsKeepsDef577 | accepted as delivered |
| § lvMidSelTrailSelDoubled577 | accepted as delivered; the grid boundary holds on 13 new cases (the source of the arm change is not traced) |

No pristine-right, patched-wrong cell was found on 77 new cases (grid below). The two fixes
are switched under fixOn(577, ...) (`R11V577_OFF` drops both):

1. `R11V577_IPSOPBASE_OFF` (src/ModuleEmit.cpp, § modConnVarSelTrailSelName577's indexed part
   select arm). UHDM's ComputeFullName skips the indexed part select's name only for a ref_obj
   CHILD (BaseClass.cpp:136-139). A base or width that is an operation, a select or a cast
   names its references through the indexed part select: `.d_i(arr[k][j*4 +: 8])`, golden
   `j` = `work@dut.u.d_i.arr.arr.j`. The implementer's law wrote `work@dut.u.d_i.arr.j` (pristine
   was wrong too, on two objects). Cases PS q01 q05 q13 q15: wrong under both earlier binaries,
   EQUAL with the fix; q14 (a generate scope) NOT_EQUAL before and after (uhdm-cmp differs
   elsewhere).
2. `R11V577_TPRELAYINST_OFF` (src/ParamEmit.cpp, the call of noteTpRelayRefs577). The law
   fired whenever an elaborated type parameter shares another type parameter's elaborated
   typespec, also for a default in the same module (`type U = T`, `localparam type b_t = a_t`).
   There it renamed only an object golden does not have (golden one `W` reference; ours two
   or three, the extra ones not reached by the walk): r11u205dec TP/t15,
   v11u278repro VT/vt04 and v11u548repro PP/p16 changed bytes with identical dumps. The implementer read
   these as "only the order of the stored strings": decoded (capnp decode, UHDM.capnp), the
   difference is one ref_obj whose stored full name moved from `W` (t15) or
   `work@dut.a.a_t.W` (vt04) to the law's name, plus that string's symbol. The law now needs the
   type parameter to be overridden by its instance (the relay of its grid). t15, vt04, p16 are
   byte-identical to the base again, and TR r17 (an in-module share relayed to a leaf) reads 10
   differing objects instead of 13 (13 without the fix and on the base binary).

## Your base: passes 574 and 577 together

- This pass's cases (54 + 8 residues of the implementer, 77 of mine: 139) run with
  `R11U574_OFF=1` against without: 0 differ.
- The other direction is the on/off scan (below): no case of tests/probe/r11u574repro or
  v11u574repro is in its DIFF list.

## Source traced

§ ipsWidthPathTrailBare577 ("read, not traced" in the implementer's README). gdb on Surelog's
`UHDM::ref_obj::VpiFullName(std::string_view)` (python breakpoint printing the stored string
and the callers), on r11u577repro WP w03 (`r.id[0 +: C.u.w]`) and w04 (`r.id[C.u.w +: 4]`):

- w03 (the path as the WIDTH): `C`, `u` and `w` are stored with their bare names by
  CompileHelper::compileSelectExpression (CompileExpression.cpp:1700-1710 and 1796-1799),
  called from compileExpression from compilePartSelectRange. The width is a
  `constant_expression` in the grammar: `ps_parameter_identifier constant_select`, which
  compileExpression hands to compileSelectExpression.
- w04 (the path as the BASE): `C` and `u` are stored by compileComplexFuncCall, which does not
  store the last element `w`, so the reader computes its name from the chain (§ 244's name).

So the law's condition (a reference collected while walking the indexed part select's
Width_expr) is the condition under which Surelog compiles the path through
compileSelectExpression. The law's comment in src/ExprEmit.cpp now says so.

§ lvMidSelTrailSelDoubled577: the same tracing on GS s10 (mid select) and s11 (no mid select)
shows that neither case stores a name containing `[` at compile time: every bit_select name
of both is computed by the getter during Serializer::Save. CompileHelper.cpp:2723-2741 (the
pop of a trailing ref_obj) does not store it in either case, so the difference between the
arms is in the object's parent and span, not in a stored string. Not decoded further; the law's
boundary is measured: 13 new GS cases (net base, port base, three members, two mid selects,
concatenation LHS, task, function, nonblocking in a generate loop, a parameter index, an
unpacked struct, a selected base as control) are right on both sides of the condition: 8
wrong->right, 1 right->right (m14, a selected base: outside the arm), m03 (`e[1:0]`, a part
select: outside the arm) wrong->wrong unchanged, 3 NOT_EQUAL residues.

## Attack grid (tools/probe/v11u577repro/cases and tests/probe/v11u577repro/cases)

Pristine = base e09d882df, patched = the verified binary. 77 cases (3 more that slang rejects,
a variable index in a continuous-assignment lvalue, are dropped).

| grid | law | cases | wrong->right | right->right | wrong->wrong | right->wrong |
|---|---|---|---|---|---|---|
| BS a01-a12 | § elabCaSysCallRhsKeepsDef577 | 11 | 5 (a03 `$countones`, a05 `$clog2`, a09 an unsized literal in the index, a10 a two-level path, a12 a literal delay) | 3 (a01 a02 a04: `$signed`, `$unsigned`, an operation inside the call; bytes unchanged) | 3 (a11 `type`, unchanged; a07 a08 generate scope, NOT_EQUAL unchanged) | 0 |
| TR r01-r17 | § tpRelayCopyRefChainName577 | 17 | 7 (r02 r03 two middles with different and with the same W, r04 a generate leaf, r07 variable / cast / `$bits`, r08 an operation bound, r12 a concatenation LHS, r13 the middle writes too) | 2 (r11 the top overrides, r16 a struct default: outside the law) | 8 (r01 `line`, unchanged; r09 a package parameter, unchanged; r15 two leaves of different verdicts, the law abstains; r17 13 -> 10 objects; r05 r06 r10 r14 NOT_EQUAL) | 0 |
| PS q01-q15 | § modConnVarSelTrailSelName577 | 15 | 8 (q02 three indices, q03 two instances, q06 a port array, q11 packed 2-D; with fix 1 q01 `-:`, q05 q13 q15 an operation, select or cast base) | 2 (q08 an interface port, q12 a bit trail) | 5 (q09 an interface instance's connection, unchanged; q04 q07 q10 q14 NOT_EQUAL) | 0 |
| CO d01-d12 | § genCaCastOrphanOperandNames577 | 12 | 5 (d01 `-:`, d04 a variable base, d08 two selects in an operation, d10 nested generate, d11 if-generate) | 1 (d09 a namesake target: § 198 declines) | 6 (d05 a member base, unchanged; d07 the sized cast's typespec reference, 6 -> 2 objects; d02 d03 d06 d12 NOT_EQUAL) | 0 |
| WP x01-x09 | § ipsWidthPathTrailBare577 | 9 | 6 (x01 a module CA, x02 one level, x03 base and width both paths, x04 `-:`, x05 the width an operation, x06 an element base) | 0 | 3 (x07 LHS and x08 generate scope: golden's indexed part select reads `r.id[0+:].id`, the width path dropped from its decompile, ours keeps it, 4 -> 2 and 6 -> 3 objects; x09 a package parameter, NOT_EQUAL) | 0 |
| GS m02-m15 | § lvMidSelTrailSelDoubled577 | 13 | 8 (m05 net base, m06 three members, m08 nonblocking in a generate loop, m09 port base, m10 concatenation LHS, m11 two mid selects, m13 task, m15 unpacked struct) | 1 (m14 a selected base: outside the arm) | 4 (m03 `e[1:0]`, outside the arm, unchanged; m02 m07 m12 NOT_EQUAL) | 0 |
| total | | 77 | 39 | 9 | 29 | 0 |

Every wrong->wrong cell whose bytes changed reads fewer differing objects with the pass
(strict `objects_differing`), none more.

## The implementer's cases

All 54 cases of tests/probe/r11u577repro read EQUAL on the verified binary. The 8 residues
of tools/probe/r11u577repro read as the implementer's README says. One correction:
TR/t06_two_hops is not an abstention. The law fires on the first hop (mid2's copy,
`work@dut.u.u.addr_t.W`) and abstains on the second. Strict differences drop from 6 to 3; what
remains is golden's leaf copy, whose `W` the reader names `W`.

## Rows that read EQUAL and change bytes

- r11u205dec TP/t15, v11u278repro VT/vt04, v11u548repro PP/p16: not a string order. See fix 2.
  With the fix they are byte-identical to the base.
- BitsSelectedMember testflags (`--elabuhdm`): the dumps are identical. Decoded, ref_obj
  `app_id` 18:32-38 (`assign w_dyn = $bits(app_i[app_id].strb)`) moves from the bit_select to
  the hier_path and is renamed `work@dut.app_id`, the same object and change that convert the
  default row. Golden testflags holds two `app_id` references at 18:32 (one under the
  hier_path, one under a bit_select). Ours holds three, so one is an object golden does not
  have, and the walk reaches neither of the two ours changes. Golden cannot decide this object;
  the row stays EQUAL.

## relayed_typeparam_dependent_default (uhdm2rtlil)

The law renames one object: the unparented `logic_typespec` 61:38 (child's `logic
[IdxWidth-1:0]`), whose left-range operation's `IdxWidth` reference read
`work@child.idx_t.IdxWidth` and now reads `IdxWidth`. Golden has the same object
(an unparented logic_typespec 61:38, reference `IdxWidth` 61:45-53) with the name `IdxWidth`.
The row stays NOT_EQUAL because of an earlier uhdm-cmp difference (`rhsPath: logic_typespec`).

## Dump check (each switch on against off, every case of both passes' grids)

Only names change (object header names and `vpiFullName` lines), except:
§ elabCaSysCallRhsKeepsDef577, the index's parent (`bit_select` -> `hier_path`, 9 lines over
8 cases), and § lvMidSelTrailSelDoubled577, the bit_select's line/col span (88 lines over 16
cases). Every case that holds those lines reads EQUAL with the law, so golden has the same
parent and the same col/endcol. No other law changes a span or a parent.

## Byte scan (tools/probe/r11u577repro/onoff.py, verified binary)

`SLANG_UHDM=<verified binary> onoff.py --workdir <dir> --jobs 6 --pristine <base binary>
--off R11U577_OFF,R11V577_OFF` (the driver now takes several off switches and runs the two
verifier switches per row too):

    rows=43327 same=43264 DIFF=63 TIMEOUT=0 OFFDIFF=0

OFFDIFF=0 is the switch-off identity: with R11U577_OFF and R11V577_OFF every database of the
surelog and uhdm2rtlil corpora (both modes) and of the probe set equals the base binary's. The
63 rows are the implementer's 66 without t15, vt04, p16 (fix 2), each moved by the switch the
implementer names (TPRELAYREFS 16, VSTRAILSEL 18, CASTORPHANOPS 6, IPSWIDTHBARE 5, SYSCALLCA 3,
LVMIDSELTRAIL 15). Every probe row of the list, with its own switch alone, equals the base
binary's bytes (47 rows). With R11V577_TPRELAYINST_OFF (t15 vt04 p16 r17) or
R11V577_IPSOPBASE_OFF (q01 q05 q13 q15) the bytes are the implementer's binary's.

Older laws: no case of r11u178repro, r11v178repro, r11u198repro, v11u198repro, r11u244repro,
v11u244repro, r11u290repro, v11u290repro, r11u317repro, v11u317repro, r11u319repro,
v11u319repro (the case sets of § 178v, § 290, § 198, § 244, § 317, § 319) or of r11u574repro,
v11u574repro is in the DIFF list: each keeps its bytes, and so its verdict. The new arms' boundary
with them is held by the attack grid: BS a01 a02 a04 (§ 178v / § 290's cloned operation inside
a call), CO d09 (§ 198's namesake decline), WP x03 (§ 244's base beside the new width), PS
q08 q12 (§ 317 / § 319's index forms without a trailing range).

## Gate

One full gate (`tests/sweep.sh --workdir <dir>`, all five stages) on the verified binary,
after the law index was regenerated: exit 0, law index current.

    probe        regressions=0 conversions=14 changes=1 only-fresh=113 only-committed=0
    surelog      regressions=0 conversions=3 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil   regressions=0 conversions=10 changes=0 only-fresh=0 only-committed=0
    downstream   regressions=0
    sv-tests     regressions=0 conversions=0 changes=0

Movers, exactly the implementer's: surelog BitsSelectedMember default, ParamPortBareType
default / testflags; uhdm2rtlil ff_whole_array_reset_varselect_elem_write,
func_formal_struct_field_select_rmw, genscope_struct_array_elem_member_write,
inst_arr_dyn_read, param_port_bare_type (default / testflags); probe the 14 conversions of the
implementer's README and CHANGE r11u217verify/cases/IP/i04 fullname(3) -> fullname(2). (The
implementer's gate counted 42 probe and 5 surelog conversions with passes 569 and 575 unlanded
on its base; this base carries them.) Only-fresh: 54 cases of r11u577repro (EQUAL), 59 of
v11u577repro (48 EQUAL, 11 STRICT_NOTEQUAL, as the grid above reads them). The only surelog
TIMEOUT is Google testflags, a Surelog timeout the baseline records.

## Residues (new, beyond the implementer's)

- PS q09 (an interface INSTANCE's port connection `bus_if bi (.d(arr[k][7:0]))`): fullname(2),
  unchanged by the pass; the law covers module children only.
- CO d05 (an indexed part select whose base is a struct member, below a cast): fullname(2),
  unchanged (§ 198's walker declines a hier_path).
- CO d07 (`W'(...)`): the sized cast's ref_typespec, golden `x`, ours `work@dut.g[0].x`.
- WP x07 x08: golden's indexed part select drops the width path from its decompiled name
  (`r.id[0+:].id`); ours keeps it (`r.id[0+:C.u.w].id`) on an LHS and in a generate scope.
- GS m03 (`l.ops[1].e[1:0] = a`, a trailing part select): outside the arm, fullname(2).
- TR r09 (a package parameter in the bound), r15 (two leaves of different definitions, one
  writing: the shared object has two names, the law abstains), r17 (an in-module share
  relayed on: golden `<in>addr_t.W`, ours `<in>t.W`), r01 (a positional relay: `line`).
- BS a11 (`type`, unchanged).
