# r11u498 — the member typespec on a struct-pattern parameter's member read (v1.88)

Base 83a9790fa (the v1.88 matrix with passes 494 to 497). Target: the largest residue pass 497 left
(its README, Residues 1 and 2): the golden has a `ref_typespec` ours lacks on the constant a member
read `P.m` of a struct parameter with an assignment-pattern value hands back. No independent
verifier has run on this pass yet.

Census of the control sweep /tmp/int497 (first uhdm-cmp difference, golden-only `ref_typespec`,
walked to its owner in the golden dump): 655 probe rows, of which 446 have the owner constant
inside a struct parameter's `tagged_pattern`/`operation`/`param_assign` (the face), 95 a
`logic_typespec` owner (Residue 3 of pass 497, not this rule), the rest scattered. Golden-only
typed copies of a pattern member literal, by their `vpiParent` (481 rows: the 446 plus the 35 with
a `constant` head whose only difference is `vpiTypespec`): continuous-assignment Rhs 386 objects
(always typed when it is a member read), the instance's param_assign positional operand typed in
place 215, a member read inside another pattern 125, a struct member's default 62, a range 13.

## Verdict

Two switched laws in src/ModuleEmit.cpp (`UhdmExporter::stampPatMemberReadTs498`, called from
src/UhdmExporter.cpp after `drainPaAsmMemberSlice`). Probe: 291 rows leave NOT_EQUAL (225 EQUAL,
66 STRICT_NOTEQUAL), no row regresses; corpus: 6 rows CMP_NOTEQUAL -> CMP_EQUAL (strict equal), no
regression. The struct-member-default face (59 rows) and the `logic_typespec` face (96 rows) are
NOT this rule (see Residues).

## The rule (Surelog's bundled UHDM ffb2734, new in v1.88: UHDM 99071e8 "ExprEval: fold pattern values against declared geometry", not an ancestor of the v1.87 pin c756248)

`ExprEval::hierarchicalSelector`, assignment-pattern arm
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:3740-4090):

- the member's declared typespec `bMemberTs` is found by walking the base parameter's typespec
  down the select path (:3808-3870, only with an instance);
- NAMED operand whose pattern is a constant: `reduceExpr` hands the constant back, and when it
  has no typespec a fresh `ref_typespec` to the member's typespec (taken from the walked
  operation's struct typespec) is attached (:3947-3971);
- POSITIONAL constant at the member's index: the same stamp from `bMemberTs` (:4021-4033);
- a nested pattern operand is stamped with the tagged_pattern's member-NAME string_typespec
  (:4004-4013), which is no struct, so a read one level further (`C.i.d`) finds no struct and
  leaves the leaf bare (grid ca09; probe r11u154 np n1, v11u274 VR vr10 golden bare).

The object stamped is the object walked, in place. Which object that is was decoded by pass 289
(tools/probe/r11u289repro/README.md): `UhdmWriter::writeCont_assign`
(third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2096, reduce at :2142/:2263) reduces the Rhs
through `CompileHelper::reduceExpr -> ExprEval::reduceExpr -> decodeHierPath ->
hierarchicalSelector` (measured with a gdb breakpoint on the v1.88 binary, grid m14/m15); a
package parameter's read walks the operand itself (adjustSize clones a vpiUIntConst afterwards,
so the clone and the operand are both typed: ca13), an instance's own parameter a clone (q01:
golden param_assign operand bare, cont_assign constant typed). A parameter initializer of the
instance (`localparam int W = CFG.DAT * 2`) walks the instance's elaborated param_assign value:
its positional operand is typed in place. The ref_typespec has no vpiName; its vpiFullName is the
reducing scope (`work@top.u`, a generate scope's `work@top.g`). Golden's actual is an elaborated
clone of the member typespec in the weakly-referenced tail; ours points at the emitted member
typespec, which uhdm-cmp and the strict comparator read equal on every grid cell.

## Law 1 — § patMemberReadTs498 (switch R11U498_CAMEMBERTS_OFF)

An elaborated continuous assignment whose Rhs is a depth-one member read `P.m` (`P` a struct
parameter whose value is an assignment pattern, directly or through references to other
parameters, an override included) and whose emitted Rhs is a constant without a typespec gets a
`ref_typespec` to member `m`'s typespec (the emitted `typespec_member` at the field's location).
For a PACKAGE parameter the instance's param_assign operand at the same span is stamped too when
it is a separate object (the adjustSize clone). Abstains: a nested read, a value that is not a
pattern (ca17 `'0`, ca18 a function value), a constant that already has a typespec, the
definition view.

## Law 2 — § patMemberReadInPlaceTs498 (switch R11U498_INPLACEMEMBERTS_OFF)

A depth-one member read `P.m` (bare name, optionally selected: `CFG.d[0]`) in a PARAMETER or
LOCALPARAM initializer of an instance whose own parameter `P` is pattern-valued: the instance's
elaborated param_assign positional constant operand for `m` gets the member's typespec in place.
Abstains, each measured: a declared dimension (ip02, ip03, r11u137 hb07), a replication count
(ip03), a generate condition (r11u137 hb04), a continuous assignment operand under a non-constant
`?:` (r11u435 PS/PM, r11u167 rs, r11u195 S: golden bare) or in a constant sum over
package-referenced parameters (r11u143 pq03), procedural code, subroutines. A first version that
stamped every non-procedural read regressed 165 probe rows (123 EQUAL, 42 STRICT_NOTEQUAL), all of
those shapes; the parameter-initializer predicate regresses none.

`R11U498_TRACE=1` prints one line per stamp, the reads found and a `stamped N` summary.
`R11U498_OFF=1` gives the pristine bytes (60 of 60 probe cases md5-identical to
/tmp/pris_83a9790fa.bin).

## Grid (golden = Surelog v1.88; harness verdict, pristine -> law)

| case | shape | pristine | law |
|---|---|---|---|
| CA ca01_pkg_qual | `assign o = p::P.a` | NOT_EQUAL | EQUAL |
| CA ca02_pkg_import | imported `P.b` | NOT_EQUAL | EQUAL |
| CA ca03_mod_local | module localparam | NOT_EQUAL | EQUAL |
| CA ca04_mod_param_default | instance parameter default | NOT_EQUAL | EQUAL |
| CA ca05_override_pkg | `.C(p::B)` | NOT_EQUAL | EQUAL |
| CA ca07_iface | interface parameter | NOT_EQUAL | EQUAL |
| CA ca08_genscope | read in a generate scope | NOT_EQUAL | EQUAL |
| CA ca09_nested_tagged | `C.i.d` (abstains) | EQUAL | EQUAL |
| CA ca12_default | `'{a: .., default: ..}` | NOT_EQUAL | EQUAL |
| CA ca13_unsized_import | unsized literal, operand twin | NOT_EQUAL | EQUAL |
| CA ca14_two_reads | two cells, one member | NOT_EQUAL | EQUAL |
| CA ca15_two_inst | override + default instances | NOT_EQUAL | EQUAL |
| CA ca16_enum_member | struct with an enum member | NOT_EQUAL | EQUAL |
| CA ca18_func_value | function-valued parameter (abstains) | EQUAL | EQUAL |
| CA ca19_ref_chain | `Q = P; Q.n` | NOT_EQUAL | STRICT_NOTEQUAL (fullname) |
| CA ca21_string_member | string literal member | NOT_EQUAL | EQUAL |
| CA ca22_cast_member | `16'(300)` member | NOT_EQUAL | EQUAL |
| CA ca23_concat_member | `{4'h1, 4'h2}` member | NOT_EQUAL | EQUAL |
| CA ca24_two_cells_iface | interface, two cells | NOT_EQUAL | EQUAL |
| IP ip01_localparam | `localparam W = CFG.DAT * 2` | NOT_EQUAL | EQUAL |
| IP ip02_range | `logic [CFG.DAT-1:0]` (abstains) | EQUAL | EQUAL |
| IP ip03_port_range | port range + replication (abstains) | EQUAL | EQUAL |
| IP ip05_bitsel_localparam | `localparam B = CFG.d[0]`, `CFG = pk::C` | NOT_EQUAL | STRICT_NOTEQUAL (file) |
| IP ip06_always_ctl | procedural read (abstains) | EQUAL | EQUAL |
| IP ip07_gen_localparam | localparam in a generate block | NOT_EQUAL | STRICT_NOTEQUAL (col) |

These 25 cells are moved to tests/probe/r11u498repro/cases/ with LAW files. Grid residues
(tools/probe/r11u498repro/cases/, first differing object, golden vs ours): ca06 and ip08 (literal
override `.C('{...})`: the elaborated param_assign Rhs operation, golden at the override span,
ours the default's); ca10 `p::P.i.d` and ca11 positional `'{8'h11, 8'h22}` (ours has a
ref_typespec to the struct on the elaborated operation that golden lacks); ca17 `'0` default
(golden folds `C.n` to a typed constant, ours keeps the hier_path); ca20 unpacked struct (a
typespec_member ours lists, golden does not); ip04 `(PS.x == 8'd1) ? ..` (a fold value).

## Movers

Probe, measured with scripts/check_probe.py --filter on 1882 cases (the 1547 tests/probe cases
whose source has a struct and an assignment pattern, the 481 cluster rows, a 300-case random
boundary of the rest; seed 498), binary vs control /tmp/int497:

| | rows |
|---|---|
| predicted movers (cluster rows whose every typed-copy mismatch is a cont_assign Rhs or a positional param_assign operand) | 342 |
| predicted, NOT_EQUAL -> EQUAL | 217 |
| predicted, NOT_EQUAL -> STRICT_NOTEQUAL | 63 |
| predicted, still NOT_EQUAL | 62 |
| unpredicted, NOT_EQUAL -> EQUAL (r11u289 MG g07_modlocal, MS m09_modlocal m10_modparam_default m23_modparam_gen m31_modlocal_twoca, r11u301 SC c03_lit_width_ctl, r11u88 grid x6_ifdefcast, v11u114 grid set1 g22: outside the cluster list, their control head was another object) | 8 |
| unpredicted, NOT_EQUAL -> STRICT_NOTEQUAL (v11u268 VQ vq12, r11v66 a3_inst66, v11u435 VM vm15) | 3 |
| regressions (EQUAL or STRICT_NOTEQUAL -> worse) | 0 |
| boundary sample (300) moved | 0 |

Cluster: 481 rows, 281 leave NOT_EQUAL, 200 stay. Probe totals on the 1882: EQUAL 1327,
STRICT_NOTEQUAL 221, NOT_EQUAL 334 (control: EQUAL 1102, STRICT_NOTEQUAL 155, NOT_EQUAL 625). The
STRICT_NOTEQUAL `file` differences are partly the worktree checkout path (goldens carry the main
checkout's path); the gate runs from the main checkout.

Corpus (scripts/verify_golden.py --filter, main-checkout harness, both modes; row lists from
results/golden_*.csv minus the FENCED= names; candidates = rows whose control head is a
golden-only ref_typespec, plus 20 random CMP_EQUAL names per corpus as boundary):

| corpus | names measured | moved | rows |
|---|---|---|---|
| surelog | 37 (17 candidates + 20 boundary) | 2 | PackStructField default/testflags CMP_NOTEQUAL -> CMP_EQUAL, strict equal (v1.87 baseline CMP_EQUAL) |
| uhdm2rtlil | 42 (22 candidates + 20 boundary) | 4 | struct_param_pattern_packing default/testflags, StructLocalParam default, StructParameter default CMP_NOTEQUAL -> CMP_EQUAL, strict equal (v1.87 baseline CMP_EQUAL) |

No corpus row regresses; 30 surelog and 40 uhdm2rtlil candidate rows stay CMP_NOTEQUAL (other
faces). sv-tests were not measured by this pass.

## Residues

The 200 cluster rows still NOT_EQUAL, first divergence on the law binary:

1. 60 rows: golden types a constant under an elaborated `operation` (a positional operand typed
   in place by a read this pass abstains on: generate conditions, constant `?:` conditions,
   declared ranges inside generate blocks, function-built configurations r11u109 f1).
2. 46 rows: a member read inside another pattern (`'{a: dflt.a ? ..}`, r11u250 T, r11u109 p07,
   r11u121 s08 `CFG.f[3:0]` of an imported package parameter) — the read's result sits under a
   `tagged_pattern`.
3. 33 rows: a constant under a `sys_func_call` (`$bits`/casts over a member read, r11u109 f1 b01).
4. 24 + 5 + 4 + 4 + 3 + 1 rows: fold values (constant vs constant, the pass 431-433 and 294
   families) — not typespecs.
5. 10 rows: a cont_assign constant still bare (r11u139 c06, r11u157 c02, r11u183 s02: a read our
   emission folds through another object).
6. 6 rows: a range bound (r11u168 R).
7. 1 row: a struct member default (r11u177 M m08).

The struct-member-default face (pass 497 Residue 4) and the `ref_typespec` under a
`logic_typespec` face (Residue 3) are a different rule: function-built struct values and element
typespec references, not hierarchicalSelector's member stamp.
