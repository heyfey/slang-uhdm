# Pass 745 (r11u745repro): generate-block localparams, definition and elaborated views

Implementer pass. Rounds one and two on base f75638c0e; round three on the
head 085f7eaff (passes 743, 740, 744, 746, 747 landed between), branch
`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`, Surelog and
UHDM v1.96. Direction in every diff: LHS, `<`, golden = Surelog; RHS, `>` =
ours. Model opus, effort medium. Round one wrote the three definition-view
laws; round two (the master's send-back) the elaborated half (E4), the
type-parameter case and the literal values; round three (second send-back)
the chain from both rows' fifth divergence to EQUAL. No independent
verifier has run yet; the verifier is a separate pass.

Targets: struct_param_compare_genif (uhdm2rtlil) and StructPatternCompare
(Surelog). With round three both read STRICT_EQUAL in both modes on the
cells (golden from the pinned Surelog; the gate's reading is in its csvs).

## Round three: the chain from divergence 5 to EQUAL

Each step is the comparators' first divergence on the row with every law
before it on; each was removed by a scratch build with the law named.
genif's line numbers; StructPatternCompare's (SPC) package is four lines
lower and its module adds the module-scope cells of cause F.

| # | Divergence (object, field: golden / ours) | Minimal cell | Law | Taken |
|---|---|---|---|---|
| 5 | element 12:5 of `SeedInfoPageSel` (SPC: `PA[1]` 39:30) in the instance's elaborated param_assign: `ref_typespec` to the struct, no full name / none; its member references' full names '' / `work@dut.u0`; parent the gen-if condition's operation / the array pattern | G/g02 (module localparam), g10 (package, import copy), F/f09 | § genCondElemEvaluated745 | yes |
| 6 | the member `sel: SeedInfoSel` of that element: `ref_typespec` (no name) to `bit [1:0]` / none (pass 740's named reference, abstained by § impElabArrNestedGenCond740v) | G/g10 (element 0 named, element 1 empty) | § genCondElemEvaluated745 (c), and the 740v abstention narrowed | yes |
| 7 | `IsolatedPageSel` read whole by the third else-if: its value form's `sel` constant 15:51 `ref_typespec` (no name) to `bit [1:0]` / none | G/g23 | § genCondElemEvaluated745, the whole value form | yes |
| 8 | the folded `addr: {SeedBank, IsolatedInfoPage}` constant 15:70: no typespec / `ref_typespec work@dut.u0` to the member's `logic` (base RULE 3, r9psc) | G/g29 (unread), J/j01, j02, cw/r01 | § patCatMemberTsOnRead745 | yes |
| 9, SPC | uhdm-cmp: `module_inst work@dut` against null (a generate block's struct localparam, x3): golden's member constants of the definition listing's named pattern have no parent; the parameter's own struct copy has `vpiInstance` / none | H/h01, h04 | § genLpTaggedValueUnparented745, § genLpStructTsInstance745 | yes |
| 10, SPC | the element's struct: golden's member range `BankW+PageW-1` reads INT:3 (the package listing's own struct, § pkgElabArrElemOwnTypedef736) / the definition struct's operation | the row (the drain now runs after 736) | § genCondElemEvaluated745 (bound to the value's element struct) | yes |
| 11, N cells | the module's own localparam `C` read whole in a nested condition: the struct copy's member references `p::s_t.f` / `work@dut.u.p::s_t.f` | N/n04 (C), against G/g26 (an import copy keeps `work@dut.u0.IL.`) | § genCondElemEvaluated745 (own parameter only) | yes |

After step 10 both rows read STRICT_EQUAL in both modes.

### The laws of round three (switches; one-property pairs, both modes)

- § genCondElemEvaluated745 (ParamEmit.cpp drainGenCondElem745,
  R11U745_GENCONDELEM_OFF). An if- or case-generate condition nested in a
  generate construct, evaluated by Surelog, reads a struct parameter whole
  or an element of an unpacked array of struct patterns by a constant index:
  in the instance's elaborated param_assign the element gets (a) a
  `ref_typespec` without full name to the value's element struct, (b) empty
  full names on its member references, (c) for a member reading a package
  parameter that parameter's typespec reference (no name), (d) a
  concatenation member folded to its bits, and (e) as parent the
  condition's operation, a parentless object golden writes (one per
  condition, also in a loop: g07-g09 one object). Pairs: g01 (module scope,
  untouched) / g02; g02 (element) / g03 (whole) / g04 (member select:
  residue, golden keeps the names); g05 `!=`, g06 case generate; g07, g08,
  g09 one, two, three iterations; g11 module parameter, g12 overridden,
  g10 package import copy, g02 localparam; g14 (else-if after a true branch
  not evaluated) / g15 (after a false one, both conditions); g16 element 0.
  Pass 740's § impElabArrNestedGenCond740v abstention is narrowed to
  "this law off" (pair g10: element 0, not evaluated, keeps 740's named
  reference; element 1 empty). Pass 740's verifier grid N converts: n04,
  n10, n11, n12, n13, n15, n16, n20, n22, n23 STRICT_EQUAL in both modes
  (copies under tests/probe/r11u745repro/cases/N); n01, n03, n05, n06, n08,
  n17, n18 stay equal.
- § genLpTaggedValueUnparented745 (ModuleEmit.cpp,
  R11U745_GENLPTAGVAL_OFF). The definition listing's generate-block
  localparam with a named struct pattern: the member value constants have no
  parent, as the positional pattern's already had (§ genSyntaxSimplePattern).
  Pairs: H/h01 unread, h02 a condition, h03 a member select; h05 (no block
  localparam) and h06 (an int localparam) untouched.
- § genLpStructTsInstance745 (ModuleEmit.cpp, R11U745_GENLPTSINST_OFF). The
  elaborated generate-scope struct localparam's own struct copy (round two's
  § genLpStructPatternKept745 branch) names the module instance in
  `vpiInstance`, which uhdm-cmp reads; the pattern's copy names none. H/h04.
- § patCatMemberTsOnRead745 (ParamEmit.cpp, R11U745_CATMEMBERTS_OFF). Base
  RULE 3 (r9psc) wrote the member's typespec on a folded concatenation of
  parameter references; golden writes it only when a parameter of the scope
  reads that member through a select (pass 707's side finding: cw/r03
  `G = F.M` has it, cw/r01 and cw/w07 have none). Pairs: J/j09 (r03) /
  j07 (r01); j01 import copy, j02 module parameters, j03 package parameters
  read by a module localparam, j05 a qualified copy, j06 two instances;
  j04 (a literal in the concatenation) never had it.

### Cells (the pass's scratch grid; equal ones under tests/probe/r11u745repro/cases)

Equal in both modes with every law on: G g01-g03, g05-g12, g14-g16, g19,
g21-g29; N (pass 740's) n01, n03-n06, n08, n10-n13, n15-n18, n20, n22, n23;
F f01-f09, f11; D d03; J j01-j06; cw r01, r03, w07; X x1-x3; both rows.
Not equal (residues, tools/probe/r11u745repro/cases): G/g04 (a member
select `PA[1].addr`: golden names the read `work@dut.g.addr`), G/g13, g17,
g18 (a concatenation of literals in a package array element: golden's
package listing folds it to BIN, ours keeps the concatenation; unread
too, g17: a package-listing cause), G/g20 (a continuous assignment of the
block reading `C == P`: golden folds the elaborated assignment's operand;
elaborated mode reads STRICT_NOTEQUAL file), F/f10, H/h07 (a vector
typedef localparam: full name), and pass 740's n02, n09 (member select),
n07, n14, n19 (qualified), n21 (descending range).

### Switch-off identity and the earlier cases

`R11U745_OFF=1` gives the head's bytes (pristine.bin) on all 236 cells of
the pass and of tests/probe/r11u745repro, both modes (472 of 472). The 62
round-one and round-two cases stay STRICT_EQUAL in both modes. Of the 924
probe cases with a pattern, a generate construct and a parameter, the
binary moves only this pass's own 13 (all equal).

### Parents (`uhdm-strictcmp --parent 3`) on the equal cells

No object a law of this pass writes or moves reads a parent other than
golden's: the elements' parent is the condition operation in both (or none
where golden has none), the unparented constants have none in both. The
parent differences left on the equal cells are all typespec objects that
golden parents at the reference holding them and ours at the declaring
object (`struct_typespec`, `logic_typespec`, `bit_typespec`,
`array_typespec`, `int_typespec`), the parentless `import_typespec`
(ours under the module), and in both rows three package-listing member
constants (`12:13`, `13:13`, `15:51`: golden parent the tagged_pattern,
ours the operation). The same families read on the base where it was
equal (n01, g24, j04, cw/r03: identical counts).

### Tnoc (default mode, golden cached; ours only)

Golden 3728897 keys. Golden keys ours lacks / ours-only keys: head
758139 / 338942, round three 752976 / 337571. uhdm-cmp's first divergence
is unchanged, base and round three alike: `ref_typespec
tnoc_pkg::get_byte_size_width` under the operation 127:25 to 127:73.

### Key distance of the rows (golden keys ours lacks / ours-only)

| Row | mode | round two on the head | round three |
|---|---|---|---|
| struct_param_compare_genif | default | 738 / 27 | 724 / 11 |
| struct_param_compare_genif | `-elabuhdm` | 738 / 23 | 724 / 7 |
| StructPatternCompare | default | 784 / 28 | 756 / 13 |
| StructPatternCompare | `-elabuhdm` | 784 / 24 | 756 / 9 |

The golden-only keys are the parentless param_assign copies of generate
localparams (the "orphan copy") neither comparator reads; it is not
written. Ours-only keys left: the typespec-parent families above (no key
beyond round two's).

### Predicted movers of the gate

struct_param_compare_genif (uhdm2rtlil, both modes) and
StructPatternCompare (Surelog, both modes) to EQUAL. No other row is
predicted to move its verdict; Tnoc's content moves toward golden (stays
not equal).

# Rounds one and two

## Chain of divergences (uhdm-cmp first divergence)

Each divergence is removed by the switch named for it. genif line numbers;
StructPatternCompare's are one line lower.

| # | First divergence | Cause | Removed by |
|---|---|---|---|
| 1 | `ref_obj PageW` 20:23 under the range operation of `logic [PageW-1:0] CurPage` in the definition copy of `cfg`; ours a constant `UINT:3` size 32 | a package parameter named bare in a packed range bound of a generate-block localparam stays unbound in the definition view | § defGenLpBoundRefUnbound745 |
| 2 | `unsupported_typespec page_addr_t` 21:16 (parentless) as the type of `CurAddr`; ours the package's struct_typespec | a generate-block localparam whose type is a typedef named bare is typed by Surelog's catch-all in the definition view | § defGenLpBareTdUnsupported745 |
| 3 | `ref_obj work@cfg.gen_priv.IsolatedPageSel` 26:29 in the gen-if condition; ours a constant `UINT:3` size 6 | a package parameter whose default is an assignment pattern is not substituted in the definition view's generate condition | § genCondPkgPatternParamRef745 |
| 4 (E4) | the elaborated generate-scope localparam `C`/`CurAddr` of a struct type keeps its pattern operation with a per-scope typed struct copy; ours folded it to a constant with a value | the elaborated pattern of a generate-block struct localparam | § genLpStructPatternKept745 |
| 5, genif | `ref_typespec` (no fullname) to `p::page_addr_t` under the pattern operation 12:5, an element of the package parameter `SeedInfoPageSel` | pass 740's shape (package array-parameter elements); not written here | not taken |
| 5, SPC | `ref_typespec` (no fullname) to `pa_t` under the pattern operation 39:30, the element `PA[1]` of the module's own array parameter | cause F below | not taken |

With `R11U745_OFF=1` the first divergence is #1. With only
`R11U745_GENCONDPATREF_OFF=1 R11U745_GENLPTDUNSUP_OFF=1` it is #2. With only
`R11U745_GENCONDPATREF_OFF=1` it is #3. With only
`R11U745_GENLPSTRUCTPAT_OFF=1` the elaborated listing of `C` is the base's
folded constant (#4). With every law on it is #5. In genif, the elaborated
`CurAddr` (`'{.., addr: {Bank, PageW'(CurPage)}}`, `Bank` overridden by the
instance) is now golden's kept concatenation (opType 33, leaves reduced).

### Cause F (the next cause of StructPatternCompare; minimal sources)

A module-scope parameter whose value is a struct pattern (or an element of
a struct array parameter) is read in a generate condition inside a
generate block (`if (C == PA[1])` in `if (1) begin : g`). Golden writes
the elaborated pattern operation of that element with the CONDITION's
operation as parent and a ref_typespec without fullname to the struct. Ours
keeps the parameter's param_assign as parent and writes no ref_typespec.
Minimal: tests/probe/r11u745repro/cases/F/f09_if_arr_lit
(`if (PA[1] == 6'd3)` in a generate block), f05 (against a localparam of
the block), f11 (against a module localparam), and D/d03 (the module's
`P` in a loop). Pairs: f08 (the same condition at module scope) is equal,
and f10 (a continuous assignment's read in the block) gives the reference
the name `work@dut` instead. This is the same family as pass 740's
package-element shape. Taken in round three (§ genCondElemEvaluated745).

## Key distance (idlist195 golden keys ours lacks / ours-only keys)

| Row | mode | base f75638c0e | round one | round two |
|---|---|---|---|---|
| struct_param_compare_genif | default | 1049 / 81 | 1058 / 75 | 738 / 27 |
| struct_param_compare_genif | `-elabuhdm` | 1097 / 77 | 1106 / 71 | 738 / 23 |
| StructPatternCompare | default | 1158 / 97 | 1176 / 88 | 784 / 28 |
| StructPatternCompare | `-elabuhdm` | 1214 / 93 | 1232 / 84 | 784 / 24 |
| Tnoc (gate database, default) | default | 758138 / 338953 | 758141 / 338939 | 752978 / 337585 |

Per cell, the grids and the master's w02, golden's key count, then golden
keys ours lacks on the base, in round one and in round two (`-`: the cell
was not in the round-one run):

| Cell | mode | golden keys | base | round one | round two |
|---|---|---|---|---|---|
| B_b01_if_imp_struct | default | 137 | 11 | 20 | 3 |
| B_b02_if_qual_struct | default | 136 | 10 | 10 | 3 |
| B_b03_mod_imp_struct | default | 131 | 1 | 1 | 1 |
| B_b04_if_imp_vec | default | 102 | 14 | 17 | 16 |
| B_b05_if_explimp_struct | default | 137 | 11 | 20 | 3 |
| B_b06_if_modtd_struct | default | 120 | 10 | 19 | 2 |
| B_b07_for_imp_struct | default | 190 | 30 | 39 | 2 |
| B_b08_if_imp_struct_var | default | 103 | 1 | 1 | 1 |
| B_b09_mod_parpat | default | 233 | 8 | 8 | 8 |
| B_b10_if_parpat | default | 236 | 26 | 34 | 15 |
| B_b11_if_litpat_two | default | 205 | 30 | 39 | 3 |
| B_b12_if_modtd_pat_noread | default | 124 | 10 | 19 | 2 |
| B_b13_if_localtd | default | 132 | 19 | 19 | 2 |
| B_b14_if_imp_enum | default | 102 | 2 | 1 | 1 |
| B_b15_if_imp_zero | default | 114 | 4 | 3 | 3 |
| B_b16_if_modtd_vec | default | 94 | 12 | 15 | 14 |
| B_b17_if_imp_struct_two | default | 205 | 30 | 39 | 3 |
| B_b18_if_imp_struct_noinst | default | 110 | 11 | 20 | 3 |
| B_b19_if_imp_vec_unsized | default | 102 | 14 | 17 | 16 |
| B_b20_if_modtd_int | default | 82 | 12 | 11 | 10 |
| B_b21_if_loctd_int | default | 84 | 15 | 15 | 14 |
| B_b22_if_typeparam | default | 84 | 9 | - | 6 |
| B_b23_for3_imp_struct_three | default | 505 | 163 | - | 3 |
| D_d03_loc_loop | default | 315 | 86 | 95 | 19 |
| W_w02 (master's cell) | default | 1021 | 176 | 207 | 105 |
| B_b01_if_imp_struct | elab | 145 | 15 | 24 | 5 |
| B_b02_if_qual_struct | elab | 144 | 14 | 14 | 5 |
| B_b03_mod_imp_struct | elab | 133 | 3 | 3 | 3 |
| B_b04_if_imp_vec | elab | 108 | 19 | 22 | 18 |
| B_b05_if_explimp_struct | elab | 145 | 15 | 24 | 5 |
| B_b06_if_modtd_struct | elab | 128 | 14 | 23 | 4 |
| B_b07_for_imp_struct | elab | 204 | 36 | 45 | 4 |
| B_b08_if_imp_struct_var | elab | 110 | 3 | 3 | 3 |
| B_b09_mod_parpat | elab | 235 | 8 | 8 | 8 |
| B_b10_if_parpat | elab | 246 | 28 | 36 | 15 |
| B_b11_if_litpat_two | elab | 219 | 36 | 45 | 5 |
| B_b12_if_modtd_pat_noread | elab | 132 | 12 | 21 | 2 |
| B_b13_if_localtd | elab | 140 | 23 | 23 | 4 |
| B_b14_if_imp_enum | elab | 108 | 4 | 3 | 3 |
| B_b15_if_imp_zero | elab | 120 | 6 | 5 | 5 |
| B_b16_if_modtd_vec | elab | 100 | 17 | 20 | 16 |
| B_b17_if_imp_struct_two | elab | 219 | 36 | 45 | 5 |
| B_b18_if_imp_struct_noinst | elab | 118 | 15 | 24 | 5 |
| B_b19_if_imp_vec_unsized | elab | 108 | 19 | 22 | 18 |
| B_b20_if_modtd_int | elab | 88 | 17 | 16 | 12 |
| B_b21_if_loctd_int | elab | 90 | 20 | 20 | 16 |
| B_b22_if_typeparam | elab | 90 | 14 | - | 8 |
| B_b23_for3_imp_struct_three | elab | 561 | 183 | - | 5 |
| D_d03_loc_loop | elab | 359 | 94 | 103 | 19 |
| W_w02 (master's cell) | elab | 1089 | 192 | 223 | 106 |

One residue stands above the base, in the definition listing only:
b04, b16 and b19 (vector typedefs), at 16/14/16 against 14/12/14. In the
elaborated listing they are below the base. Golden leaves, per generate-block
localparam, an unreached copy of Surelog's own: a parentless
`param_assign`, its `parameter C` (no fullname), the constant, and a copy of
the typedef parented at that parameter, with the typedef alias reference
`C.pa_t`, the range and its bounds. Ours writes no unreached objects. On the base,
ours wrote a REACHED copy of the typedef in the definition view where
golden writes the `unsupported_typespec`, and that copy's range, bound
constants and alias reference had the same keys as golden's orphan copy's
children. Round one's § defGenLpBareTdUnsupported745 replaced that copy
with golden's `unsupported_typespec`. The lost matches were
coincidental: no reached object of golden is missing. Writing golden's
orphan would be a law of its own about unreached objects, which neither
comparator reads. It is not taken here.

idnew (lcobjects) is 0 on every cell except the struct-pattern cells (b01:
2, w02: 8 default / 7 elab, e06/e10/e12: 1). Each new key is a
definition-view tagged-pattern member constant: golden leaves it
parentless, and ours parents it at its operation. That is a parent-only
difference, older than this pass, and it now repeats one more time because
the elaborated copy writes the same key.

## Laws

### § defGenLpBoundRefUnbound745 (R11U745_GENLPBOUNDREF_OFF), round one

ModuleEmit.cpp, the definition view of a generate block's localparams, and
TypeEmit.cpp emitSyntaxExpr and crossPkgFoldBoundLeaves9. A package
parameter named bare (wildcard or explicit import) in a packed range bound
of the localparam's vector keyword type is written as an unbound `ref_obj`
with its name only (no fullname, no actual), as golden does. At module
scope the bound is folded (a02). Grid A: 11 of 11 cells convert in both modes.

### § defGenLpBareTdUnsupported745 (R11U745_GENLPTDUNSUP_OFF), round one

ModuleEmit.cpp, same site. In the definition view, a generate-block
localparam is typed by a parentless `unsupported_typespec`, named as written
at the name's span, when its declared type is a NamedType spelled as a bare
identifier that resolves to a type alias (a typedef or a type parameter)
declared outside the block. Surelog compiles the block's declarations
detached from the module, the lookup misses, and CompileType.cpp:1924
writes the catch-all. Pairs: b01/b03 (module scope), b01/b02 (qualified),
b06/b13 (typedef of the block).

### § genCondPkgPatternParamRef745 (R11U745_GENCONDPATREF_OFF), round one

TypeEmit.cpp, the generate-condition arms. A package parameter read bare
in a definition-view generate condition is not substituted when its
initializer is an assignment pattern: it is written as `ref_obj
work@cfg.ISO`. Pairs: c01/c03 (literal default), c07/c04 (concatenation),
c01/c05 (qualified).

### § genLpStructPatternKept745 (R11U745_GENLPSTRUCTPAT_OFF), round two

ModuleEmit.cpp, the elaborated generate-scope parameter loop, and the
pendingGenLpTs drain. In the elaborated listing, a generate-block localparam
of a packed struct type whose initializer is an assignment pattern
(structured, by member names or `default:`, or positional with one element
per member) keeps the pattern. Its param_assign Rhs is an operation (opType
75, the initializer's span), with a ref_typespec named after the generate
scope. That reference points at a per-scope copy of the struct, parented at
the reference. The copy's member references are named
`<scope>.<struct>.<member>`, and each member's own typespec is parented at
its reference. The parameter's own copy is renamed the same way under its
reference (`work@top.u.g.C.p::pa_t.sel`). The parameter carries no value.
A continuous assignment's read keeps `ref_obj C`: the pattern is not
shared as a fold (e09).

The operands, in member order:

- a based literal as written (DEC/HEX/BIN/OCT, size the member's width,
  e07, e10 `default: 1'b1` at 2 and 4);
- a concatenation folded to the member's bits as BIN, with no decompile (e05,
  e13);
- a size cast reduced to UINT at the member's width with no decompile (b07
  `3'(k)`);
- any other value as UINT at the member's width with decompile (a genvar,
  a parameter).

A concatenation that reads a parameter the instance overrides, directly or
through a localparam (e12, e11, genif's `{Bank, PageW'(CurPage)}`), stays a
concatenation (opType 33, size the member's width). In it, a parameter leaf
is UINT size 64 with decompile, a cast leaf is UINT at the cast's width with
no decompile, and a sized decimal literal leaf is kept as written. The same
concatenation without the override folds to BIN (e13).

Abstentions (unmeasured; the base's fold stays): a nested pattern member,
`'0`/`'1` members, a signed or unbased literal member, a member wider than
64 bits, and any other leaf of a kept concatenation.

Grids B and E: b01, b05, b07, b10, b11, b17, b18, b23 and e04-e13 convert in
both modes; module scope b09 is unchanged (equal).

### § genLpTypeParamUnsupported745 (R11U745_GENLPTYPEPARAM_OFF), round two

ModuleEmit.cpp, the pendingGenLpTs drain and the elaborated parameter
loop. This is the master's item 3. In the elaborated listing, a generate-block
localparam whose type is a TYPE PARAMETER of its module, named bare, is
typed by an `unsupported_typespec` named as written at the name's span. It
is parented at the parameter's reference and shared by the value's
reference. The parameter carries no signedness (b30 `type T = int`). The
value is folded without the type: an unsized literal or any expression is 64
bits wide (b22, b27 overridden, b29 `W + 1`, b30), a sized literal keeps its
own width (b28), and `'0` is `'b0` size -1 BIN:0 with the parameter BIN:0
(b24). At module scope, the type parameter resolves (b26). A typedef keeps
its copy (b20). b22, b24, b25, b27-b30 and b32 (a loop) convert in both
modes.

In w02, golden holds three `unsupported_typespec T` 19:16 objects:

- the parentless definition-view one (round one);
- the elaborated one under the parameter's reference (this law);
- one parented at a parameter `Tp`, which is the unreached orphan copy named
  above for b04.

Two are taken; the third is the orphan residue.

### § genLpLiteralValueForm745 (R11U745_GENLPLITVALUE_OFF), round two

ModuleEmit.cpp, the elaborated generate-scope parameter loop. In the
elaborated listing, the literal value of a generate-block localparam has
its param_assign as parent until a read adopts it (b41, b47, b19, b22; b43:
the continuous assignment). A sized DECIMAL literal reads as an INT of its
digits (decompile the digits, constType 7), with the parameter's value DEC.
This holds whatever the declared type: keyword (b38, b39, b42 in a loop,
b43 read), none (b40), a typedef that is bare, qualified or of the block (b04,
b16, b33, b34, b35), or a type parameter (b25). A hex literal keeps its
form (b47, b28).
`'0` of a localparam with a declared type that golden knows reads as the
type's width of binary zeros (`5'b0`, BIN:0, the parameter BIN:0: b44
keyword, b45 qualified, b15 bare typedef). An untyped `'0` (b46, golden
`'b0`) abstains. The module scope keeps the literal (b36). b34, b38, b39,
b42, b43, b44, b45 convert in both modes.

Clauses with pairs and abstentions: `CLAUSES`.

## Residues (not taken)

- Cause F above (the rows' next cause, StructPatternCompare and D/d03).
- genif's 12:5 is pass 740's shape.
- The orphan copies of golden (b04, b16, b19, w02's `Tp`), named above.
- The typedef alias reference of a generate-block localparam's typedef copy
  is named after its holder in golden (`work@top.u.g.C.pa_t`, and `C.pa_t`
  in golden's orphan). Ours writes `pa_t`, so b04, b15, b16, b19, b33 and
  b37 read STRICT_NOTEQUAL fullname only.
- b31 (a type-parameter localparam read by a continuous assignment):
  golden keeps the type's width (5) on the shared constant, and the
  `unsupported_typespec` under the read. Ours keeps the bare clone there.
- b02: golden binds the qualified `p::pa_t` struct in the definition view,
  where ours writes a parentless copy (STRICT_NOTEQUAL fullname; ours-only
  keys 10 to 18). That copy is the base's, and the elaborated copy now
  repeats its keys.
- b13, b35 (a typedef of the block), b40, b46 (untyped): the elaborated
  typespec of the parameter is another cause (b35: golden `logic_typespec
  (v_t)` at the typedef, ours an int_typespec).
- b14 (enum value `B`: golden `INT:1`), b20, b21: the elaborated typedef
  copy (`int_typespec (i_t)` at the typedef).
- The definition copy's tagged-pattern parents are parent-only and not read
  by either comparator.
- a03 and a07 are as in round one.

No Surelog bug found that the LRM decides.

## Measurements

Grids, both modes, PJOBS=2, pristine against patched: B 47, D 5, E 13, F
11, W 3, and the two target rows. Switch identity: `R11U745_OFF=1` gives the
base's bytes on all 218 runs (109 cells × 2 modes). Each round-two switch
alone reverts only its own cells (b25 and b16 for GENLPTYPEPARAM and
GENLPLITVALUE, e05 for GENLPSTRUCTPAT).

The 1247 probe cases of other passes with a sized decimal or `'0`
localparam were checked by bytes against the base. Three change:
r10vearl95repro/v95a_ctx, r11u116repro/grid/f1/ml_d_ig and
r11u274repro/cases/MR/mr05. None changes verdict, and all three move
toward golden by keys (v95a_ctx 101/80 to 92/71, mr05 elab 40/4 to 29/3,
ml_d_ig 16/2 to 15/1).

The 62 cases under tests/probe/r11u745repro (24 from round one, 38 from
round two) read STRICT_EQUAL in both modes.


## Prediction (written before the gate)

probe: the 62 cases of tests/probe/r11u745repro read EQUAL (only-fresh 62),
regressions 0. The three neighbour cases above move in content only.

surelog: StructPatternCompare and Tnoc move toward golden in both modes,
both still CMP_NOTEQUAL. Other open rows with generate-block localparams
(struct patterns, sized decimal literals, `'0`, type parameters) may move
in content and may convert (the value law is general). Regressions 0.

uhdm2rtlil: struct_param_compare_genif moves toward golden and stays
CMP_NOTEQUAL. Other rows with generate-block localparams may move or
convert. Regressions 0.

## Gate (round-two binary, stages probe surelog uhdm2rtlil): exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=62
- surelog: regressions=0 conversions=0 changes=0 (the one TIMEOUT is
  Google testflags, which the baseline also records)
- uhdm2rtlil: regressions=0 conversions=0 changes=0

As predicted, no verdict moves, and no further row converts. Content scan
against the control sweep of f75638c0e: 62 ONLY_SWEEP (the new probe
cases); 6 NOT_EQUAL pairs, StructPatternCompare, struct_param_compare_genif
and Tnoc in both modes, each toward golden by the numbers above; and the
RAW_STRICT_EQUAL row r11u123canon t07_nested_struct_dag16, which round one's
scan also shows. Nothing else moved. That includes the three neighbour
probe cases, whose byte changes are parents only.

## Cases

Equal cases with LAW files: tests/probe/r11u745repro/cases/{A,B,C,D,E}.
Residues: tools/probe/r11u745repro/cases/{A,B,C,D,F}.
