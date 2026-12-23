# Pass 693 (r11u693repro): the next rows by distance, 230 to 600 keys

Implementer pass. One law, `§ castEnumCaCopy693` (switch
`R11U693_CASTENUMCOPY_OFF`, whole pass `R11U693_OFF`). No independent
verifier has run yet (the campaign's verifier follows).

## Table by cause (default mode; testflags reads the same unless noted)

Distance = object keys golden and ours do not share (idlist, `go` golden
only + `oo` ours only), measured on each row's own command line.

| row | base go/oo (sum) | causes read (what, where) | taken |
|---|---|---|---|
| enum_array_unpacked_elem_write (u) | 256/0 (256) | ONE cause: each of the 16 elaborated `assign we[s][i] = q_e'(..)` binds a per-cast deep copy of the module's enum `q_e` in golden (copy + base reference + base logic + range + `W-1` operation + `W` reference named `<scope>.q_e.W` + constants + 2 enum constants); ours bound the instance's listing enum. The strict comparator reads the copy's `W` full name. Remainder: 16 x 6 objects of golden's unreached clone of each assignment (cont_assign, operation, its ref_typespec, var_select `we`, refs `s`, `i`) kept by a parent pointer | yes: § castEnumCaCopy693; 256 -> 96, STRICT_EQUAL both modes |
| stamped_gen_param (u) | 219/11 (230) | (1) reference to package `typedef ut_e [0:2] row_t` is a packed_array_typespec in golden (pass 687's ground: packed arrays of named types); (2) shape of the package-qualified `q2::IMPL.UnitTypes[grp]` hier_path (spans, bit_select named `UnitTypes`); (3) gen-for instance port actual `a_i[grp*3+:3]`: golden leaves the width constant unparented in the definition listing (also genloop); (4) elaborated row_t copies named `row_t` without location; rest unreached | no (needs 687 first; three more causes) |
| genloop_inst_no_override_pkg_param_child (u) | 223/36 (259) | (a) as stamped (3), one object; (b) the instance's param_assign of the imported `PKG_DEFAULT` pattern: golden stamps the `accum_cnt: '0` positional constant with the member's typespec, per instance (x4) — Surelog v1.96 `ExprEval::hierarchicalSelector` (UHDM templates/ExprEval.cpp, positional-constant arm, "Attach the member's TRUE typespec") run when the assignment `{PKG_DEFAULT.esc_state[1:0], PKG_DEFAULT.accum_cnt[0][1:0]} ^ 8'h5A` is reduced; (c) the range constants of the `[1:0]` part-selects in that hier_path lack their parent in ours; rest unreached | no: (b)'s trigger not decoded (pair tools/probe/r11u693repro/cases/PP pp4_a `{..} ^ i` no stamp, pp4_b `{..}` stamp, pp4_c `D.accum_cnt[0][7:0]` stamp; pp3_a the target reduced) |
| pkg_param_cast_width (u) | 186/88 (274) | package param pattern operations (`AppCfgLcCtrl`): golden reads a reference to the package parameter where ours re-emits the pattern; nested operation parents; a package listed twice | no (not decoded) |
| OverriddenTableSelect (s) | 275/89 (364), testflags 275/111 | an overridden table parameter: golden keeps the select as an operation tree with a bit_typespec where ours folds a constant 139503 (evaluator fold) | no (evaluator, no rule on pairs) |
| default_pattern_enum_elem_rows (u) | 337/32 (369) | packed array of an enum typedef in a struct member, `'{default: PARALLEL}` rows folded to constants in golden; packed_array_typespec kind (pass 687's ground) | no (687) |
| ff_nested_cfg_guard (u) | 360/16 (376) | module parameter defaulted to a package localparam built by a function call (`buildCfg(UserCfg)`): golden folds a 130-bit BIN constant with the struct typespec in the instance param_assign (child at its own default's span, dut at the package initializer's span) and a BIN value on the parameter; ours keeps the func_call | no (evaluator value, location rule not proven) |
| valueless_param_ref_not_a_signal (u) | 469/11 (480), testflags 464/6 | the top module has a parameter without a default (`parameter els_4k_p`): slang elaborates no top instance (our design `unnamed`, no topModules); golden elaborates it | no (slang does not elaborate the top) |
| LocalParamShadowsImport (s), local_param_shadows_import (u) | 473/57 (530), s testflags 494/61 | one source in two suites; a module's own parameters (a type parameter `copro_t`, an unpacked struct array parameter) shadow the wildcard-imported package names; the parameter's elaborated typespec chain and the pattern under it (type-parameter relay: pass 692's ground) | no (692) |
| genscope_func_typedef_multirange (u) | 437/135 (572) | a typedef and a function declared in a generate block: golden lists the generate scope's typedef (with `<scope>.matrix_col_t.NumSboxes` references) and its function's objects; ours lacks the scope's typedef list | no (larger structural feature) |
| genscope_func_stream_slice_param (u) | 461/137 (598) | the same generate-scope typedef/function feature as multirange | no |

Shared causes: stamped (3) = genloop (a) (an unparented width constant in a
gen-for instance's port actual, one or two objects a row, no verdict).

## § castEnumCaCopy693

Site: src/ExprEmit.cpp, the cast branch of emitExpr, after
§ castSiteCopyKeepsRef685v (copy at castEnumCaCopy693()); the end fix-up at
design-final in src/UhdmExporter.cpp (after typedefParentModel134); state
`castEnumCopy693()` in src/law/LawState.h.

Golden's rule (Surelog's UhdmWriter::writeCont_assign re-clones the
assignment and compiles the cast's type in the instance): a cast to a
MODULE's enum typedef in an ELABORATED continuous assignment that writer
re-clones binds a per-cast copy of the enum, parented at the cast's
ref_typespec: listing's name, span and vpiInstance; enum constants copied
under it; base reference copied and named `<cast scope>.<enum>`
(`work@dut.q_e`, `work@dut.g[0].q_e`); an anonymous logic/bit base copied
with its ranges, a reference in a bound named `<base reference>.<name>`
(`work@dut.q_e.W`); a named base stays shared under the copied reference.
The copy reads the listing's FINAL span: an unpacked variable of the type
moves its end (defNetTypedefEndWrite134), a subroutine formal of the type
moves the whole span (tfArgTypedefLastWriter146; golden r11u299repro ME
e03, e06), so the span and file are copied at design-final, after the
drains of modEnumTfArgCloneFollows299 / pkgEnumTfArgParamCloneFollows574
(the first gate, with the end alone copied right after
typedefParentModel134, read e03 and e06 EQUAL -> STRICT_NOTEQUAL line: the
copy kept the declaration span; fixed before the final gate). Where § castSiteCopyKeepsRef685v made its shallow copy (a
second instance), this copy replaces it (that law's VC ca_port_enum_2/3
read the same verdict and lose 17 / 25 golden-only keys).

The cast's type must be a typedef declaration: slang gives a header type
parameter an alias in the instance body, and a cast to `T` whose value is
a `$unit` enum (tests/probe/v11u535repro/cases/tpc/b03_enum_default) keeps
the listing enum in golden. The content scan of the gated binary found this
leak (b03 STRICT_EQUAL in both, but 8 objects neither golden nor the base
has); the final binary abstains there and writes the base's bytes. Whether a
type parameter whose value is a MODULE enum copies is not measured (a body
`localparam type T = q_e;` does not reach the cast site at all).

Clauses and pairs: tools/probe/r11u693repro/CLAUSES.

## Grid (tools/probe/r11u693repro/cases, tests/probe/r11u693repro/cases)

EC: 35 cells (two package-enum cells, ec08 / ec09, also hold golden copies the law leaves), both modes, pristine against the law (prun.sh, lcobjects.sh).
Axes: top / two / three instances / instance in a generate-for of three;
generate-for of two and three, generate-if; a cast in always_comb, a
function, a net declaration initializer; right side = the cast, a cast in an
operation, in a concatenation, parenthesized; whole-name and select
targets; module / package (qualified, imported) / generate-block typedef;
enum base `logic [W-1:0]`, `[W:1]`, unsized `[W-'d1:0]`, `bit`, a named
typedef, none (int), `$clog2(W)`; a parameter-dependent range over two
instances; vector and struct typedef controls.

| | default | elab |
|---|---|---|
| cells where golden writes a per-cast copy of a module enum the base lacks | 24 | 24 |
| of these the law reproduces (the copy's objects all present; 21 STRICT_EQUAL, ec19 CMP_FAIL at other objects) | 22 | 22 |
| cells with an object neither golden nor the base has (idnew) | 0 | 0 |
| cells with more ours-only or more golden-only keys than the base | 0 | 0 |
| cells whose parent-differing records rise (strictcmp --parent 3) | 0 | - |

Not reproduced: ec30 (module-level select target, right side the cast),
ec37 (`$clog2` bound: abstains). Unchanged residues at other objects: ec16,
ec17, ec19 (ec19 nearer: go 62 -> 22 default, 134 -> 22 elab).
Older probe cases: r11u260 / v11u260 / r11u685 / v11u685, 197 cells: three
move (r11u260 E e10_enum, v11u685 VC ca_port_enum_2 / _3), all STRICT_EQUAL
before and after, golden-only keys 9/17/25 -> 0, idnew 0. r11u299 / v11u299
(144 cells, casts beside a subroutine formal of the enum): e03, e06 stay
STRICT_EQUAL, ve07 stays STRICT_NOTEQUAL line (1 object, the base's), no
cell flagged by lcobjects.sh except v11u299 VE ve02 (`idnew=2`: the keys
`enum_typespec b_e 3:3 / 9:3 ^module_inst` are each module's instance
listing enum, which the base parented at the cast's ref_typespec and which
now sits at the module_inst as in golden (golden's own key reads the moved
span 5:36 / 11:36, which neither binary writes for two same-named
typedefs); total objects 246 -> 244 = golden's, ours-only 8 -> 6,
golden-only 6 -> 6).

## Targets before and after (go/oo sum, each row's own command line)

| row | default | testflags |
|---|---|---|
| enum_array_unpacked_elem_write | 256 -> 96, STRICT_NOTEQUAL -> STRICT_EQUAL | 256 -> 96, STRICT_NOTEQUAL -> STRICT_EQUAL |
| every other target | unchanged | unchanged |

## Predicted movers (written before the gate)

- uhdm2rtlil: enum_array_unpacked_elem_write default and testflags,
  STRICT_NOTEQUAL -> STRICT_EQUAL (CONVERSION).
- probe: the new r11u693repro cases (NEW); no older case changes verdict
  (r11u260 E e10_enum, v11u685 VC ca_port_enum_2 / _3, r11u299 ME change
  bytes only). The first gate (a binary without the span fix) also showed
  r11u184repro T t06_header_param_width STRICT_NOTEQUAL fullname -> EQUAL
  (`assign x = e_t'(a);`, a module enum with `[W-1:0]`: this law's shape),
  now predicted for the final gate.
- surelog: no verdict mover; open rows holding a cast to a module enum in a
  re-cloned continuous assignment change content (content scan).
- svtests (not run by the implementer): no verdict mover predicted; rows
  with such casts may change content.

## Residues

- enum_array_unpacked_elem_write: 96 golden-only keys, all unreached (golden's
  clone of each assignment, kept by a parent pointer; our save collects).
- EC ec30, ec37 (above); ec08 / ec09 package enum copies (law abstains).
- genloop (b), the hierarchicalSelector typespec stamp: pair PP pp4_a / pp4_b.

## Gate (tests/sweep.sh --corpus "probe surelog uhdm2rtlil")

First gate (binary without the span fix): exit 1, probe regressions=2
(r11u299 ME e03, e06 EQUAL -> STRICT_NOTEQUAL line), fixed as above.
Second gate (the binary before the type-parameter clause): exit 0.

    probe       regressions=0 conversions=1 changes=0 only-fresh=30 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

Conversions: r11u184repro/cases/T/t06_header_param_width STRICT_NOTEQUAL
fullname -> EQUAL; enum_array_unpacked_elem_write default and testflags
STRICT_NOTEQUAL fullname(16) -> CMP_EQUAL (STRICT_EQUAL). Only-fresh: the 30
r11u693repro cases, all EQUAL. svtests and downstream not run.

The final binary adds only a conjunct to the law's predicate (it fires on a
subset of the gated binary's sites). Against the gated binary: the EC grid
(35 cells, both modes), 417 older probe cells (r11u260/v11u260/r11u685/
v11u685/r11u299/v11u299/r11u535/v11u535 and every probe cell the content
scan lists) and the twelve targets' databases (both modes) are
byte-identical, except b03, which now equals the base's bytes. No third gate
was run.

## Content scan (gated binary against the control sweep of the base)

99 rows moved content. Probe: the 21 older cells listed above, all
STRICT_EQUAL before and after with golden-only keys falling, idnew 0,
except b03 (the leak, fixed). Suite rows: a rerun of the base binary on each
row's own command line reads the gated database STRICT_EQUAL
(`--canon-fullname 2`) on every ibex row and on SimpleUVM, MiniAmiq,
SeqDriver, ApbSlave and Scoreboard (control differs by something other than
this change); Tnoc's bytes equal the base rerun's. Moved by this law:
enum_array_unpacked_elem_write (256 -> 96 keys) and
typaram_enum_port_two_statetypes (uhdm2rtlil, both modes, STRICT_NOTEQUAL
fullname either way, golden-only 69 -> 43, ours-only 27 -> 27, idnew 0;
unchanged by the final clause).

