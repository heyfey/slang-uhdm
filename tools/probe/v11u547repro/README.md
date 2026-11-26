# v11u547: verification of pass 547 (r11u547)

Verdict: **ACCEPT-WITH-FIX**. The implementer's patch broke two baseline rows and nine
pristine-right cells. Six fixes, each switched under `fixOn(547, "R11V547_<X>_OFF")`, put them
back. Final base **66be64101** (pass 545 landed). The implementer worked at 63dd0f712, and the
patch rebased cleanly except for tests/LAWS.md, which was regenerated. Direction in every note:
golden = Surelog v1.88; ours = slang-uhdm.

## Reproduction (implementer's claim, at 63dd0f712)

- The 39 implementer cases read EQUAL on the patched binary. Pristine reads: PQ x5
  STRICT_NOTEQUAL, UF x2 STRICT_NOTEQUAL, SH x10 / UA x4 / VP x4 / TA x4 NOT_EQUAL, and 10
  controls EQUAL. All of this matches the claim.
- Claimed movers were reproduced: uhdm2rtlil 16 row-modes, Surelog PackedTableRangeTail and
  VarPortUnpackedDim d/t.
- Not claimed and found by the full stage: **uhdm2rtlil type_param_unpacked_port d/t went
  CMP_EQUAL -> CMP_NOTEQUAL** on the implementer's binary.
- Probe: the claim was 65 -> EQUAL and 10 -> STRICT_NOTEQUAL. The full stage measured
  66 -> EQUAL, 10 -> STRICT_NOTEQUAL and 2 STRICT_NOTEQUAL -> EQUAL (r11u260repro X x08,
  r11v11u118repro v28). All of them are conversions.
- Citations checked, all exact: CompileModule.cpp:268/287/314; DesignComponent.cpp:230-270;
  CompileHelper.cpp:203-209, 251-256, 1790-1797, 2149-2158, 2175; NetlistElaboration.cpp:217,
  271-283, 451-560, 2177-2195, 2245-2257; CompileExpression.cpp:3790-3794;
  UHDM templates/BaseClass.cpp:100.

## Breaks found (pristine right -> patched wrong) and the fixes

| switch | law | break | fix |
|---|---|---|---|
| R11V547_IPSPARENT_OFF | § pkgQualVsIpsColons547 | PQ f04 `RC[3][8+:4] + d`, f05 `?:`, f06 always_comb `^`, g01 `^` inside a concat, g08 as an index, g09 `&`: EQUAL -> STRICT_NOTEQUAL (golden keeps `work@dut.tp::RC.tp::RC`). In NOT_EQUAL rows the name also regressed: f07 return, f09 port actual | the colon name only when the select's syntactic parent (parentheses skipped) is an assignment, a nonblocking assignment or a concatenation (golden g04, g05, g07, g11, g12 read the colon name) |
| R11V547_IPSGEN_OFF | § pkgQualVsIpsColons547 | f14: an elaborated gen-scope continuous assignment's clone is golden `work@dut.gb[0].tp::RC.tp::RC`, and ours took the colon name | abstain under `inGenScopeCa67` |
| R11V547_TPDEFSTRUCT_OFF | § typeParamArrLeafIsVar547 | **uhdm2rtlil type_param_unpacked_port d/t** CMP_EQUAL -> CMP_NOTEQUAL; TR r2 (explicit override with the default's own struct) EQUAL -> NOT_EQUAL; TR r4 STRICT -> NOT_EQUAL | abstain when the type parameter's DEFAULT type is a packed struct. Surelog's member scan reads the typespec compiled for the name in the definition, which is the default (golden array_net for every such port and body array). The default is read off the definition syntax, because an overridden instance parameter has none |
| R11V547_TPARRNET_OFF | § typeParamArrLeafIsVar547 | TA d06 `wire T w [1:0]`: we emitted an array_var for an explicit net (NetlistElaboration.cpp:2206 `netKeyword` -> isNet) | abstain for a Net with an explicit net keyword (a body NetDeclaration or a NetPortHeader) |
| R11V547_PHSIZE_OFF | § ownParamPhantomElabPa547 | SH a15 `parameter logic [7:0] N = 8'd200` over a package `logic [3:0] N`: the phantom constant took size 8, golden 4 (adjustSize on the import's typespec, NetlistElaboration.cpp:578) | the phantom keeps the import constant's size. A string keeps the own value's size (a11: 24) |
| R11V547_MULTIPHANTOM_OFF | § ownParamPhantomElabPa547 | SH a02 (`$unit` import, the implementer's sh05 residue), a05 (two wildcard packages), a07 (re-export): the second import occurrence's param_assign kept the import's Lhs and value | every imported-Lhs param_assign of the name is a phantom, and only the first one leads. Pristine was NOT_EQUAL here; these are wrong -> right conversions on the law's own surface |

## Attack grid (106 new cases; cmp/strict on pristine 66be64101 -> verified binary)

| group | axis | cases | result |
|---|---|---|---|
| SH (28) | explicit plus wildcard import, `$unit` import, body localparam unused, nested instances with overrides and defaults, two packages, type parameter, re-export, qualified `p::N` read, interface, generate if, string, unpacked array, function, package shadowing a package, width mismatch, signed vs unsigned, generate-block local, a parameter computed from an import, two packages with a struct | 21 NOT_EQUAL -> EQUAL; h01 NOT_EQUAL -> STRICT_NOTEQUAL; 6 residues |
| UA (5) | ANSI seq with initial, ANSI `output reg q = 0`, grouped inputs, two UDPs with several instances; non-ANSI with initial (control) | 4 -> EQUAL, 1 control EQUAL |
| VP (11) | `input var`, ascending range, non-ANSI in/out, `var int`, implicit `var`, struct element, always_ff, sub instance, two non-ANSI ports, packed (control) | 8 -> EQUAL, 3 EQUAL controls |
| TA (16) | union, enum logic/int, bit vector, same-as-default, `wire T`, input port struct, scalar, two instances mixed, typedef vector, 2-state struct, always_ff, 2-D, `input wire T`, default vector port, interface, relay | 6 -> EQUAL, 2 EQUAL controls, 1 STRICT (d10, on pristine too), 8 residues (all byte-identical to pristine) |
| TR (7) | type-parameter relays and same-as-default overrides | r1, r5, r6, r7 -> EQUAL; r2 EQUAL; r4 STRICT as on pristine; r8 residue |
| UF (5) | two includes, packed bound (control), port unpacked, lo:hi range, `$unit` localparam with a for | 3 STRICT -> EQUAL, 1 control, e03 residue |
| PQ (33) | descending, variable index and offset, operands of `+ ?: ^ &`, always_comb, function, imported (control), port actual, unpacked table, one level, local (control), bit select (control), gen block, unary, replication, concat in always_comb, concat in a binop, always_ff, index, localparam Rhs, paren, initial, interface, sub instances | 12 STRICT -> EQUAL; 8 EQUAL (the 6 fixed breaks plus 2 controls); g14 STRICT as on pristine (4 -> 2 fields); 12 residues |

78 cases (74 EQUAL, 4 STRICT_NOTEQUAL: TA d10, TR r4, PQ g14, SH h01) moved to
tests/probe/v11u547repro/cases with a LAW file each. 28 residues are under
tools/probe/v11u547repro/cases.

## Residues (wrong on both binaries)

| case | first difference (golden / ours) |
|---|---|
| SH h02 `int N = 77` over `logic [3:0] N` | phantom value: golden UINT:13 (77 truncated by adjustSize) / ours 77 |
| SH h01 body localparam, wider | STRICT file: the leading phantom's own logic_typespec has golden 7:14 / ours no location |
| SH h03 two packages + body localparam | the leading phantom with two occurrences: golden leads with p's assign, ours with q's |
| SH a08 qualified `p::N` beside an own N | the `p::N` constant's ref_typespec: golden none / ours int_typespec |
| SH a14 package shadows a package import | a package-side drop (`package q; import p::*; parameter N`): extra ref_typespec, not decoded |
| SH a06 type parameter shadow, a18 generate-local shadow | byte-identical to pristine |
| TA d01 union, d02/d03 enum, d04 bit, d06 wire, d14 `input wire T`, d15 default port, d16 interface; TR r8 | byte-identical to pristine (outside the law, or the law abstains) |
| UF e03 `input logic a [FW]` | port-array bound, the same count of differences as pristine |
| PQ f07, f09, f11, f13, f14, g02, g06, g10, g15, g16 | byte-identical to pristine (earlier decompile differences) |
| PQ g03 replication, g13 function assign | moved toward golden (dump differences 71 -> 67, 15 -> 11), still NOT_EQUAL |

## Switch-off identity

- 165 runs: every case of both passes (39 + 106, the residues included) plus 20 random
  tests/probe cases (seed 5471). With `R11U547_OFF=1`, and again with all 14 switches set (8
  laws plus 6 fixes), each database is **byte-identical to the pristine 66be64101 binary** (165
  of 165 for each). The output was deleted before every run.
- Each switch alone moves only its own group: UDPANSINOIO 8 (UA), OWNDROPSIMP 36, SHADOWNOFOLD
  27, PHANTOMPA 35 (SH), VARPORTARR 12 (VP), TPARRVAR 15 (TA/TR), UNITCLONEFILE 6 (UF),
  VSIPSCOL 20 (PQ); the fixes IPSPARENT 11, IPSGEN 3 (PQ), MULTIPHANTOM 6, PHSIZE 3 (SH),
  TPARRNET 2, TPDEFSTRUCT 2 (TA/TR).
- 20 random uhdm2rtlil rows x 2 modes (seed 5470, at 63dd0f712): 38 databases, all
  byte-identical to pristine with `R11U547_OFF=1` and with all switches set.

## Full gate (verified binary at 66be64101, against control /tmp/int545, fenced tests excluded)

| stage | result |
|---|---|
| probe 36556 | 117 new cases (113 EQUAL, 4 STRICT_NOTEQUAL); NOT_EQUAL -> EQUAL 66, NOT_EQUAL -> STRICT_NOTEQUAL 10, STRICT_NOTEQUAL -> EQUAL 2; **0 regressions** |
| uhdm2rtlil 3066 | CMP_NOTEQUAL -> CMP_EQUAL 12 (ff_dead_both_branches, ff_dead_guarded_reset, lrm_udp_combinational, lrm_udp_sequential, typaram_struct_array_elem_read, typaram_struct_array_pattern_write, d/t); STRICT_NOTEQUAL -> CMP_EQUAL 4 (genfor_unit_param_bound, pkg_param_table_varselect_partsel, d/t); **0 regressions** |
| Surelog suite 1758 | VarPortUnpackedDim d/t CMP_NOTEQUAL -> CMP_EQUAL; PackedTableRangeTail d/t STRICT_NOTEQUAL -> CMP_EQUAL; **0 regressions** |
| sv-tests 2346 | regressions 0, conversions 0, changes 0 |
| downstream 1533 | typaram_struct_array_pattern_write DIVERGENT -> IDENTICAL; ff_dead_both_branches, ff_dead_guarded_reset, ff_nested_cfg_guard EQUIVALENT -> IDENTICAL; not identical and not excused 0 |

At 63dd0f712 the same gate on the implementer's binary plus the first four fixes still read
type_param_unpacked_port d/t CMP_EQUAL -> CMP_NOTEQUAL. That reading is the reason for
TPDEFSTRUCT. Every other row matched the final run.
