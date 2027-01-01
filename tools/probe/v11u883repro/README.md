# Pass 883, verifier (v11u883repro)

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>` = ours.
Base: the pushed head 8275d66f21 (passes 879, 880 and 882 in it, not in the
implementer's base 755b0f3824); the master moved the patch with `git apply -3`
(no conflict marker). Base binary = the build of exactly the base sources.
Control sweep: base882.

## Verdict per law

| law | verdict | site | is the rule written twice |
|---|---|---|---|
| § unpackedElemSign883 | ACCEPT (the leaf clause made one text) | makeTypespec (src/TypeEmit.cpp) and the element typespec of a subroutine local's array (src/TaskFuncEmit.cpp) | the two sites mint their typespecs by two roads (the subroutine local's is built by hand, with its own symbolic ranges); the clause itself is now one function, `unpackedElemSigned883` (src/EmitHelpers.h), read by both; routing the subroutine local through makeTypespec is a merge for a later pass (not byte-identical) |
| § structNetKeywordType883 | ACCEPT-WITH-FIX (three fixes, below) | the body arm of emitInstance's elaborated net loop (src/ModuleEmit.cpp) | its alias clauses were a second, partial copy of § aliasBindSimpleType67's rebind walk: now the walk itself (`aliasWalk67`, split out of aliasBind67 unchanged); the keyword map is § netKindTypeAll402's, as in the logic_net arm; the 525 flat-package arm reads the keyword the same way (fix 3) |
| § uarrParamPackedLevelKept883 | ACCEPT | the SimpleAssignmentPattern arm of emitExpr (src/ExprEmit.cpp), state in src/law/LawState.h | keep721, pkgConstHeaded9 and keep883 each switch the same reversal off; on every cell below they agree with the one number "a level is reversed only when it is one of the parameter's outer ranges (its unpacked ones when it has any) and that range descends": the merge into one computed depth is named for a later pass |

## Reproduction on the new base

- The implementer's 85 cells (S, N, R, T under tests/probe/r11u883repro and
  tools/probe/r11u883repro/cases), base against the moved patch's build, both
  views: every line reads as in the implementer's grid (its 54 equal cells:
  the same base and patched verdicts, line for line; the 31 residue cells: the
  README's numbers, n10 gn 1, n14 94/95, r03 60/86, s25 19/21). The merge
  with passes 879, 880 and 882 changed no cell.
- Switch-off identity (198 cells = the implementer's 85 and my 113, both
  views, 396 cell-views; 4 give no database on either binary: q20 and d01,
  slang rejects both): `R11U883_OFF=1` = the base's bytes on 392 of 392;
  every switch of the pass set (the implementer's three and my three) = the
  base's bytes, 392 of 392; `R11V883_OFF=1` = the implementer's bytes, 392 of
  392; my three switches set = the implementer's bytes, 392 of 392.
- No death: every run of both binaries exited 0, 3 (slang rejects: q20) or 4
  (`ref` port, t03 and t08: "unsupported constructs: port direction", a
  database is still written); uhdm-dump read every database written.
- Objects neither golden nor the base has (idlist23 keys, count per key,
  both views, all 198 cells): 0. Cells right on the base and wrong on the
  verified binary (verdict or dump distance): 0.

## Item (a): is each law a rule

### § structNetKeywordType883: golden's one rule

Surelog's elabSignal (NetlistElaboration.cpp:2490-2760) chooses the net by
the Signal's DataType after `getActual()`: a `Struct` (or a SIMPLE_TYPEDEF or
PARAMETER whose typespec is a struct) goes to the arm that stamps
`getVpiNetType(netKeyword != slNoType ? netKeyword : sig->getType())`; a
`DummyType` (a typedef alias that was never rebound) goes to the arm that
makes the struct_net with NO net type; no DataType at all (an anonymous
struct, a class-scoped name) makes the struct_net with none either. A typedef
written over a name is a TypeDef over a DummyType (CompileHelper.cpp:1060-1075);
bindTypedefs_ (ElaborationStep.cpp:195-330) rebinds it to its target's
DataType unless the DummyType already has a typespec: a PACKAGE alias (and an
unqualified `$unit` alias) is compiled at its declaration and is never
rebound; an alias through an interface port finds no data type; an alias of a
type parameter is bound to the Parameter. That is exactly the walk of
§ aliasBindSimpleType67 (src/EmitHelpers.h), with its fences 633 (interface
port) and 525 (type parameter, chain order). The implementer's clauses "an
alias only when declared in the instance's own module", "not through an
interface port" and "not a package alias" were the first hop of that walk: a
module alias OF a package alias is two hops and the one-level clause wrote a
net type golden does not write (a01, a02, a18: right on the base, CMP_FAIL on
the implementer's binary), as for a module alias of an unqualified `$unit`
alias (a13) and of a type parameter (a15). Fix 1 replaces the clause by the
walk. The class clause stays (a class-scoped name has no DataType: n27), as do
the first-declarator clause (§ laterNetDeclarator525v) and the anonymous one.

The table (elaborated struct_net of `w`, vpiNetType, the same in both views;
golden / base / implementer / verified; `-` none):

| cell | where the type is declared, how it is named | keyword | golden | base | impl | verified |
|---|---|---|---|---|---|---|
| n01 | this module, own name | wire | 1 | - | 1 | 1 |
| n13, a05 | package, wildcard import; module alias of it | wire | 1 | - | 1 | 1 |
| n09, k13 | package, `p::u_t` (flat: § 525's arm) | wire | 1 | 1 | 1 | 1 |
| k12 | package, `p::u_t`, no keyword | - | 1 | 1 | 1 | 1 |
| k11 | package, `p::u_t` (flat) | tri | 4 | 1 | 1 | 4 (fix 3) |
| n18, k17 | package, `p::u_t` with a struct member | wire, tri | 1, 4 | -, - | 1, 4 | 1, 4 |
| n15 | `$unit` struct | wire | 1 | - | 1 | 1 |
| a04 | module alias of a `$unit` struct | wire | 1 | - | 1 | 1 |
| n25, a12 | `$unit` alias over a `$unit` name | wire | - | - | - | - |
| a11 | `$unit` alias over `p::u_t` | wire | 1 | - | - | 1 (fix 1) |
| a19 | `$unit` alias over a name imported into `$unit` | wire | 1 | - | - | - (gap) |
| a14 | module alias of a `$unit` alias over `p::u_t` | wire | 1 | - | 1 | 1 |
| a13 | module alias of a `$unit` alias over a `$unit` name | wire | - | - | 1 | - (fix 1) |
| n21, n26, a03 | module alias, one and two levels | wire | 1 | - | 1 | 1 |
| n24, a16, a20 | module alias of `p::u_t`, two levels | wire | 1 | - | 1 | 1 |
| n20, a17 | package alias, `p::v_t` | wire | - | - | - | - |
| n23, a06, a07 | package alias (one or two levels), wildcard or explicit import | wire | - | - | - | - |
| a01, a02 | module alias of a package alias (by `p::`, by import) | wire | - | - | 1 | - (fix 1) |
| a18 | module alias of a package alias over `q::u_t` | wire | - | - | 1 | - (fix 1) |
| n22, v11u633 SH s40 | module alias through an interface port | wire | - | - | - | - |
| a15 | module alias of a type parameter | wire | - | - | 1 | - (fix 1) |
| a09, a10 | a type parameter (override, default) | wire | 1 | - | - | - (gap) |
| n27 | class typedef, `C::sa_t` | wire | - | - | - | - |
| c01 | module alias of a class typedef | wire | 1 | - | 1 | 1 |
| n07 | anonymous struct | wire | - | - | - | - |
| n06, k18 | this module, no keyword | - | - | - | - | - |
| n04, k14, n17, k03, k15 | tri, tri (imported), wor, wand, wor (alias) | | 4, 4, 3, 2, 3 | - | same as golden | same as golden |
| k01, k02, k04 to k09 | tri0, tri1, triand, trior, uwire, supply0, supply1, trireg | | 5, 6, 8, 9, 13, 11, 10, 7 | - | - | same as golden (fix 2) |
| n10, d04 | second and third declarator | wire | - | - | - | - |
| d05 | a second declaration statement | wire | 1 | - | 1 | 1 |
| i01 | two instances of one module | wire | 1 | - | 1 | 1 |
| f01 | forward typedef | wire | 1 | - | 1 | 1 |
| k10 | unpacked struct | wire | 1 | - | 1 | 1 |
| n08, g02 | a net in a generate block | wire | struct_net 1 | logic_net 1 | logic_net | logic_net (KIND, not this law) |
| p01 | a net in an interface body | wire | struct_net 1 | logic_net 1 | logic_net | logic_net (KIND) |
| n05, u01, u02 | packed union | wire | logic_net 1 | logic_net 1 | same | same |
| n19 | a port | wire | - | - | - | - |

Golden's rule in one sentence: the elaborated struct_net of a net
declaration carries its written keyword's net type (wire when none is written
and the struct is a flat package struct named `p::T`) when Surelog's typedef
chain of the written name is rebound to the struct, and none when the chain
stops at a never-rebound DummyType, the name is class-scoped or the struct is
anonymous; only the first declarator.

The object KIND of n08, g02 and p01 (golden a struct_net, ours a logic_net)
is written by the generate-scope and interface-body net writers
(emitInstance's generate-block path and the interface net loop), not by this
arm: residues for a later pass. a09, a10: `netTypeFor` answers 0 for a net
typed by a type parameter (§ namedTypeLeafNoNetType32's port arm reaches the
body net): a gap, the base's bytes. a19: § aliasBindSimpleType67's
aliasHomeNeverRebound67 reads an unqualified `$unit` alias as never rebound;
golden rebinds it when the name is imported into `$unit`: a gap of the walk
itself (it gives the base's bytes here), named for the 67 owner.

Passes 525 and 305: the net loop now has three arms that answer "which
elaborated struct net carries its keyword's net type": the 525 port arm (a
port: abstains here), the 525 flat-package arm (fix 3 makes it read the
written keyword first, the same reading as the 883 arm) and the 883 body arm.
§ wireScopedTdPkgOnly305v is not a net-type arm: it fences the END of the
shared typedef a `wire pk::T` moves (materializeDefNetTs, src/ModuleEmit.cpp);
its class clause and this law's n27 clause are the same Surelog road (a
Class_scope name: no DataType on the Signal), read at two writers of two
fields. A single `netKeywordTypeOfElabNet(...)` for the two body arms
is small but not byte-identical with the 525 arm's `hasStructFieldMember`
fence (golden k17, nested, writes 4 through the 883 arm); it is named for
the merge pass and not written here.

### § unpackedElemSign883

| cell | declaration | golden vpiSigned on the element typespec | base | verified |
|---|---|---|---|---|
| s1, s4, v11, v10 | `reg/logic/bit signed [7:0] m [4]`, `reg signed m [4]` | 1 | - | 1 |
| v16, v30 | `logic signed [3:0] m [2][3]`, `logic signed [1:0][3:0] m [2]` | 1 | - | 1 |
| v19, s9 to s11 | associative `[int]`, dynamic, queue | 1 | - | 1 |
| v20 | `logic [7:0] m [logic signed [3:0]]` (a signed INDEX type) | - (element) | - | - |
| v21, v22, v36, s14, s39, v34 | subroutine locals (dynamic, queue, fixed, scalar) | 1 | - | 1 |
| v23 | a local of an `initial` block | 1 | - | 1 |
| v24 | a class method local | 1 | - | 1 (elab: another field, fullname) |
| v25 | `var logic signed` | 1 | - | 1 |
| v31, v33 | an interface's array read through a port, a generate-for | 1 | - | 1 |
| v01, v17 | a typedef'd signed leaf, a typedef of the signed unpacked array | 1 | 1 | 1 (another arm, equal on the base) |
| v35 | `p::s_t m [4]`, a package typedef'd signed leaf | - | 1 | 1 (the base's: not this law) |
| v27 | the same typedef'd leaf as a subroutine local | 1 | - | 1 (other fields left) |
| v03 to v08 | int, integer, byte, shortint, longint, byte unsigned | as golden | as golden | as golden |
| v09 | `time m [4]` | other fields | | the base's bytes |
| s3, v13 | `wire signed [7:0] m [4]` | - | - | - |
| v12 | `wire signed [7:0] w` (no unpacked dimension, the arm above) | - | - | - |
| v14, s37 | `enum {LO, HI} m [4]` | golden an enum_typespec and an enum_var; ours a bit_typespec and a bit_var | | the base's bytes |
| v15 | `enum logic signed [3:0] {..} m [2]` | golden an enum_typespec whose base typespec is the logic_typespec; ours a logic_typespec (no enum) | | the base's bytes |
| v18 | `localparam logic signed [7:0] P [2]` | 1 (three typespecs) | - | - (gap: the parameter's typespec is minted in src/ParamEmit.cpp) |
| v26, s27 | a struct member `logic signed [7:0] f [2]` | as golden (v26) / other writer (s27) | | the base's bytes |

The net-keyword clause is the SAME clause for a net with and without an
unpacked dimension: golden leaves both `wire signed [7:0] w` (v12) and
`wire signed [7:0] w [4]` (v13, s3) unsigned, and ours reads the one
`netKeywordAnchor` test for both. The enum exclusion is OUR object being
wrong: golden writes an enum_typespec (and an enum_var) for an unpacked array
of an enum; the fallback of makeTypespec writes a bit/logic typespec and the
variable writer a bit_var. The writer that owes the enum_typespec is
makeTypespec's unpacked-array leaf fallback (src/TypeEmit.cpp, the arm this
law extends) together with the variable kind of emitInstance's variable
loop: a residue for a later pass; signing the stand-in would move v11u654
ef/anon away, so the exclusion stays as an abstention. More minting sites:
the parameter's element typespec (v18) is one the pass did not reach (a gap,
pn SAME); every other place I tried (initial-block local, class method local,
interface, generate, var, assoc, queue, dynamic) goes through one of the two
sites.

### § uarrParamPackedLevelKept883

| cell | parameter type, pattern | golden vpiReordered | base | verified |
|---|---|---|---|---|
| q01 | `logic [1:0][3:0] P` (packed only), positional | none (equal) | equal | equal |
| q02, q03 | `P [2]`, `P [2][2]` unpacked only | none | equal | equal |
| q04, q10, q12, q18, q19 | `[1:0][3:0] P [2]` localparam, parameter, override, `[0:1]`, `[0:1][3:0]` | none on any level | 2 | 0 (rest: element ranges) |
| q05 | `[1:0][1:0][1:0] P [2][3]` | none | 18 | 0 |
| q08, q09 | a struct with an array member, a typedef of the mixed array | none | reordered | 0 (STRICT_EQUAL) |
| q07, q25 | an unpacked array of structs, of packed arrays of structs | as golden (q07 pn SAME) / improved | | |
| q11 | a package parameter | pn SAME (paramInitPkg: § pkgConstHeaded9's road) | | |
| q13 | a variable initializer | none, equal on the base (the law is for parameters only; golden the same) | | |
| q14, q15, q21 | `'{default:}`, `'{2{...}}`, keyed at the inner level | improved | | |
| q16 | concatenations `{}` in place of the inner patterns | pn SAME (no pattern level) | | |
| q17, q22 | a level given by a parameter's name, by `Q[i]` | improved | | |
| q23 | the parameter in a generate-for, 3 iterations | improved (gn 414 against gp 474) | | |
| q20 | `'{default: '{..}}` at the outer level | slang rejects (exit 3, both) | | |

Golden writes no vpiReordered on any level of a pattern under an
unpacked-array parameter with ascending `[N]` dimensions, and the verified
binary writes none there either; what is left in q04 and its row is the
element typespec's ranges in the operands (another mechanism, the
implementer's residue).

## My fixes (all under the implementer's law name's pass, own switches)

1. § aliasChainRebound883v (`R11V883_ALIASWALK_OFF`, src/ModuleEmit.cpp, the
   883 arm's alias predicate; src/EmitHelpers.h: `aliasWalk67` split out of
   `aliasBind67` unchanged). Pairs: a16 (module alias of a module alias of
   `p::u_t`: 1) against a01 (module alias of a package alias: none); a20
   (module alias of `p::u_t` under a type-parameter header: 1) against a15
   (module alias of the type parameter: none); a11 (a `$unit` alias over
   `p::u_t`: 1, residue by a name) against a12 (over a `$unit` name: none).
2. § structNetKeywordMap883v (`R11V883_EXTRAKW_OFF`, the 883 arm): the
   keywords netTypeFor leaves unmapped through § netKindTypeAll402's map, as
   the logic_net arm does. Pair: k01 `tri0` (5) against k03 `wand` (2): the
   same source with another keyword; k02, k04 to k09 the other keywords.
3. § pkgStructNetKeyword883v (`R11V883_PKGKWTYPE_OFF`, the 525 flat-package
   struct arm): a written keyword's type in place of bindStructInPackage's
   wire (elabSignal reads the sub-net type first). Pair: k11 `tri p::u_t w`
   (4; a residue by its definition-view net type, golden 1 there, ours 4,
   the definition writer's) against k13 `wire p::u_t w` (1); k12 (no
   keyword: 1).
4. Refactor without a behaviour change: `unpackedElemSigned883` (the leaf
   clause of § unpackedElemSign883) read by both sites; `aliasWalk67`.

With `R11V883_OFF=1` (or the three switches) the binary gives the
implementer's bytes on every cell; with `R11U883_OFF=1` the base's.

## Item (b): the rows

On the base (control base882) the 11 rows the implementer left read the
first key below; passes 879, 880 and 882 converted none of them.

| row | first key on the base (golden / ours) | mechanism |
|---|---|---|
| pr748 d, t | int_typespec of `3'sb110`: golden unsigned INT 6, ours signed INT -2 | the value and typespec of a folded signed constant (pass 881's ground, in verification) |
| ParamBitSelect d, t | the elaborated param_assign constant `4'b0011`: golden an unlocated logic_typespec [3:0], ours the parameter's int_typespec | the typespec of a folded constant (pass 881) |
| t_math_pow d | case_item 82:2-82:277 (a macro expansion): the items at other places | macro-expansion places (pass 880 landed: not converted) |
| issue_01126 d, t | the def-view parameter `f` in a range call binds the formal's integer_typespec | open, T/t02 |
| issue_00987 d, t | `output var a`: golden unsupported_typespec `var` | FOUND: the file's extension. Surelog lexes a `.v` file as Verilog, where `var` is not a keyword: it reads `var` as a type NAME (unsupported_typespec named `var`). The implementer's t01 is `dut.sv`. T/t06 (`dut.v`) against T/t07 (`dut.sv`), the same three lines: golden unsupported_typespec (var) 1:17-1:20 against a logic_typespec. A rule of golden a later pass can write (a `.v` source: `var` is a type name) |
| ClassExtendParam d, t | class_typespec default of a type parameter written before its class; a statement slang drops | open, several causes |
| t_var_ref d | port `vr`: golden vpiDirection 3, ours none | Surelog bug 1 (below) |
| t_param d | param_assign of a localparam with vpiOverriden | Surelog bug 2 (below) |
| empty_constructs d, t | `task fun; endtask function fun; endfunction` in `$unit`: golden lists the function twice | the source declares one name twice in one scope (IEEE 1800-2017 3.13: an error); slang accepts it only under `-Wno-error=redefinition`. What golden writes for illegal source is not a target |
| t_param_const_part d | an old-style function's return part-select, folded constant sizes | open |
| t_math_signed2 d | (moved to STRICT_NOTEQUAL endcol(2)) the def-view `$signed(...)` sys_func_call binds another typespec | residue s36 |

Surelog bugs (records under the campaign's bugs directory,
v883-ref-port-direction and v883-ordered-override-localparam; not filed):

1. T/t08: `module sub(ref logic [3:0] r); ... sub u(.r(v));`: golden port `r`
   `|vpiDirection:3` in the definition and the instance. IEEE 1800-2017
   23.2.2.3 makes `ref` a direction of its own; sv_vpi_user.h:283 gives vpiRef
   6. A wrong value, not copied. Our binary: exit 4 ("unsupported constructs:
   port direction"), a database with NO vpiDirection on the port.
2. T/t09: `module child; localparam int A = 10; parameter int B = 1;
   localparam int C = B * 2; endmodule ... child #(7) u();`: golden
   param_assign A `vpiOverriden:1` UINT 7, B UINT 1, C INT 2. IEEE 1800-2017
   6.20.4 (a localparam cannot be overridden) and 23.10.2.1 (the ordered list
   follows the parameter declarations): A 10, B 7, C 14.

## Item (d): the neighbours by construct

Lists (scratch): (1) `signed` with an unpacked dimension (77 by the strict
pattern, 150 by the wide one), (2) a net keyword followed by a type name (963),
(3) a parameter with an unpacked dimension and a `'{` pattern (2274); union
3331 directories under tests/probe and tools/probe outside this pass, both
views, base against the verified binary, byte for byte.

- 6662 cell-views: 6274 SAME, 28 give no database on either binary (slang
  rejects), 360 DIFF. No exit status differs between the binaries.
- tests/probe: 0 of the 1338 directories moves (the v11u633 SH cells, pass
  525's and 305's cases included).
- tools/probe: 180 cells move (101 of them v11u855 G, then v11u679 10,
  v11u525 K 9 (the keyword cells of fixes 2 and 3), v11u581 7, the rest one
  to three a pass). Read against golden in both views: 178 come nearer to
  golden in dump distance in both views; 79 become STRICT_EQUAL in both views
  (the implementer counted 58 on its binary); r11u80 grid/z1_arrgrid (2965 to
  2967 lines), r11v80 grid/q6_twohop and v11u680 landing/e03 (the same
  distance) each gain only `vpiSigned:1` on logic_typespecs whose golden
  twins (the same span) carry it: the distance is alignment. 0 objects that
  neither golden nor the base has (idlist23 keys, both views). 0 cells
  away from golden.

## Item (e): the slips

Every case file of the pass and of mine is ASCII text (`file`), no carriage
return. The first gate's three REGRESSION lines (v11u633 SH s17_many_uses,
s40_struct_wire_net, s41_struct_tri_net) are in list (2): SAME on the
verified binary, both views.

## Prediction of the gate's movers (written before the gate)

- probe: `regressions=0`, only-fresh = 115 (the implementer's 54 and my 61
  cases, all EQUAL: check_probe on the verified binary read 115 of 115).
- surelog: conversions StructVar d, t; Verilator/t_trace_packed_struct.v d;
  YosysTests/architecture/synth_xilinx_dsp/ug901b.v d, t; change
  Verilator/t_math_signed2.v d CMP_NOTEQUAL to STRICT_NOTEQUAL. Nothing else.
- uhdm2rtlil: no status change; content moves: port_sign_extend and
  various_port_sign_extend, default and testflags.
- svtests: no status change.

## Gate and content scan (verified binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, through the sweep lock: exit 0.

| stage | result |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=115 only-committed=0` (the 54 cases of r11u883 and my 61, all EQUAL) |
| evidence | runs=149372 deaths=4 exit5=4: the four known cells of results/known_deaths.txt (tu03_packed_fn, cq04_param, both views); 0 new; signal=0 timeout=0 |
| surelog | `regressions=0 conversions=5 changes=1`: CONVERSION StructVar default, testflags; Verilator/t_trace_packed_struct.v default; YosysTests/architecture/synth_xilinx_dsp/ug901b.v default, testflags; CHANGE Verilator/t_math_signed2.v default CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:endcol(2) |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0` |
| svtests | `regressions=0 conversions=0 changes=0` (the TIMEOUT of uvm_tb_build_ss_tb is the baseline's) |

The movers are the prediction, row for row, and the implementer's five
conversion lines and one change.

Content scan against control base882 (two jobs, outside the lock, the
strict comparator of the brief, the same md5 as the tree's): 77728 pairs with
different bytes; 77601 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (probe r11u123
t07_nested_struct_dag16 and sv-tests tnoc: the known pair), 115 ONLY_SWEEP
(the pass's new cases), 10 NOT_EQUAL: content moved in 125. The 10: the six
surelog row-modes above and uhdm2rtlil port_sign_extend and
various_port_sign_extend in both modes. Each of those four gains exactly the
two `vpiSigned:1` golden writes (dump lines from golden 1011 to 1009 in the
default mode, 961 to 959 in testflags; object keys only ours has: 1 on the
base, 1 verified, no new one); t_math_signed2 4 to 2. The 594 UVM pairs read
STRICT_EQUAL. No row outside the pass's movers moved; my three fixes move no
suite row.

## Landing check (master, land-change 1a)

The verified patch was applied on the head that holds passes 881 and
884 (the verifier's base held neither). One file needed a merge by
hand: src/law/LawState.h, where pass 881's state and this pass's
stand at the same place: both sections are kept whole. The other five
sources merged without a conflict. The base binary of this check is
the landing build of pass 884, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the verified patch was read:

| Cell | What it holds | Before | After |
|---|---|---|---|
| z01 | signed and unsigned typespecs of ports, nets, variables and parameters | not equal | the same bytes, both views |
| z02 | parameters that are and are not overridden, localparams that depend on them | STRICT_EQUAL | the same bytes, both views |
| z03 | nets and variables of struct, enum and union types, port kinds | not equal | nearer in both views (two strict lines fewer in each), the same object keys |
| z04 | assignment patterns and concatenations in initializers of packed structs and arrays | not equal | the same bytes, both views |

No cell holds a key that neither golden nor the base has; z03 and z04
keep the base's own objects outside golden (2 and 6).

Deaths: the patched binary was run on every source of the pass's four
directories (202 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 356 and 358 a
view): every one writes the same bytes before and after in each view
(two of the elaborated view, `v11u771repro/landing/z02` and
`v11u793repro/landing/z03`, were compared by hand: Surelog passed the
cell runner's time limit on them in this run).
`v11u844repro/landing/z04` has no database on either binary.

Own cells (198 a view): the 115 gated cases (54 of the implementer,
61 of the verifier) are STRICT_EQUAL after in both views (36 before).
Of the 83 evidence cells 11 are equal in the definition view and 10
in the elaborated view (10 before in each); the others are the
residues the two READMEs name. The pass changes fields of typespecs
and nets, not the set of objects: by object keys every cell view is
the same before and after, none holds a key that neither golden nor
the base has, and no cell view holds a reached object above golden's
and the base's count.

### The landing gate

The landing binary, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=115 only-committed=0
    evidence    runs=150167 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=5 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The rows are the ones the verifier's gate read: StructVar and
YosysTests architecture/synth_xilinx_dsp/ug901b.v in both modes,
Verilator t_trace_packed_struct.v in the default mode, the change of
Verilator t_math_signed2.v to STRICT_NOTEQUAL, and the 115 fresh
probe cases (54 of the implementer, 61 of the verifier), all EQUAL.
Content scan against the control sweep of the head: the 125 moved
databases are the 125 the verifier's scan names (the 115 cases, the
six lines above and port_sign_extend and various_port_sign_extend of
the uhdm2rtlil suite in both modes, whose verdicts in the uhdm2rtlil
and the downstream stage stay as they were), and none else.
