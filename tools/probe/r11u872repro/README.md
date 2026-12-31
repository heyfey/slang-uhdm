# Pass 872 (implementer): what the design lists (its tops, its definitions, its name)

Direction everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` = ours.

## Step 0 (written before any source edit)

### Where the four decisions are made on the base (33ae40287d)

| Decision | Function today |
|---|---|
| (a) which definitions are listed | `UhdmExporter::exportDesign` (src/UhdmExporter.cpp, the `defs` map): `collectDefs` over `orderedTops`, then `addDefOnlyModule` for `comp.getUnreferencedDefinitions()`, the non-taken-generate fixpoint, uninstantiated programs, synthetic bind carriers, § cfgUnboundDefListed566, the no-top fallback (`createInvalid` per module) and the uninstantiated-interface loop. Which DECLARATION of a name becomes slang's definition is slang's (`Compilation::createDefinition`): nothing of ours decides it. |
| (b) which are tops | slang's `getRoot().topInstances`, narrowed in uhdm_main.cpp by the operator's `--top`, the bind-carrier synthetic tops and § primFormInstNotTop864's trial compilation; in the exporter the synthetic tops and file-scope programs are pulled out of `orderedTops`. |
| (c) the order of both lists | tops: `std::stable_sort(orderedTops, srcOrderLess(definition location))`; definitions: the name order of the `defs` std::map. |
| (d) the design's name | `"work@" + orderedTops[0]` (else `unnamed`), right after the sort. |

### Every row on pristine.bin, both modes (vg.sh, all goldens cache hits)

`go` = object keys (kind, name, line:col, parent kind and name; idlist23) only golden has, `oo` only ours.

| Row | mode | ours rc | verdict | first difference (uhdm-cmp) | go / oo |
|---|---|---|---|---|---|
| YosysTests/regression/issue_00603/top.v | d | 0 | CMP_NOTEQUAL | design `work@top` / `unnamed` | 41 / 7 |
| same | t | 0 | CMP_NOTEQUAL | same | 36 / 2 |
| UnitElabExternNested | d, t | 0 | CMP_NOTEQUAL | design: allModules lacks `work@a`, `work@m` | 90 / 0 (both) |
| Zachjs/relong/array.sv | d, t | 0 | CMP_NOTEQUAL | allModules lacks `work@ArrayOrReduction` | 113 / 0 (both) |
| Zachjs/relong/array.v | d, t | 0 | CMP_NOTEQUAL | same | 114 / 0 (both) |
| TestFileSplit | d, t | 0 | CMP_NOTEQUAL | design `work@mod_3` / `work@top_43`; tops mod_3, top_43, bottom_49 / top_43, bottom_49, mod_3 | 24 / 24 (both) |
| Verilator/t_mod_interface_array1.v | d | 0 | CMP_NOTEQUAL | under `work@t`: golden `interface_array tl_intf` with `tl_intf[0..3]`; ours none. The top lists are EQUAL on this base (both `work@t`): the master's lead (`work@a_if` among ours) does not reproduce | 25 / 24 |
| UnitLibrary | d | 0 | CMP_NOTEQUAL | design `rtlLib@top` / `unnamed` | 32 / 13 |
| UnitLibrary | t | - | SLANG_REJECT (libw.cfg) | - | - |
| Verilator/t_enum_name3.v | d | 0 | CMP_NOTEQUAL | under `work@our`: golden `struct_var PS`, ours `struct_net PS` with a `cont_assign` | 4 / 7 |
| Verilator/t_param_first_a.v | d | 0 | CMP_NOTEQUAL | under the top: golden a `module_inst b` of the module no file defines (`t_param_first_b #(X,FIVE,TWO) b`, ordered overrides) | 11 / 0 |
| Verilator/t_func_named.v | d | 0 | CMP_NOTEQUAL | under `work@t`: a named-argument call `f(.j(s.j))`: golden `hier_path s.j`, ours a folded constant | 9 / 4 |
| Yosys/various/attrib05_port_conn.v | d, t | 0 | CMP_NOTEQUAL | under `work@foo`: the `ref_module bar_instance` of a module no file defines, its attributed port connections | 13 / 4 (both) |
| YosysTestSuite/various/attrib05_port_conn.v | d, t | 0 | CMP_NOTEQUAL | same | 13 / 4 (both) |
| UtdSV/efc_lib.v | d, t | 0 | CMP_NOTEQUAL | `module_array u_lat` of an unknown instance array (pass 866's residue M3) | 22 / 5 (both) |
| Assertions | d | 0 | CMP_NOTEQUAL | under `work@m`: golden holds the FIRST of the two `module m` of dut.sv (lines 1-13), ours the second (lines 15-27) | 96 / 47 |
| Assertions | t | 0 | CMP_NOTEQUAL | same | 131 / 75 |
| Unisim/verilog/src/unisims/RFADC.v | d, t | 0 | CMP_NOTEQUAL | under `work@RFADC`: the constants of the port defaults (`input VIN0_N = ...`) parented by the port in golden, unparented in ours | 174 / 12 (both) |

### The regrouping by mechanism

| Mechanism | Surelog step (lead) | Exporter today | Rows | Nearest | Next after it |
|---|---|---|---|---|---|
| M1 THE DEFINITION TABLE: of the declarations of one name in one library (a module, an interface, a program, an `extern module`) Surelog keeps the FIRST in the order of the preprocessed text; an `extern module` with no other declaration before it is that definition (its header, no body) | the module map of `Design`/`CompileDesign` (first insertion wins), identifyTopModules_ (DesignElaboration.cpp:388) | slang keeps the LAST of same-library duplicates (Compilation::createDefinition inserts the newcomer before the earlier one at the same priority) and never makes a definition of an `extern module` (MissingExternModuleImpl, silenced by --ignore-unknown-modules) | Assertions d,t; UnitElabExternNested d,t (and, outside my list, SimpleTask d,t, Verilator t_mod_dup_bad.v d, t_mod_dup_ign.v d) | UnitElabExternNested (90) | - |
| M2 ORDER OF THE EXPANDED TEXT: the tops (and the design's name, the first top) stand in the order of the preprocessed text, an included file's declarations at its `include` | identifyTopModules_: the files in command-line order, each file's design elements in preprocessed order | `srcOrderLess` ranks a buffer at its first root member, so an included file ranks after the file that includes it when that file has a member before the include | TestFileSplit d,t | TestFileSplit (48) | - |
| L1 LISTED (results/README.md, slang): a module whose parameter has no default | - | - | issue_00603 d,t | - | - |
| L2 LISTED (results/README.md, slang): a module instantiated only by itself | - | - | Zachjs relong array.sv, array.v d,t | - | - |
| Libraries (D5) | `-map lib.map -cfgfile configs.cfg -cfg top -cfg bad` | every definition name is written with the literal `work@` prefix at 118 sites (src/UhdmExporter.cpp 45, ModuleEmit 27, ParamEmit 14, TypeEmit 11, ExprEmit 10, TaskFuncEmit 7, EmitHelpers.h 3, UhdmExporter.h 1) | UnitLibrary d | - | - |
| Other passes' ground (D6) | - | - | t_mod_interface_array1, t_enum_name3, t_param_first_a, t_func_named, attrib05 x2, efc_lib, RFADC | - | - |

D1: issue_00603's `top` declares `parameter K` with no default and nothing
instantiates it. slang: `--top top` gives "error: 'top' is not a valid
top-level module" and the automatic list is empty ("no top-level modules
found"): our design is `unnamed` with no `topModules`; golden's status
file reads `OK`, design `work@top` with the whole elaborated top. That is
the listed cause (results/README.md, TopParam). Minimal source:
`module top #(parameter K) (input [K-1:0] in, output out); endmodule`. Left
for the master as a candidate for the list's row.

D2's Zachjs rows: `ArrayOrReduction` is instantiated only inside its own
generate branches (`recursive_case`): the listed shape of
yosys_issues/issue_2212 (golden lists the definition, makes it no top; slang
gives it no instance). Left.

D4: on this base both top lists are `work@t`; the first difference is the
interface array `tl_intf [N]` inside the top (what stands inside an
instance: not this pass). Left with one line.

D5 (UnitLibrary): the harness gives slang `--libmap lib.map` only; Surelog's
`-cfgfile configs.cfg -cfg top -cfg bad` have no translation in the
default-mode command line (a harness matter for the master), and the
library names reach none of the 118 `work@` sites. Left as a described
residue: the cost is one reader asked at 118 sites, not a design-level law.

Moved by the pins? Neither slang v12.3 nor Surelog v2.3 moved a target:
M1 is slang's `createDefinition` (last of a same-library duplicate wins,
no definition of an `extern module`) against Surelog's first-insertion
module map; M2 is our `srcOrderLess`. Both rules stand in the sources of
the old pins as well.

## The laws

Each decides one of the four once.

### § firstDeclDefines872 (uhdm_main.cpp, `R11U872_FIRSTDECL_OFF`): decisions (a) and (b)

Before the compilation is created, the root members of every tree that
is not a library unit are walked in the order of the trees (the command
line) and of the members (the preprocessed text, an included file at its
include). The first declaration of a name in a library (a module, an
interface, a program or an `extern module`, keyed by name alone: golden
drops a later interface named as an earlier module, U/u11) is kept, and
every later one becomes an empty member. A first `extern module` becomes
a module (an interface or a program) with its header and no body, the
missing end keyword placed at the end of the header. That is the
definition Surelog lists, the one its instances elaborate, and the one
that decides whether a top exists. Abstentions: an extern with a non-ANSI
port list (E/e05: golden writes the ports as inout on untyped nets, which
no header-only module of slang gives), left as it was and not registered;
library-unit trees (`-v`, `-y`: U/u12 is equal either way).

### § includeTextOrder872 (src/UhdmExporter.cpp `srcOrderLess`, `R11U872_INCLUDEORDER_OFF`): decision (c), and with it (d)

When two locations sit in different buffers, each is replaced by its
include chain, walked out through `getIncludedFrom` to the root file. The
two are compared at the first level where the chains part. An included
file's declarations thus stand at their `include` in the root file. Root
files keep the rank of the trees' syntax order (the command line: T/t06
and T/t07, both equal on the base and after). The design's name is the
first top, so (d) follows from (c) with no code of its own.

The third law (the death the first exposed) stands after the residues.

## Grid (pristine P against n3 N; both views; `cell.sh`)

| Cell | content | P parse/elab | N parse/elab |
|---|---|---|---|
| T/t01 | zz, aa in one file | EQ/EQ | EQ/EQ |
| T/t02 | package; include of aa; zz | CMP_FAIL | EQ/EQ |
| T/t03 | package; zz; include | EQ | EQ |
| T/t04 | include, then zz | EQ | EQ |
| T/t05 | zz; include of aa; mm | CMP_FAIL | EQ |
| T/t06, t07, t08 | two files given f1 f2, f2 f1, `-f` | EQ | EQ |
| T/t09 | f1 (zz, mm), f2 (aa) given f2 f1 | EQ | EQ |
| T/t10 | nested include | CMP_FAIL | EQ |
| U/u01 | a(x), top, a(y) | CMP_FAIL | EQ |
| U/u02, u03 | a split over two files, each order | CMP_FAIL | EQ |
| U/u04 | two uninstantiated a | CMP_FAIL | EQ |
| U/u05 | interface duplicate | CMP_FAIL | EQ |
| U/u06, u07 | duplicate before and after an include | CMP_FAIL | EQ |
| U/u08 | control (second renamed) | EQ | EQ |
| U/u09 | program duplicate | CMP_FAIL | EQ |
| U/u10 | dropped duplicate is the only instantiator of b | CMP_FAIL gn 68 | CMP_FAIL gn 21 (residue) |
| U/u11 | module a, then interface a | CMP_FAIL | EQ |
| U/u12 | `-v` library duplicate | EQ | EQ (abstention) |
| E/e01 | extern, ANSI ports, instantiated | CMP_FAIL | EQ |
| E/e02 | extern, then the module | CMP_FAIL | EQ |
| E/e03 | extern uninstantiated | CMP_FAIL | EQ |
| E/e04 | extern with a parameter | CMP_FAIL | EQ |
| E/e05 | non-ANSI extern | CMP_FAIL | CMP_FAIL, SAME bytes (abstention) |
| E/e06 | no extern, unknown module | EQ | EQ |
| E/e07 | the module, then an extern | EQ | EQ |
| E/e08, e11 | extern with a type parameter (and a value one) | CMP_FAIL | EQ |
| E/e09, e10, e12 | the same as modules (controls) | EQ | EQ |
| D/d01, d03, d04 | a cast of a typed or untyped formal | parse exit 4 / elab signal 11 | EQ/EQ |
| D/d02 | the formal without a cast | EQ | EQ |

The base was EQ on 15 cells and is now EQ on 36 of 38, in each view. No
cell went from equal to not equal. Objects that neither golden nor the
base holds: 0. In idlist23's keys the three D cells in the elaborated view
each show 2 (`assert_stmt 'a'`, `property_decl 'p'` with an empty parent
name). Golden holds the same keys against the base on D/d02 (the
elaborated view's unnamed parent in idlist23). The objects are golden's,
and the strict comparator reads the cells equal.

Neighbours: 690 cells of passes 130, 404, 842 (and v842), 858, 862, 864
(and v864) and 866, run pristine against n3, both views: every database is
byte-identical (1372 runs exit 0, 8 exit 4 on both).

## Predicted movers of the gate (written before it)

Grep of the corpora (comments stripped) for two root declarations of one
name in one file: Assertions, ComplexEscaped, TimeUnit (SLANG_REJECT),
PragmaProtect (not compared), LowMemBuiltinMacro, Verilator t_mod_dup_bad,
t_mod_dup_ign, t_clk_vecgen1, and (under `ifdef`, not moved) SweRV
tb_top, Rsd PerformanceCounter, or1200_xcv_ram32x8d. An `extern module`
appears only in UnitElabExternNested. Duplicates split over files and
multi-top designs with an included top cannot be grepped. Measured on n3
by hand (vg.sh, golden cache hits):

- conversions: SimpleTask d,t; TestFileSplit d,t; ComplexEscaped d,t
  (STRICT_NOTEQUAL -> EQUAL); Verilator/t_mod_dup_bad.v d;
  Verilator/t_mod_dup_ign.v d (STRICT_NOTEQUAL -> EQUAL): 8 rows;
- content moved, still not equal: Assertions d,t (the remaining
  difference is in the second property `toggles` and the `bit [..]`
  typespecs: not this pass); UnitElabExternNested d,t (`a` is now listed;
  `m` is the non-ANSI abstention);
- uhdm2rtlil and sv-tests: no row predicted. sv-tests holds no `extern
  module` and its duplicate names are classes. The include order moves
  only designs with more than one top in different buffers.
- regressions: 0.

## Measured (the gate: final.bin, stages probe, surelog, uhdm2rtlil, svtests; exit 0)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=24` (the 24 cases of this pass);
  the evidence census has no new death.
- surelog: `regressions=0 conversions=8`, the 8 predicted rows.
- uhdm2rtlil: `regressions=0 conversions=0`.
- svtests: `regressions=0 conversions=4`, NOT predicted. My grep of sv-tests
  read `tests/` only, and the hdlconvertor sources sit under
  `third_party/tests/hdlconvertor`. The four are duplicate definitions of the
  LRM's examples: p372, p751 and p757 went DIFFERENT -> EQUAL; p347 went
  SURELOG_ONLY -> DIFFERENT, because slang now compiles the first
  declarations (before, the later `top` referred to a name it could not
  resolve).
- content scan against base866, outside my cases and the converted rows:
  - Assertions d,t and UnitElabExternNested d,t, as predicted;
  - IbexGoogle d,t: § includeTextOrder872 orders the package parameters of an
    included file (`riscv_core_setting.sv` at line 716 of riscv_instr_pkg) at
    their include, as golden does: XLEN is now at index 92 before
    MPRV_BIT_MASK at 97 in both. The key counts are the same;
  - UVMNestedSeq d,t: go 419434 -> 419394, oo 16042 -> 16002;
  - sv-tests p752 (go/oo 37/42 -> 3/14) and p779 (42/3 -> 22/2), both duplicate
    definitions.

  Every move is toward golden.

## Residues

- U/u10: a module instantiated only by the dropped duplicate is listed by
  golden. Ours elaborates and lists it no more, because slang's
  `globalInstantiations` (parser metadata) still names it, so it is
  neither a top nor unreferenced. This is the listed shape "instantiated but
  never elaborated".
- E/e05 and UnitElabExternNested's `m`: a non-ANSI `extern module`
  (abstention).
- D4, D5, D6 as above; L1 and L2 listed.
- Assertions: after M1, the second property `toggles(bit [1:0] x, y)`
  (golden: a `bit_typespec` with its ranges at the formals).

## § propFormalCastOperand872 (src/ExprEmit.cpp, the Invalid case of `emitExpr`, `R11U872_PROPCASTOP_OFF`): a death the first law exposed

slang binds `logic'(x)` on a formal `x` of a property declaration as a
cast whose operand is an Invalid expression. That expression's range is
the cast's, not the name's, so the existing formal-ref path (through
`emitPropFormalRef`) found no name, and the cast operation was written
with no operand. Under `--elabuhdm`, UHDM's `UhdmAdjuster`
(`ExprEval::reduceExpr`) dereferenced the missing operand, giving signal
11. The base dies the same way on the Assertions row's first `module m`
alone. Command, in the case directory: `slang-uhdm dut.sv --elabuhdm
--single-unit --nobuiltin <SLANG_ACCEPT> -o out.uhdm`. Minimal source:
tests/probe/r11u872repro/cases/D/d01/dut.sv. The law reads the written
identifier of the Invalid's syntax, parentheses stripped. When it names a
formal, the law writes golden's `ref_obj work@m.p.x` at the identifier,
bound like a formal read without a cast (D/d02).

## Functions touched

- uhdm_main.cpp: a new block before the compilation (the first law).
- `UhdmExporter::srcOrderLess` (the second).
- `UhdmExporter::emitExpr`, Invalid case (the third).

Nothing was merged and no text became dead. Pass 864's trial
compilation stands as it was (it runs on the trees after the rewrite).

No independent verifier has run yet (verifier pass to follow).
