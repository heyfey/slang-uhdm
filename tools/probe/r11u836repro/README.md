# Pass 836 (implementer): the nested tests of uhdm2rtlil, instances, ports and what is listed

Base: b1e402a076 (every pass up to 828, the nested corpora in the gate).
Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

## Step 0: the rows on the base (written before any source edit)

Every row was run with the base binary (the build of b1e402a076) on the
`slang:` line of its `cmds.txt` from the test's directory, in both modes
(default; testflags = `--nobuiltin`), against the cached golden of the
nested sweep; chain: uhdm-cmp, then the strict comparator. Object keys:
`idlist23` (kind, name, parent kind, parent name; place dropped), counted
as a multiset difference.

Every run: exit status 0, uhdm-cmp NOT equal (so the strict comparator's
verdict is its stage 1), the same in both modes. The key distance is the
same in both modes for every row.

| row | head | golden-only keys | ours-only keys | first difference (reduced) |
|---|---|---|---|---|
| sv_elab_issues/issue_296 (v1) | 3 | 3 | 0 | `(* src *) input clk; wire clk;` port attribute (A) |
| yosys_issues/issue_4413 | 3 | 9 | 0 | port attributes (A); then an int_typespec / logic_typespec of a parameter (not this pass) |
| yosys_issues/issue_4442 | 3 | 2 | 0 | port attributes (A) |
| yosys_issues/issue_5099 | 3 | 2 | 0 | port attributes (A) |
| yosys_issues/issue_5115 | 3 | 2 | 0 | port attributes (A) |
| yosys_issues/issue_5957 | 3 | 3 | 0 | port attributes (A) |
| yosys_issues/issue_5979 | 3 | 4 | 0 | port attributes (A) |
| yosys_issues/issue_5996 | 3 | 2 | 0 | port attributes (A) |
| yosys_issues/issue_6041 | 3 | 3 | 0 | port attributes (A) |
| yosys_issues/issue_6089 | 3 | 2 | 0 | port attributes (A) |
| slang_issues/issue_1475 (v2) | 5 | 5 | 1 | an instance written by a macro: no HighConn (B); then typespec order of the child |
| sv_tests/22.5.1--define_expansion_4, _5, _9, _11, _13 | 5 | 3 | 0 | an instance written by a macro: no HighConn (B) |
| slang_issues/issue_451_s1, _s2, issue_455 | 8 | 12 | 10 | `mod \inst_``NAME (...)` in a macro (C) |
| slang_issues/issue_2017 | 14 | 3 | 3 | `input enum {A} p3`: golden an enum_var, ours a logic_net (D) |
| yosys_issues/issue_3960 | 14 | 4 | 0 | `$info` in a generate region (E) |
| sv_elab_issues/issue_67 | 33 | 36 | 0 | explicit ANSI port `output .p1(r[3:0])` (F) |
| slang_issues/issue_1121 | 32 | 5 | 7 | `struct {...} k [1:0];` golden array_net of struct_net, ours array_var (G) |
| sv_elab_issues/issue_240 (h0) | 21 | 1 | 0 | `(* ram_block *) logic [7:0] mem[..]` in a generate-for: the elaborated attribute (I); then hier_path spans (pass 830's ground) |
| slang_issues/issue_1152 | 20 | 15 | 11 | an interface-array port `bus iface [3:2]` (H) |
| sv_elab_issues/issue_191 (r35), issue_289 | 24/26 | 8 | 7 | a class with a type parameter without default, called `Cls#(bit)::func(0)`: not listed (J) |
| yosys_issues/issue_2212 | 25 | 41 | 0 | a module that instantiates itself (K) |
| yosys_issues/issue_3618 | 38 | 1 | 8 | a constant function call folded (not this pass: constants) |
| yosys_issues/issue_6365 | 39 | 13 | 10 | a ref_typespec under an io_decl, typespec copies (not this pass: types) |

The rows are new to the gate (gate coverage, b1e402a076), not moved by a
pin: none of them was measured before.

### The regrouping by mechanism

Minimal sources: `tools/probe/r11u836repro/cases/<letter>/`.

| mechanism | rows | nearest row | after it in those rows |
|---|---|---|---|
| A. attributes of a NON-ANSI port declaration: Surelog's `compileAttributes` (CompileHelper.cpp:5396) called from the Port_declaration arm (CompileHelper.cpp:2020-2040) stamps the attribute vector on the port Signal, written by `writePorts` (UhdmWriter.cpp:657-663). slang drops the declaration's attributes when the name is declared again as a net or variable (PortSymbols.cpp: `setInternalSymbol` sets them only on an implicit internal symbol), so the exporter's def-view port (emitPorts, `portDeclAttr`) never sees them. Minimal: P/p01_sep_wire. | 296, 4413, 4442, 5099, 5115, 5957, 5979, 5996, 6041, 6089 (10 tests) | 4442 (2 keys) | 296: spans of an attributed always / instance (A3, a04, a05); 4413: a parameter's typespec |
| A1. the value of a MODULE's attribute: the same `compileAttributes` writes `VpiValue` for every site; the exporter's module site (emitModuleDef) writes none. Invisible to both comparators (a01, a02 read STRICT_EQUAL on the base), present in all ten rows above. | (content only) | - | - |
| B. an instance written by a macro: the exporter's in-range test for a default-value connection (emitInstance, § macroConnInRange166) expands the connection's location to its expansion point but compares it with the instance's syntax range in the macro buffer: every connection reads as a default value, no HighConn. Not a Surelog rule: an exporter bug. Minimal: B/b01_macro_inst against B/b02_plain_inst. | 1475, define_expansion_4, _5, _9, _11, _13 (6 tests) | define_expansion_4 (3 keys) | 1475: typespec order |
| C. Surelog does not substitute a macro formal after `` inside an escaped identifier (`\inst_``NAME` gives `inst_NAME` for both expansions: two instances of one name in one scope). Minimal: C/c01_escaped_paste. Not a target (below). | 451_s1, 451_s2, 455 | - | - |
| D. an ANSI input port of an anonymous enum type is an enum_var in golden's elaborated view. Minimal: D/d01_enum_input. Types ground. | 2017 | - | - |
| E. an elaboration system task in a generate region: golden lists a gen_region with an empty begin (definition) and a sys_task_call under the module (elaboration). Minimal: E/e01_gen_info. | 3960 | - | - |
| F. an explicit ANSI port `.p1(r[3:0])`: golden lists a port and a net named p1. Minimal: F/f01_explicit_ansi. | 67 | - | - |
| G. an unpacked array of an anonymous unpacked struct at module scope: golden an array_net of struct_net. Minimal: G/g01_struct_array. | 1121 | - | - |
| H. an interface-array port. Minimal: H/h01_iface_array_port. | 1152 | - | - |
| I. an attribute on an unpacked array variable in a generate-for: golden's elaborated attribute, parented by an assignment. Minimal: I/i01_gen_array_attr. | 240 | - | hier_path spans |
| J. a class whose type parameter has no default, used only through `Cls#(bit)::func()`: golden lists the class, ours does not. Minimal: J/j02_virtual_nodefault. | 191 r35, 289 | - | - |
| K. a module that instantiates itself. | 2212 | - | - |

Order by rows they would convert: A (up to 9: 4413 keeps a typespec
difference, 296 its spans), B (up to 5: 1475 keeps its typespec order),
then the one-row mechanisms.

## The laws

Switch of the whole pass: `R11U836_OFF` (measured: on all 68 cells of this
pass and two neighbour cells, both views, 136 databases byte-identical to
the base's). Clauses and cases: `CLAUSES`.

- **§ portDeclAttrsOnPort836** (`R11U836_PORTDECLATTR_OFF`; emitPorts,
  fillNetAttrs in src/ModuleEmit.cpp). A non-ANSI port declaration's
  attribute instances are read from the declaration's syntax
  (`AttributeSymbol::fromSyntax` on the body's PortDeclaration member that
  declares the name) when slang gave the port none, and stamped on the
  module_inst's port, as Surelog's Port_declaration arm stamps them on the
  port Signal. Every attribute group of the declaration (a net declaration
  and an ANSI port keep the last group: the existing rule of fillNetAttrs,
  which now takes every group only when the groups' parent is a
  PortDeclaration). One object per attribute across the declaration's
  names (sharedAttrObjs): an attribute a net of the same name already
  holds stays with the net; otherwise the last port is its parent.
  Abstains on an interface definition (residues P/p13, P/p25: golden's
  interface port attributes take another path, not measured further).
- **§ modAttrValue836** (`R11U836_MODATTRVAL_OFF`; emitModuleDef). A
  module attribute's value is written by the one rule every attribute
  site uses (the value code of fillNetAttrs, moved unchanged into
  `UhdmExporter::writeAttrValue`): Surelog's compileAttributes writes
  `VpiValue` at every site. Invisible to both comparators (the values are
  not compared); the dumps read golden's value after the law (a01, a02,
  a06 and the neighbour cells below: gn=0).
- **§ macroInstConnInRange836** (`R11U836_MACROINST_OFF`; emitInstance, the
  in-range test of § macroConnInRange166). When the instance's syntax
  starts in a macro expansion, both ends of its range are expanded with
  getFullyExpandedLoc before the test that compares them with the
  connection's expanded location. Before, the macro-buffer range never
  held the connection, every connection read as a default value and the
  HighConn was dropped. An exporter bug, not a Surelog rule; the pair is
  B/b01 (macro) against B/b02 (the same instance written out).
- **§ memberSpanSkipsAttrs836** (`R11U836_MEMBERATTRSPAN_OFF`;
  `memberRangeAfterAttrs836` in src/EmitHelpers.h, used by emitProcess in
  src/StmtEmit.cpp, the child module instance and the interface instance
  in src/ModuleEmit.cpp). A module item that carries attribute instances
  starts at its first token after the LAST attribute instance (golden's
  always, initial, module and interface instance start at the keyword or
  type name). Continuous assignments and gates already did (a10, a11:
  equal on the base and unchanged). The bind instance's site is left as
  it was: Surelog rejects an attribute on a bind instance (a cell made for
  it read SURELOG_FAIL and was removed).

## The grid (cells, both views; P = base, N = this pass)

All cells: our binary exit 0 in both views. Equal cases are under
`tests/probe/r11u836repro/cases/`, residues under
`tools/probe/r11u836repro/cases/`.

| cells | base | pass | |
|---|---|---|---|
| P/p01, p05, p06, p07, p09, p10, p11, p12, p14, p15, p16, p17, p19, p20, p21, p22, p23 | CMP_FAIL | STRICT_EQUAL | converted |
| P/p02, p03, p04, p08, p18, p24, p26 | STRICT_EQUAL | STRICT_EQUAL, bytes unchanged | boundary |
| A/a04, a05, a08, a09, a12, a13, a17, a18, a19, a20 | STRICT_NOTEQUAL line | STRICT_EQUAL | converted |
| A/a01, a02, a06 | STRICT_EQUAL | STRICT_EQUAL, value as golden | content moved to golden |
| A/a07, a10, a11, a14, a15 | STRICT_EQUAL | bytes unchanged | boundary |
| B/b01, b03, b04, b05, b06, b10, b11, b12 | CMP_FAIL | STRICT_EQUAL | converted |
| B/b02, b08 | STRICT_EQUAL | bytes unchanged | boundary |
| residues: A/a03, B/b07, B/b09, C/c01 | CMP_FAIL | CMP_FAIL, nearer | below |
| D, E, F, G, H, I, J, P/p13, P/p25 | not equal | bytes unchanged | other mechanisms |

No cell the base has equal is unequal after the pass (both views).

Objects neither golden nor the base has, counted by place (`idlist23`:
kind, name, place, parent kind and name; per cell, the count of a key in
ours above both golden's and the base's): 0 in every cell but C/c01, where
`ref_obj s1 5:24 ^port sig` and `ref_obj s2 6:24` count 2 against golden
0 and base 1. c01 is Surelog's bug C: golden's two instances share one
name and their actuals sit at 5:28 and 6:28; ours are at 5:24 and 6:24.
The base already wrote one such ref_obj per instance-key; the pass adds
the HighConn of the second macro instance that the base dropped (law B),
at the place the base's first one has. Not an object golden lacks: golden
has the same refs one column apart (its column inside the pasted name).

Rows (both modes, the cached goldens of the nested sweep): 15 tests read
STRICT_EQUAL in both modes: sv_elab_issues/issue_296 (v1),
yosys_issues/issue_4442, 5099, 5115, 5957, 5979, 5996, 6041, 6089,
slang_issues/issue_1475 (v2), sv_tests/22.5.1--define_expansion_4, _5, _9,
_11, _13. Not converted: 4413 (4 golden-only keys, a parameter's
typespec), and every row of C to K, 3618 and 6365, unchanged in their key
distances except 451/455 (12/10 to 10/10).

Neighbour probe cases (every gate case with an attribute instance or a
macro definition, 1648 cases, both views, base against the pass, bytes):
5 cases differ, all STRICT_EQUAL on both sides with the module
attribute's value now golden's (gn=0): r11u402repro TA/ta02_attr_val,
v11u402repro VA/va01_two_attrs, v11u640repro AT/x01_two_names_group,
AT/x11_str_val, landing/a01_two_modules_two_attrs.

## Residues

- A/a03_mod_str_noports: a module with an attribute and no port: golden
  stamps the module's attribute on the first net too (the leak of
  § ansiPortAttrLeak640 without a port). Another mechanism; gn 15 to 14.
- B/b07_generate: an instance written by a macro inside a generate block:
  the HighConn now appears (72 to 6); the rest is a ref named after the
  macro's formal instead of the actual, a naming mechanism.
- B/b09_default_port: a port with a default value: the connection appears
  (19 to 11); the rest is the port default's net.
- C/c01_escaped_paste: Surelog's bug C (below); 108 to 96.
- D to K: the one-row mechanisms of step 0, untouched.

## Surelog bug C

`` `define M(NAME) sub \inst_``NAME (.sig(NAME)); `` expanded as `M(s1)`
and `M(s2)`: Surelog writes two module instances both named `inst_NAME`.
IEEE 1800-2017 22.5.1: `` `` `` delimits lexical tokens without white
space so that a formal argument can be pasted into an identifier; an
escaped identifier is a token, and the formal is substituted in the
macro text before tokenisation (slang writes `\inst_s1 ` and `\inst_s2 `).
Rows 451_s1, 451_s2 and 455 cannot be equal while golden names both
instances alike. Record only, not filed.

## The gate's movers, predicted before the gate

- uhdm2rtlil stage: CONVERSION of the 15 tests above in both modes (30
  rows); regressions=0. Content moved in open rows: 4413, 451_s1,
  451_s2, 455, and any open row with a module attribute value, an
  attributed process or instance, or a macro-written instance.
- surelog stage: regressions=0; possible conversions among rows with a
  macro-written instance or non-ANSI port attributes; content moves in
  rows with module attributes (values only, invisible to the verdict).
- svtests stage: regressions=0; possible conversions of the sv-tests
  22.5.1 define_expansion rows that have the same macro instance.
- probe stage: the new cases pass; regressions=0.
