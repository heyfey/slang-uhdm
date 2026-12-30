# Pass 858 (implementer): an instance of a module that no file defines

Base: 40f5ce0280 (the gate with the accept options, `SLANG_ACCEPT` of
scripts/verify_golden.py). Pins slang v12.3, Surelog/UHDM v2.3. Direction in
every diff: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

## Step 0 (measured on the base binary, before any edit)

### 0.1 The grid of the four mechanisms (cases/U, both views)

Every cell is `module top(input logic a, input logic c, input logic [3:0] v,
output logic b);` with one instantiation of a module `foo` that no file
defines (one header everywhere, so a pair differs in the named property
alone). Ours runs with the accept options; Surelog with `-parse` (and
`-elabuhdm` for the second view), no `ERR:`/`SNT:` in any cell but m4 (below).
Distance = object keys (idlist23: kind, name, parent kind and name) golden
has and the base lacks (G-) / the base has and golden lacks (O+).

| cell | what varies | def view | elab view |
|---|---|---|---|
| c01_noconn | `foo u1();` | G-1 O+0 | G-1 O+0 |
| c02_named | `.x(a), .y(b)` | G-5 | G-5 |
| c03_one_positional | `(a)` | G-3 | G-3 |
| c04_positional_list | `(b, a)`: udp in the def view | G-8 O+3 | G-8 O+3 |
| c05_wildcard | `.*` | G-1 | G-1 |
| c06_positional_empty_slot | `(b, , a)` | G-5 | G-5 |
| c07_named_undeclared | `.y(n1)`, n1 undeclared | G-6 | G-6 |
| c08_named_expr | `.x(a & c)` | G-7 | G-7 |
| c09_named_concat | `.x({c, a})` | G-7 | G-7 |
| c10_named_empty | `.z()` | G-5 | G-5 |
| c11_dotname | `.a, .b` | G-5 | G-5 |
| c12_named_selects | `.x(v[1]), .y(v[2:1])` | G-8 | G-8 |
| c13_positional_expr_first | `(a & c, b)` | G-7 | G-7 |
| c14_named_literal | `.x(1'b0)` | G-5 | G-5 |
| p01_named_param | `#(.W(4))` | G-8 | G-8 |
| p02_positional_param | `#(4)`, named ports | G-5 | G-5 |
| p03_param_expr | `#(.W(P + 1))` | G-8 | G-8 |
| p04_two_named_params | `#(.W(4), .D(2))` | G-11 | G-11 |
| p05_string_param | `#(.S("ab"))` | G-8 | G-8 |
| p06_type_param | `#(.T(logic [3:0]))` | G-11 | G-11 |
| p07_three_positional_params | `#(1, 2, 3)` | G-5 | G-5 |
| p08_sized_param | `#(.W(4'hA))` | G-8 | G-8 |
| l01_genif | in `if (P == 1) begin : g` | G-5 | G-5 |
| l02_genfor | in a 3-iteration for | G-18 | G-39 |
| l03_nested_gen | for inside if | G-12 | G-28 |
| l04_sub_twice | in `sub`, instantiated twice | G-10 | G-10 |
| l05_interface | in an interface body | EQUAL | EQUAL |
| l06_program | in a program body | EQUAL | EQUAL |
| l07_sub_once | in `sub`, once | G-5 | G-5 |
| l08_genfor_param | for + `#(.W(i))` | G-27 | G-51 |
| l09_genif_positional | generate if + `(b, a)` | G-5 | G-5 |
| i01_array_desc | `u1[3:0]` named | G-18 O+3 | G-18 O+3 |
| i02_array_asc | `u1[0:3]` | G-18 O+3 | G-18 O+3 |
| i03_array_size | `u1[2]` | G-20 O+3 | G-20 O+3 |
| i04_two_stmts | two statements | G-10 | G-10 |
| i05_two_in_one_stmt | `foo u1(...), u2(...);` | G-10 | G-10 |
| i06_known_then_unknown | `bar k1` then `foo u1` | G-5 | G-5 |
| i07_unknown_then_known | `foo u1` then `bar k1` | G-5 | G-5 |
| i08_two_unknown_defs | `zed u2` then `foo u1` | G-10 | G-10 |
| i09_array_positional | `u1[3:0](v, a)`: udp_array | G-13 O+5 | G-13 O+5 |
| i10_genfor_unknown_beside_known | for: `foo u1` and `bar k1` | G-12 | G-22 |
| m3_positional_undeclared | `(n1, a)` | G-10 O+3 | G-10 O+3 |
| m4_hier_ref | `assign b = u1.y;` | G-6 | G-9 |

(m4: Surelog's log holds `[ERR:UH0725] Unresolved hierarchical reference
"u1.y"` in the -elabuhdm view only; that view of m4 is no evidence.)
The study's grid (len/grid, u01..u30) reads the same on this base; u11..u15
(an unknown interface port, package, class, function, task) are rejected by
slang with the options too and are not cells.

What golden writes (read from the dumps, both views alike unless named):

- M1, under uhdmtopModules: one `module_inst` per instance; vpiName the
  instance name, full name `<parent>.<name>`; vpiDefName
  `work@<instantiating definition>::foo` in a module body (`work@top::foo`,
  `work@sub::foo` for both instances of sub), `<gen_scope full name>::foo`
  in a generate block (`work@top.g[0]::foo`); parent the instantiating
  module_inst (with vpiInstance) or the gen_scope (no vpiInstance); file and
  span the whole instantiation statement (`foo u1(...), u2(...);` gives both
  the statement's span); no vpiDefFile/vpiDefLineNo. An instance array is one
  module_inst per element, `u1[0]`..`u1[3]` in ascending index for `[3:0]`,
  `[0:3]` and `[2]` alike, with NO port. Ports: one per written
  connection in written order with only a HighConn; a named one named and
  located at the formal (`.z()` a vpiNullOp operation at the `)`; `.a` the
  name as reference), `.*` nothing; an ordered one located at the actual,
  NAMED AFTER THE ACTUAL when the actual is a simple reference and the
  statement is not udp-shaped (c03 `(a)`, c06 `(b, , a)`, c13's second
  terminal), unnamed for an operation (c13's first) and unnamed for every
  terminal of a udp-shaped statement (c04). Named value-parameter overrides
  as `parameter` + `param_assign` (vpiOverriden 1, Rhs the reduced constant
  of the actual at line N:0 of the actual's line: `4` UINT 64, `4'hA` HEX:A
  size 4 decompile `4'hA`, `"ab"` STRING:ab size 16, `P + 1` UINT:4 64); a
  type override `type_parameter` + param_assign with the typespec as Rhs;
  positional overrides dropped (p02, p07). An interface or program body
  writes nothing in either view (l05, l06: equal on the base).
  This is the same writer road as § nestedDeepInstStub307's unresolved
  stub (r11u307: an instance of a module nested two levels deep has no
  definition in DesignElaboration either).
- M2, the definition view: a udp-shaped statement (two or more ordered
  actuals, the first a net_lvalue) of an unknown module is a `udp` (an array
  a `udp_array` with its range and one `udp`) with `prim_term`s; ours a
  ref_module with ports (c04, i09, m3).
- M3: an undeclared actual is an implicit `logic_net` of the parent (c07,
  m3); ours none.
- M4: `u1.y` is a `hier_path` in golden; slang hands the exporter an
  invalid expression (m4).

### 0.2 The sample of rows (control sweep of the base, read only)

`samp.py` over the control databases (verdict, first difference, key
distance): 18 uhdm2rtlil rows and 11 sv-tests rows the options opened, the
33 single Surelog tests, the 60 smallest batch commands of the M1 list
(by golden size). Every one wrote a database (exit 0, or 4 for a database
written with unsupported constructs: 10 rows); no death. 120 CMP_NOTEQUAL,
2 STRICT_NOTEQUAL (ComplexEscaped, issue_798: strict fields only).

- All 60 smallest M1 batch commands: keys only golden has, all of them
  `module_inst`/`port`/`ref_obj`/`param_assign`/`parameter`/`constant`
  under the unknown instance, nothing only ours has (distance 1 to 23).
- Single tests nearest by distance: CastShift, ConcatRadix, PatAssignOp
  (G-1: one module_inst), PartSelectRange (G-2), AaFirstTest (G-3),
  BlackboxMissingDef (G-7, two named overrides), GenerateModule (G-15:
  instances in generate blocks); OrderedPortUnkownModule G-25 O+4 (M1+M2+M3).
- uhdm2rtlil: undefined_module_refused (G-5), custom_map_incomp (G-10),
  undefined_paramod_blackbox (G-15), LargeModuleParameter (G-8) are M1;
  EnumParameterInNestedModules, constfunc_local_array_neg_range, initval,
  rand_const, simple_abc9, issue_924, issue_3819, issue_50,
  err_enum_instance_scope, issue_395 are other mechanisms (typespecs, nets,
  enum vars, a system call): not this pass.
- sv-tests: utd-sv aluzcmp64 (G-14) and div_32eql (G-7) are M1; the fpu
  rows (G-370 to G-491) and the hdlconvertor rows are others.

### 0.3 The regrouping

| mechanism | Surelog step (lead) | exporter function | rows (study) | nearest row | after it |
|---|---|---|---|---|---|
| M1 elaborated module_inst of the unknown instance | DesignElaboration::elaborateInstance_ (no def: EL0500) then NetlistElaboration::high_conn_ / elab_parameters_ (`!mod` arm, NetlistElaboration.cpp:177), UhdmWriter::writeInstance | emitInstance's elaborated walk: the body-members loop and emitGenScopes; slang gives an `UninstantiatedDefSymbol` the walk skips | 1153 alone, 1363 with M2-M4 | CastShift (G-1) | M2/M3 in 200 rows |
| M2 udp-shaped instantiation is a udp | CompileHelper::compileUdpInstantiation (CompileHelper.cpp:3070), CompileModule.cpp:1471 | emitModuleDefPorts' ref_module loop (the UninstantiatedDef arm) and emitGates (§ nestedPosInstUdp307's udp writer) | 138 (130 with M1 only) | Zachjs multipack_port_tb | M3 |
| M3 implicit nets of undeclared actuals | the implicit net of an unknown module's port actual | the implicit-net laws (pass 857 holds the net arms) | 81 (66 with M1 only) | YosysTests issue_00126 | |
| M4 hier_path into the unknown instance | compileExpression of `u1.y` | slang gives an InvalidExpression | 13 | Zachjs relong fsm_tb | |

## The laws (src/ModuleEmit.cpp)

`R11U858_OFF` turns the pass off: with it the binary writes the base's bytes
on all 58 cells in both views (116 `cmp`s, 0 differ). Clauses and their
cases: CLAUSES. The equal cases are under tests/probe/r11u858repro/cases/U
(38, each with its LAW file) and cases/R (q02, q07, q08, r01-r03); the residue cells stay under cases/U here, with
the cells of the grid that no clause names (c05, c06, c09-c12, c19, i07,
i08, i10, l03, l09, p07: equal both views).

1. **§ unknownModElabInst858** (`R11U858_UNKELAB_OFF`; `emitUnknownInsts858`).
   The elaborated module_inst of every instance of a module no file defines,
   written once for both walks that reach an elaborated instance's children:
   emitInstance's body-member loop (a new `UninstantiatedDef` arm before the
   `Instance` arm; program and interface bodies abstain) and emitGenScopes'
   generate-member loop (the gen_scope parent, the genvar fold and the
   § genInstBind525v binding as for a known child). Ports are
   § nestedDeepInstStub307's: its port loop moved, unchanged, out of
   emitInstance into the member `stubConnPorts307` (emitInstance's
   `if (deepStub307) {` block now calls it; `connGenBlockScope61` takes a
   `const Symbol&`). Arrays: one element per index, ascending, no port.
   Named value overrides: parameter + param_assign, sorted by name, the
   value from Surelog's stored Value (literals through
   `unitReadValueRoundTrip835`, STRING and REAL by their own arms, a reduced
   expression of unsized literals and parameters an unsized UINT/INT of 64
   bits), the Rhs at column 0 of the actual's line. The actual is bound
   again in the instantiating scope (slang's `paramExpressions` are bound to
   the error type and read bad).
2. **§ unknownModOrderedPortName858** (`R11U858_ORDPORTNAME_OFF`, in
   stubConnPorts307): an ordered connection's port is named after its actual
   when the actual is a name or a selected name and the statement is no
   udp_instantiation. It reaches § nestedDeepInstStub307's stubs too
   (unmeasured there: no 307 case has an ordered name actual that moved).
3. **§ stubLiteralActualParent858** (`R11U858_STUBLITPARENT_OFF`, in
   stubConnPorts307): a literal actual's constant is parented at its port.
   It moved two 307 cases toward golden (below).
4. **§ unknownModUdpDefView858** (`R11U858_UNKUDP_OFF`; `unkUdpStmt858`): the
   definition view's udp / udp_array for a udp-shaped statement of an
   unknown module, through § nestedPosInstUdp307's udp writer in emitGates
   (the arm takes an `UninstantiatedDefSymbol` too); the ref_module loop
   skips the statement.
5. **§ unknownModImplicitNet858** (`R11U858_UNKIMPNET_OFF`): the implicit net
   of an undeclared actual: in the definition view when the udp of law 4
   binds it, in the elaborated view for every stub of law 1
   (implicitNetKeptInElab).

### The grid on the pass binary (cases/U, both views)

51 of 58 cells STRICT_EQUAL in both views (base: 2). No cell has a key
neither golden nor the base has (idlist23, both views: 0). The 7 that are
not equal, all nearer golden than the base and none with a key golden
lacks beyond the base's:

| cell | def | elab | why |
|---|---|---|---|
| i01_array_desc, i02_array_asc, i03_array_size | G-14 O+3 (G-18 on i03) | same | the definition view's `module_array` of an unknown module (with module_typespec, range, ports) is not written: a def-view mechanism outside M1-M4 (the elements are right) |
| p06_type_param | G-6 | G-6 | a type override (type_parameter + typespec Rhs): abstained |
| p09_param_ref | G-3 | G-3 | a bare parameter name: golden's UINT of 32 bits, unmeasured beyond the one cell: abstained |
| l08_genfor_param | G-9 | G-12 | a genvar override: golden writes two param_assigns per element; abstained |
| m4_hier_ref | G-3 | G-6 | M4 (hier_path): not taken |

### Neighbours

The probe directories of r11u307, v11u307, r11u404, v11u404 (215 cells,
both views, base against the pass binary): 209 byte-identical; 6 moved,
every one toward golden with no new key: r11u307 ND/d10_const_input and
v11u307 VD/vd08_literal_and_partsel (STRICT_EQUAL both; the literal
constant's parent, law 3: G-1 O+1 to 0), and r11u404 UE ue02, ue05, ue06
(CMP_FAIL to STRICT_EQUAL) and ue03 (G-13 to G-3: a bare-name override,
p09's abstention).

### Stages before the first gate (the first pass binary, cached goldens)

- uhdm2rtlil: `regressions=0 conversions=6` (custom_map_incomp,
  undefined_module_refused, undefined_paramod_blackbox, both modes).
  LargeModuleParameter's unknown instances are now right; it stays not
  equal on the overridden values of a KNOWN module's 256-bit parameter
  (constants, pass 855's ground).
- surelog: `regressions=0 conversions=1262 changes=6` (the six changes
  CMP_NOTEQUAL to STRICT_NOTEQUAL: RFADC, svinterface_at_top_wrapper,
  issue_00655 jtag_tap_spartan6, both modes).

### The first gate and what it showed

A first gate (exit 0, `regressions=0` in every stage, surelog 1262, uhdm2rtlil
6, svtests 6 conversions) and its content scan showed 71 moved rows that
were not equal and held a key neither golden nor the base holds (kind,
name, parent; idlist23). Decoded on the rows:

- a parameter actual (Unisim `.ODDR_MODE(ODDR_MODE_REG)`), a real variable
  with an initializer (HSADC `.VIN0_N(VIN0_N_real)`), a concatenation of
  literals (UtdSV scbuf), a constant index (sctag_snpdp), a parameter in a
  select (Verilator t_param_first_a), a member access through an interface
  array (rp32): Surelog writes the stub's high conn with Reduce::Yes, the
  value in place of the reference. Not modelled: the instance is not written
  (`stubActualFolds858`; cases/R q01, q04, q05, q09 read as the base). A
  select whose index is a variable abstains too (q06: golden names the
  index's reference after the stub, `work@top.u1.i`).
- The boundary of that abstention, measured after a second gate: a first
  version abstained on every initialized variable and gave 647 surelog
  conversions instead of 1262 (YosysTests testbenches `reg [2:0] dinA = 0`,
  `.a(dinA[0])`). Golden keeps the reference for a `logic` variable, a net
  and a select of either, initialized or not (cases/R q02, q07, q08, equal);
  only a real variable with an initializer folds (q05). The 415 surelog
  rows that version moved back, run again (both modes): 547 conversions
  recovered, no regression, no key beyond golden and the base.
- a name inside a concatenation (UtdSV fpu_mul_exp_dp `.q({a, b, ...})`):
  no elaborated implicit net (cases/R r02, r03), the reference bound to the
  definition's net; the elaborated net only for a bare-name actual (r01).
- a recursive instantiation of a defined module (YosysTests
  write_smt2_error top3, write_edif_error top4): slang leaves it
  uninstantiated, golden writes neither udp nor stub (`unknownDef858`;
  cases/R q03).

The 34 such rows outside Earlgrey and Opentitan, run again on the fixed
binary (verify_golden.py --filter, both modes): 0 rows with such a key.
Earlgrey and Opentitan: 13 more unparented constants than golden when the
location is left out of the key, the Rhs constants of clkgen's `pll`
overrides at lines 28-40 column 0; golden writes each of them at that
location unparented too, and with idlist23's full key (location included)
neither row has a key beyond golden and the base (0). issue_00655 top: 0.
The grid of cases/U and cases/R on the fixed binary: the cells above
unchanged; R q01, q03-q06, q09 read as the base (the abstentions), q02,
q07, q08, r01-r03 STRICT_EQUAL both views, r04 STRICT_NOTEQUAL on a line
(the residue). `R11U858_OFF`: 142 `cmp`s against the base over every case
and cell of the pass, 0 differ.
Neighbours: the same 209 identical and 6 moved as above.

### The final gate (final binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

- probe: `regressions=0 conversions=0 only-fresh=44` (the 44 cases of this
  pass, all EQUAL); the census of deaths: the 4 known slang v12.3 cells only.
- surelog: `regressions=0 conversions=1194 changes=4` (svinterface_at_top_wrapper
  and issue_00655 jtag_tap_spartan6, both modes, CMP_NOTEQUAL to
  STRICT_NOTEQUAL; 68 conversions fewer than the first gate: the rows whose
  stub needs a reduced actual, now abstained).
- uhdm2rtlil: `regressions=0 conversions=6`.
- svtests: `regressions=0 conversions=6` (utd-sv fpu_cnt_lead0_53b,
  fpu_cnt_lead0_64b, fpu_denorm_frac, fpu_in2_gt_in1_frac,
  sparc_exu_aluzcmp64, sparc_exu_div_32eql: DIFFERENT to EQUAL).

### Residues and what is not taken

- M4 (13 rows of the study): the hier_path into an unknown instance.
- The definition view's module_array of an unknown instance array.
- Type, bare-name and genvar overrides (p06, p09, l08).
- An instance with an actual Surelog reduces (parameter, initialized real
  variable, literal concatenation, index that is no literal, member
  access): not written (cases/R q01, q04, q05, q06, q09).
- r04: the definition view locates the implicit net of a udp terminal that
  an assign names again at the assign (golden: at the terminal).
- No independent verifier has run on this pass.
