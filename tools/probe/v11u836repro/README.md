# Pass 836, verifier (v11u836repro)

Base: dada99edf1 (the pushed head; pass 830 and the downstream rule in it).
The implementer's patch was moved onto it with `git apply -3` by the master;
the merge was clean and its build is the rebased binary. Direction
everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.
Equality: uhdm-cmp, then the strict comparator of the campaign, the
collection on. Object identity: the object list of every database, keys
(kind, name, parent kind, parent name) and keys by place (with line:col).

## Verdicts

| law | verdict |
|---|---|
| § portDeclAttrsOnPort836 | ACCEPT-WITH-FIX: § explPortNameAbstains836v |
| § modAttrValue836 | ACCEPT |
| § macroInstConnInRange836 | ACCEPT |
| § memberSpanSkipsAttrs836 | ACCEPT-WITH-FIX: § memberSpanSkipsAttrs836v (four more sites) |

Switches of the verifier: `R11V836_EXPLPORT_OFF`, `R11V836_SPANSITES_OFF`,
both under `R11V836_OFF`; the extension also stops under the
implementer's `R11U836_MEMBERATTRSPAN_OFF` (it calls the same helper).

## 1. The merge and the implementer's numbers

The implementer's 66 cells (52 gate cases, 14 residues), base (the build of
dada99edf1) against the rebased binary, three runs: default view, the
elaborated view, `--single-unit`:

| | default | elab | single-unit |
|---|---|---|---|
| base not equal, pass STRICT_EQUAL | 35 | 35 | 35 |
| equal on both | 17 (3 with the module attribute's value moved to golden's) | 17 | 17 |
| not equal on both | 14 (the residues: a03, b07, b09, c01 nearer; D to K, p13, p25 bytes unchanged) | 14 | 14 |
| base equal, pass not | 0 | 0 | 0 |

All 52 gate cases STRICT_EQUAL in the three runs. Exit status 0 on every
run of our binary and of uhdm-dump.

Switch-off identity on the rebased binary: `R11U836_OFF=1` gives the
base's bytes on 66 of 66 cells in each of the three runs; the four
switches set together, the same. Each switch alone moves exactly its
law's cells: PORTDECLATTR 17 (the P cells), MODATTRVAL 4 (a01 a02 a03 a06),
MACROINST 11 (the B cells and c01), MEMBERATTRSPAN 10 (the A span cells).

The rows: every open nested row of uhdm2rtlil (127 tests, 254 rows) run on
the base and on the rebased binary by the `slang:` line of the control's
`cmds.txt`, from the test's directory, against the golden that file
names:

| | rows |
|---|---|
| CONVERSION (base not equal, pass STRICT_EQUAL) | 32 = 16 tests in both modes |
| moved, not equal | 26 = 13 tests in both modes |
| bytes unchanged | 196 |

The 16 tests: sv_elab_issues/issue_296 (v1); yosys_issues/issue_4442,
5010, 5099, 5115, 5957, 5979, 5996, 6041, 6089; slang_issues/issue_1475
(v2); sv_tests/22.5.1--define_expansion_4, _5, _9, _11, _13 (the
implementer's list: reproduced). The 13 moved tests and their key
distance (kind, name, parent kind and name; base to pass, the same in both
modes): issue_1782 30 to 26, issue_451_s1 22 to 20, issue_451_s2 22 to 20,
issue_455 22 to 20, issue_4413 9 to 4, define_expansion_1 11 to 8, _2, _3,
_10, _14, _15, _16, _17 7 to 4. Objects the pass writes that neither golden
nor the base has: 0 keys in every row; by place 0 except the three rows of
Surelog's bug C (section 3). Two rows exit 4 on both binaries (1126,
2029: slang's error, the base's too).

## 2. Generality: the held-out grids

Written from the constructs' axes (IEEE 1800-2017 5.12 for the attribute
sites; every construct a macro can write), not from the targets. 121
cells (three more Surelog rejects: a program with a non-ANSI port,
Q/q10 q25 q26: `[SYNTAX] 1`, not evidence, dropped). Both views. The
equal cells are `tests/probe/v11u836repro/cases`, the rest
`tools/probe/v11u836repro/cases`.

### Q: the attributes of a non-ANSI port declaration (§ portDeclAttrsOnPort836)

Axes: direction (input q01... , output q01 q04 q16 q17 q22, inout q02 with
`tri`), declared again as `wire`, `tri`, `reg`, `logic` vector, `integer`
(q17), with an initializer (q16), once in the declaration (`output reg`
q03: the base's road), a vector and a signed vector with the type in both
declarations (q05 q06), a list of names all declared again (q07) or one of
them (q24), two declarations into one `wire` (q08), the net declared first
with two groups (q23), the net with its own attribute and the port with two
groups (q15), three attributes in one group (q18), the value forms (an
operation q09a, a parameter q09b, a based literal q09c, a real q09d, an
unsized based literal q09e), a nested module (q11), a child with two
parameterizations (q13), a child in a generate-for (q14), two modules
(q20), separate declarations each with its group (q28), a port declaration
written by a macro (M/m40), an explicit port (q12 `.pa(a)`, q12b `.a(a)`,
q12c implicit, q12d no attribute), a concatenated port (q19), an ANSI
control (q21), an ANSI interface port (q27).

Golden puts the declaration's attributes on the port in 26 cells; the law
writes them there in 26 of 26 (q12b keeps another difference: the explicit
port's nets). 23 of them convert (STRICT_EQUAL both views).

BREAK found: q12 `module top(.pa(a), y); (* k = "v" *) input a; wire a;`.
Golden parents the attribute by a `logic_net pa` (a net named after the
explicit port); the law put a new attribute on `port pa`, an object golden
holds otherwise (by place: attribute k 2:6 under port pa, golden 0, base
0). Fix: § explPortNameAbstains836v (`R11V836_EXPLPORT_OFF`), the law
abstains when the port's name is not the declared name; the pair is q12b
(`.a(a)`: golden and the law on the port) against q12 (the base's bytes
now). Residue: golden's net named after the port (q12, q12c), another
mechanism.

Not reached (other mechanisms, bytes unchanged): an interface definition
(p13 p25), an ANSI interface port (q27: golden on a net `b`), a
concatenated port (q19).

### S, T: attributes on every other construct and the span rule (§ memberSpanSkipsAttrs836, § modAttrValue836)

| construct | golden | base | rebased | verified |
|---|---|---|---|---|
| final, always_comb, always_latch, always with a multi-line group, a comment after the group, initial in a nested module, a process in an interface and a program (s01 s02 s03 s15 s26 s16 s18 s20) | starts at the keyword | at `(*` | right | right |
| program instance, instance with two groups in a generate-if, interface instance in a generate-for, instance with an override (s04 s14 s17 s19) | at the type name | at `(*` | right | right |
| udp instance, one, two groups, in a generate-for, two in one statement (s05 t11 t19 t20) | at the type name | at `(*` | at `(*` | right (t20 keeps the second instance's terminals: another mechanism) |
| function in a module, an interface, a package, $unit, two groups, a DPI import (s13 t12 t13 t21 t18 t22) | at the keyword | at `(*` | at `(*` | right |
| task (t01) | at the keyword | at `(*` | at `(*` | right |
| clocking block, named and default (t04 t15) | at the keyword | at `(*` | at `(*` | right (t15 keeps its io declarations: another mechanism) |
| class method (t14) | at the qualifier | right (§ methodSpanSkipsAttrs144) | right | right |
| interface, program, package definition with an attribute (s25 t08 t09) | after the group, and the attribute object | at `(*`, no attribute | same | same (not reached: the attribute is missing too) |
| statement (s11) | attribute object on the assignment | none | none | none (not reached: another mechanism) |
| generate if and for, net, variable, parameter and localparam, case statement, typedef, modport, assertion, genvar, continuous assignment with two groups, gate with two groups (s06 s07 s08 s09 s10 s12 t02 t03 t05 t10 s21 s22) | | right | right | right |
| module attribute: an operation, a string, a based literal, a real in one group (s23), two modules (s24), two groups (s27) | the value | none | golden's | golden's |

So golden's span rule holds at every module item that can carry an
attribute group and whose object starts at the item; the implementer's
helper reached three of the seven sites. § memberSpanSkipsAttrs836v
(`R11V836_SPANSITES_OFF`) applies the same helper at the udp instance
(ModuleEmit.cpp, emitPrimitive), the non-class subroutine
(TaskFuncEmit.cpp) and both clocking-block sites (ModuleEmit.cpp): 13
cells, 11 converted, every one moved to golden's start, no other byte. The
definitions (s25 t08 t09) are not reached (the attribute is missing there,
an open mechanism of its own), nor is a statement's attribute (s11). s24's
remaining difference (the child's vpiDefLineNo: golden the attribute's
line) is the base's.

§ modAttrValue836 reaches every module attribute (s23 s24 s27 and the
implementer's): the value is golden's in every cell; both comparators
ignore it.

### M: macro-written constructs (§ macroInstConnInRange836)

The comparison the law repairs (an expanded location against a range in
the macro buffer) was looked for at every construct a macro can write: a
continuous assignment (m01), a process (m02), a port declaration (m03,
m40), a parameter override (m04, m38), a generate block (m05), a function
(m06), a task with arguments (m35), a declaration with an initializer
(m07), a statement (m08), a typedef and a variable of it (m32), a typed
localparam (m33), an enum and a struct variable (m34 m36), a connection
list written by a macro (m14), an interface instance (m16): equal on the
base and unchanged. So the fault stood at the instance's connection test
alone.

Macro-written instances: `.*` (m09), `.a` (m10), an unconnected `.y()`
(m11), an instance array (m12), two instances in one statement (m13), a
select as the argument (m15), a default-valued port omitted (m17), given
(m18, m27), the child written by a macro too (m19), in a generate-if
(m20), in a generate-for with and without the genvar as argument (m21
m22), the formal pasted into the name and the net (m23), an escaped name
(m24), positional (m25), a macro inside the argument list (m26), the
generate loop written by a macro too (m37), the override an expression of
the argument (m38), an attribute in the macro (m39). Golden writes the
connection in 21 of 21; the law writes it in 21 of 21; 14 convert. The
rest: the default-valued port (m17 m18 m19 m27, the same bytes as the
non-macro twins M/m30, M/m31: another mechanism), m21 (a reference named
after the macro's FORMAL, `ref_obj X` under the bit select of the
connection; the base writes the same name in the same place, the pass
adds none; an assignment in the same place is right, M/m28; the name is
read from the macro body's spelling at the generate-scope connection),
m24 (Surelog's bug C), m38 (the definition's param_assign takes the
macro argument's operation `N + 1`, the base's too, nearer by 16 dump
lines; the non-macro twin M/m41 is equal).

Cells right on the base and wrong after: 0 (both views, every grid).
Cells that die: 0 (our binary, uhdm-dump, both comparators: exit 0 on
every cell). Objects the pass writes that neither golden nor the base has:
0 keys in every cell; by place 0 except c01, M/m24 (bug C, section 3) and
q12 before the fix.

## 3. Surelog's bug C

Minimal source (`tools/probe/r11u836repro/cases/C/c01_escaped_paste`):

    `define MK(NAME, SIG) mod \inst_``NAME (.sig(SIG));
    module mod(input logic sig); endmodule
    module top(input logic s1, input logic s2);
      `MK(A, s1)
      `MK(B, s2)
    endmodule

Surelog v2.3: `[WRN:PP0113] dut.sv:1:9: Unused macro argument "NAME".`, no
error, preprocessed text `mod #~@inst_NAME#~@(.sig(s1));` twice, two
instances `work@top.inst_NAME` in one scope. slang (ours): `work@top.inst_A`
and `work@top.inst_B`.

IEEE 1800-2017 5.6.1: an escaped identifier runs from `\` to white space
and holds any printable character, so `\inst_``NAME` read as one token
keeps both backticks and is not a formal (name `inst_``NAME`); 22.5.1: in
macro text ``` `` ``` delimits lexical tokens so that an identifier is
built from an argument (name `inst_A`). Surelog does half of each: it
removes the ``` `` ``` and does not substitute NAME, a name neither reading
gives, and it gives two instances of one name in one scope without a
diagnostic. Confirmed as Surelog's bug (record only).

The three rows by place (both modes): what the pass adds that neither
golden nor the base has is golden's object under golden's other name:
`module_inst inst_A 8:5 ^module_inst work@top` and `inst_B 8:5` against
golden's two `inst_NAME 8:5` (the base had them at 7:5, the attribute's
line: the span law moved them to golden's line); in 451_s1 and 455 the
elaborated HighConn `ref_obj sig1 8:26 ^port sig` and `sig2 8:26` against
golden's `ref_obj sig1 8:30` and `sig2 8:30` under the port `sig` of
`inst_NAME`, four columns over: the width of golden's unsubstituted name.
Key distances 22 to 20 in the three rows, both modes. No object golden
lacks.

## 4. Earlgrey_f49474bc

One export, default mode, through earl/run.sh, on the rebased binary:

| binary | time | max RSS | uhdm-cmp first difference | objects ours | golden-only keys (by place) | ours-only keys |
|---|---|---|---|---|---|---|
| base (head dada99edf1; v11u830repro item 9, the control's bytes) | 15:05 | 6.88 GB | packed_array_typespec `top_racl_pkg::racl_policy_vec_t` decompile | 8619426 | 747357 | 184606 |
| rebased (pass 836) | 11:45 | 7.09 GB | the same | 8619922 | 746861 | 184606 |

496 objects added; golden-only keys fall by exactly 496 and ours-only
keys do not change: every added object is golden's by kind, name, line,
column and parent (the keys of the list hold the place).

Census (earl/census, definitions and instances, golden against the
control's database and against the rebased export):

| | base | rebased |
|---|---|---|
| definitions EQUAL / STRICT / CMP | 385 / 106 / 236 | 385 / 106 / 236 (every one the same verdict) |
| instances EQUAL / STRICT / CMP | 26979 / 2282 / 3730 | 27055 / 2309 / 3627 |

Instance moves: 76 CMP to EQUAL, 27 CMP to STRICT, 18 CMP stay CMP with a
later first difference; all 121 are instances of
`prim_sparse_fsm_flop` written by the `PRIM_FLOP_SPARSE_FSM` macro
(prim_flop_macros.sv:46), whose first difference on the base was the
missing connection `ref_obj(clk_i) prim_flop_macros.sv:52:18 ^port`.
No definition or instance that was equal is unequal; no item moves away.

## 5. The neighbours

Every probe case of tests/probe and tools/probe whose source holds an
attribute instance or a macro definition (1971 cases; the passes whose
laws stand at emitPorts, fillNetAttrs, emitModuleDef, emitInstance,
emitInterfaceInstance, emitProcess and the four sites of the fix have
their cases among them), base against the verified binary, default and
elaborated views with `--single-unit`, bytes: 12 cases move, in both
views; exit status the base's on all 3942 runs.

| case | base | verified | |
|---|---|---|---|
| tests/probe r11u402repro TA/ta02_attr_val, v11u402repro VA/va01_two_attrs, v11u640repro AT/x01_two_names_group, AT/x11_str_val, landing/a01_two_modules_two_attrs | STRICT_EQUAL | STRICT_EQUAL | the module attribute's value now golden's (gn 0) |
| tools/probe r11u424repro RF/rf07, r11u585repro PP/p04_inst_named, v11u168repro M/m13, v11u257repro R/vr19_macro_body_reordered, v11u675repro VS/w06_inst_attr, v11u792repro X/x34_macro_inst_after, v11u803repro L/l27_instname | CMP_FAIL (w06 STRICT_NOTEQUAL) | STRICT_EQUAL | residues of older passes that convert, both views |

No moved case adds an object neither golden nor the base has.

## 6. The master's cells

| cell | base | rebased | verified (both views) |
|---|---|---|---|
| y01 | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL |
| y02 | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL |
| y03 | CMP_FAIL | CMP_FAIL, the base's bytes | the same |

y03's first difference, and its only one: `(* sig *) logic s;` in the
INTERFACE `ifc`: golden lists `attribute sig 5:6` on `logic_net s`
(definition and its listing), ours none. An attribute on a signal of an
interface definition: the interface family of the abstention (p13 p25 and
s25), not a mechanism of this pass.

## 7. Gate and content scan

Prediction, written before the gate (verified binary, `--corpus "probe
surelog uhdm2rtlil svtests"`): exit 0; `regressions=0` in every stage.
Probe: only-fresh 153 (the implementer's 52 and the verifier's 101), all
EQUAL; no other mover. Surelog: no CONVERSION; Earlgrey_f49474bc stays
CMP_NOTEQUAL in both modes (content moved: the 496 connections). uhdm2rtlil:
32 CONVERSION lines, the 16 tests of section 1 in both modes, and no
other. svtests: no CONVERSION. No SLANG_CRASH row. Content scan against
control/base830: the 153 fresh probe cases, the 32 converted rows, the 26
moved open nested rows of section 1, Earlgrey_f49474bc in both modes, and
possibly rows with an attributed function, task, udp instance, clocking
block, process or instance, a module attribute with a value, or a
macro-written instance (content toward golden only).

Gate, measured (verified binary md5 aa8f850e0e56..., the tree's build;
`--corpus "probe surelog uhdm2rtlil svtests"`): exit 0; golden cache
10120 of 10125 runs.

| stage | line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=153 only-committed=0` (153 new, all EQUAL: the implementer's 52 and the verifier's 101) |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=32 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` (EQUAL=1952 of 2346; the one TIMEOUT is uvm_tb_build_ss_tb, TIMEOUT in the baseline) |

The 32 CONVERSION lines are the 16 tests of section 1 in both modes, and
no other. No SLANG_CRASH row. Earlgrey_f49474bc CMP_NOTEQUAL in both
modes; its default-mode database is byte-identical to the rebased export
of section 4 (the census holds for the verified binary). The movers are
the prediction's.

Content scan against control/base830 (strict comparator of the campaign,
`--canon-fullname 2`): 72904 pairs with different bytes; 72689
STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the probe case t07 and the tnoc row:
known, not this pass's), 153 ONLY_SWEEP (the fresh cases), 58 NOT_EQUAL,
2 STRICT_NOTEQUAL. Every listed row outside the pass's cases:

| rows | reading |
|---|---|
| the 16 converted tests, both modes (30 NOT_EQUAL, 5010's 2 STRICT_NOTEQUAL line) | the gate's CONVERSION lines |
| issue_1782, issue_4413, define_expansion_1, _2, _3, _10, _14, _15, _16, _17, both modes | open, toward golden by keys (section 1); no object neither golden nor the base has, by key and by place |
| issue_451_s1, _s2, issue_455, both modes | open, toward golden by keys 22 to 20; by place only golden's objects under bug C's name (section 3) |
| Earlgrey_f49474bc default | 496 objects added, all golden's by place; census: no item moves away (section 4) |
| Earlgrey_f49474bc testflags | key list of the gate's database against the control's: 496 added, 0 removed, every added key golden's by place (golden-only 735519 to 735023) |

No other row moved. The uhdm2rtlil rows whose bytes moved while their
verdict stayed not equal (where a downstream verdict can move): 1782,
451_s1, 451_s2, 455, 4413, define_expansion_1, _2, _3, _10, _14, _15,
_16, _17.

## Residues (ranked by the rows they hold)

1. Surelog's bug C (451_s1, 451_s2, 455, c01, M/m24): not a target.
2. Interface definitions: a port declaration's attributes (p13 p25), a
   signal's attribute (y03), the definition's own attribute and span
   (s25); program and package definitions (t08 t09).
3. A default-valued input port of the child (b09, M/m17 m18 m19 m27, the
   non-macro twins M/m30 m31).
4. A connection reference named after the macro's formal in a generate
   scope (b07, M/m21): the base's name.
5. The explicit port's net named after the port (q12 q12c).
6. A statement's attribute (s11); an ANSI interface port's attribute (q27);
   a concatenated port (q19); the parameter override as an expression of a
   macro argument (m38); the second udp instance's terminals (t20); a
   default clocking block's io declarations (t15).

No independent second verifier: this README is the verifier's.

## Landing check (master, land-change 1a)

The verified patch applied on the head (the verifier's base; the merged
sources hold exactly the verifier's change; every other file equal to the
verifier's tree); the tree's build is the landing binary. Base binary:
the build of the head before the pass.

- The pass's own 191 single-file cells (153 gate cases and 38 evidence
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases: 64 were not equal on the base and 33
  judge-equal with a strict difference, and all 153 read STRICT_EQUAL (6
  of the 56 that were equal get other bytes: the module attribute's
  value, which no comparator reads). Evidence cells: 2 more reach
  STRICT_EQUAL in the parse view and 5 in the elaborated one, 14 and 11
  move and stay not equal, 22 keep the base's bytes. No run of the
  landing binary dies.
- By reached keys, on 382 cell-views: 216 are nearer to golden than on
  the base, 162 at the same distance and 4 further: the two cells of the
  escaped-identifier paste in both views (`c01_escaped_paste`,
  `m24_escaped_space`), which the verifier names as the residue of
  Surelog's own handling of that macro. By place there, the pass writes
  the connection reference of the second macro instance, which the base
  dropped (2 objects on `c01`, 1 on `m24`). Golden holds that reference
  four columns to the right, under the instance name it leaves
  unsubstituted. No object golden holds is removed, and the three suite
  tests with this macro are nearer to golden by keys (22 to 20).
- 196 held-out cells of earlier landings (194 with a database in the
  elaborated view, as on the base): every one keeps the base's bytes in
  both views.
- The three cells written for this pass before the verifier's report:
  `landing/z01` (non-ANSI ports with one and several attribute groups
  and values of three kinds, a port declared again, attributes before a
  process, an instance and an instance in a generate loop, a module
  attribute with a value) and `landing/z02` (instances written by
  macros: the formal as a net and as the instance's name, two instances
  from one macro, a macro that calls a macro, a parameter override,
  inside a generate block) were not equal on the base and read
  STRICT_EQUAL in both views. `landing/z03` (the control without a
  macro) keeps the base's bytes: its one difference is the attribute of
  a signal inside an interface, the family the pass abstains on.
- Cells right before and wrong after: 0.

### The landing gate

One full gate ran for this pass and pass 835 together, on the build of
the tree that holds both (the two passes were verified on the same base,
each with its own gate of every stage but the downstream one). It exits
0:

- probe: `regressions=0 conversions=3 changes=0 only-fresh=273
  only-committed=0`. 153 of the fresh cases are this pass's, all EQUAL.
  The conversions and the other 120 are pass 835's.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`, the csv byte-equal to the baseline.
- uhdm2rtlil: `regressions=0 conversions=126 changes=2 only-fresh=0
  only-committed=0`. 32 conversions are this pass's (16 tests in both
  modes, the rows the verifier's gate converted, read the same here).
- downstream: `regressions=0`. Of this pass's tests 26 change their
  verdict: 25 to IDENTICAL (13 of them were DIVERGENT, 11 EQUIVALENT, 1
  STATUS_DIFF) and 1 from STATUS_DIFF to EQUIVALENT. Eight of the 13
  macro-expansion tests read IDENTICAL downstream while their databases
  are not equal yet.
- svtests: `regressions=0 conversions=0 changes=0`, the csv byte-equal
  to the baseline.

The content scan against the sweep of the base lists 159 rows whose
bytes moved and the 273 fresh cases: exactly the union of the rows the
two verifiers' scans list (60 for this pass: the 16 converted tests, the
13 open tests that move toward golden and Earlgrey_f49474bc, in both
modes). 11 more rows get other bytes and stay strictly equal: the value
of a module's attribute, which neither comparator reads.

This commit promotes the rows this pass earned: its 153 probe cases, its
32 rows of uhdm2rtlil and the downstream verdicts of its tests. Pass
835's rows are promoted by its own commit.
