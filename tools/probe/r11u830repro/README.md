# Pass 830: the three rp32 rows of uhdm2rtlil, the causes pass 828 left

Implementer: pass 830 (r11u830repro). Base: the pushed head 4a96761823
(passes up to 825) plus passes 826 and 828 as delivered (local commit
b30a3031c9, not for landing). Pins: slang v12.3, Surelog and UHDM v2.3,
uhdm2rtlil v0.71.5. Rows: `rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top`,
`rp32_soc_vfriendly`, testflags mode (`--top <top> --single-unit --nobuiltin`).

Direction everywhere: golden = Surelog = LHS / `-` / `<`; ours = RHS / `+` / `>`.

## Step 0: the three rows on the base (written before any source edit)

### Export and chain (base binary, the row's command from the test's directory)

| row | exit | time | max RSS | uhdm-cmp | strict | first difference |
|---|---|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 0 | 1.4 s | 207 MB | 255 | 1 (NOT_EQUAL stage1) | `rv64_csr_pkg` enum_const `CAUSE_IRQ_RSV_0` 329:3: golden decompile `{1'b1,,6'd00}`, ours `{1'b1,(MXLEN-1-6)'(0),6'd00}` |
| rp32_r5p_mouse_soc_top | 0 | 0.3 s | 88 MB | 255 | 1 | definition `tcb_lite_lib_logsize2byteena`, cont_assign 85:12: golden `hier_path sub.req_dly[0].ndn` (elements ref_obj `sub`, bit_select `req_dly` index constant 0, ref_obj `ndn`), ours `hier_path sub.req_dly[0              ].ndn` (ref_obj `req_dly[0              ]`) |
| rp32_soc_vfriendly | 0 | 1.1 s | 110 MB | 255 | 1 | as degu |

uhdm-dump exit 0 on the three. Reached keys (pass 828's `dkeys.py` key: list,
enclosing definition or instance, kind, name, line:col, parent kind):

| row | golden reached | ours reached | only golden | only ours |
|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 45332 | 45306 | 628 | 602 |
| rp32_r5p_mouse_soc_top | 13974 | 13900 | 509 | 435 |
| rp32_soc_vfriendly | 45317 | 44945 | 978 | 606 |

These reproduce pass 828's "after" numbers exactly (628 / 509 / 978 only
golden; 602 / 435 / 606 only ours): passes 825 and 826 do not move the rows'
reached keys beyond what pass 828 measured on its base.

### The gap by cause (reached keys, mouse; degu adds the riscv packages)

| cause | keys only golden (mouse) | one object |
|---|---|---|
| 1 (passes 826/828, not mine): the nested member value of a package pattern parameter in the elaborated `tcb_lite_if` instances | tagged_pattern ^operation 72, ref_typespec ^tagged_pattern 72, constant ^tagged_pattern 56, operation ^tagged_pattern 16 | `tagged_pattern 71:14 ^operation` |
| 2: range bounds `CFG.BUS.ADR-1` and typespec references in the elaborated `tcb_lite_if` instances | ref_typespec ^operation 56, constant ^operation 38, ref_typespec ^constant 33 (ours: ref_obj ^operation 50, constant ^range 26, operation ^operation 18) | `constant 68:80 ^operation` against ours `ref_obj XLEN 68:80` |
| 3: the genvar index of `man[i]` in the elaborated `gen_req[i]` scopes, and `ref_obj ^hier_path` there | ref_obj ^bit_select 36, ref_obj ^hier_path 20 | golden `ref_obj i` parented at the bit_select `man[i]`, full name `...gen_req[0].man[i].req.lck.i`; ours parented at the hier_path, `...gen_req[0].i` |
| 4: the NAME and ELEMENTS of a select through an interface port | hier_path 6, bit_select 6, constant ^bit_select 3, ref_obj ^hier_path 8 (logsize2byteena); indexed_part_select 2, hier_path ^indexed_part_select 2 (gpio) | golden `sub.req_dly[0].ndn`, `sub.req_dly[].ndn`, `sub.req.adr[+:3]`; ours the source text split on `.` (`req_dly[0              ]`, `adr[sub`, `CFG_BUS_OFF+:3]`) |
| 5: an overridden 1-bit parameter whose value is x | constant ^param_assign 4 (degu 9) | golden `1'bX` BIN:X, ours `x` UINT |
| 6: range `N-1` in a typedef and a formal folded in the definition listing | operation ^range 3, ref_obj ^operation 3, constant ^operation 3 (arbiter) | golden operation `IFN-1`, ours constant |
| 7 (degu rows): `riscv_isa_c_pkg` typespec member references and a function's hier_path | ref_typespec ^typespec_member 17, ref_obj ^hier_path 14 | golden `riscv_isa_i_pkg::dec_t.ill`, ours `riscv_isa_i_pkg::dec_t::ill`; golden `ctl.opc` 436:31, ours 444:31 |
| 8 (new, degu rows, the first difference): the decompile of an enum value holding a sized cast `(MXLEN-1-6)'(0)` | (1 field) | golden `{1'b1,,6'd00}` |

### The five points per cause (reading)

**Cause 4: the name of a select through an interface port.**
(i) Surelog: `CompileHelper::compileSelectExpression`, the hier_path arm
(third_party/Surelog/src/DesignCompile/CompileExpression.cpp:1803-1975 at
the pin): a dotted name with selects is one hier_path whose elements are
`ref_obj` (a bare name), `bit_select` (one index: name the field, index the
COMPILED index expression), `var_select` (several indices), and a
`part_select` / `indexed_part_select` (a range, from
`compilePartSelectRange`); the hier_path's name is the field names joined by
`.`, each followed by `"[" + decompileHelper(index) + "]"` (or by
`decompileHelper(range select)`). `decompileHelper`
(CompileHelper.cpp:2889-2938) renders FROM THE OBJECT: a constant by its
decompile, a ref_obj by its name, an operation by `ExprEval::prettyPrint`,
and anything else (a hier_path such as `sub.CFG.HSK.DLY`, a call) as the
empty string. So golden's name never holds source spacing, and an index
that is a path reads `[]`.
(ii) Sites the step serves: every dotted path with a select, whatever the
base: an interface port, a modport port, an interface instance, a struct
variable (`s.a[0].b`); every select kind (bit, part, indexed part,
multi-dimensional, a member of an element, a select after a member); in
every carrier (continuous assignment, procedural statement, port
connection, generate scope, function body, range bound); with every index
form (literal, sized literal, parameter, localparam, genvar, operation,
path, macro, spaces, comment, line break).
(iv) The exporter: a struct-variable base goes through `emitMixedHierPath`
(ExprEmit.cpp), which builds components from slang's AST and renders each
index through `hpCompIdxDecompile23` / `hpIdxText34` (a transcription of
decompileHelper). A path whose base is an interface port or instance
(slang: `ArbitrarySymbol` or `HierarchicalValue`) goes through
`buildDottedHierPath` (ExprEmit.cpp:20506), called from five places
(emitExpr's MemberAccess arm 70671/70684/70716, 36028, 77043): it takes the
SOURCE TEXT of the whole expression (`rawText`), splits it on `.`, and makes
a bit_select only for an index that is all digits or one identifier;
anything else becomes a ref_obj named by its text (`req_dly[0      ]`), and a
`.` inside a bracket splits the text in the middle (`adr[sub`,
`CFG_BUS_OFF+:3]`). That is the finding: the names (and the elements) of
every interface-port path are assembled from source text in this one
function, while the AST-based builder beside it already follows
decompileHelper.
(v) The law goes into `buildDottedHierPath`: each component's bracket groups
come from slang's select expressions (matched by source position), each
index is emitted as an object, and the name is rendered from those objects
by decompileHelper's dispatch.

**Cause 5: the elaborated param_assign of an overridden parameter whose value
is x.** (i) `NetlistElaboration::elab_parameters_`
(NetlistElaboration.cpp:561-629): the instance's simple Value round trip
(`Value::uhdmValue / decompiledValue`, src/Expression/Value.cpp), and for a
value with x the declaration's constant. (ii) every param_assign of an
instance whose actual or default holds x or z: a 1-bit and a wider
parameter, an override and a default, a literal and a member select of a
pattern. (iv) ParamEmit `emitParameters`, the override arms.

**Cause 6: a range bound written as an operation in a definition listing.**
(i) the definition compile runs with `Reduce::No`
(CompileModule.cpp:1309-1377, CompileHelper.cpp `compileRange`): a bound
stays the operation. (ii) every range bound of the definition listing: a
typedef, a formal, a port, a net, a struct member, a function return. (iv)
TypeEmit `makeBoundConst` (16 callers). Pass 827 takes the mirror in
Earlgrey (a range bound kept as an operation against a constant).

**Cause 3: the genvar index of a modport-array element in an elaborated
generate scope.** (i) the elaborated copy of the gen scope's cont_assign
(UhdmWriter writeCont_assign / the elaboration's clone of the path,
clone_tree.cpp): the index ref_obj is cloned under the bit_select and its
full name composed from the path. (ii) every select through an interface
array or modport array inside a generate scope; lvalue and rvalue.
(iv) `buildDottedHierPath`'s genvar-base arm (the same function as cause 4).

**Cause 7: `riscv_isa_c_pkg`.** (i) the member typespec reference names of a
struct typedef that reuses another package's member types (CompileType.cpp);
the function body's hier_path at another line. (iv) TypeEmit `buildStructTs`.

**Cause 2: the elaborated interface instances' range bounds.** (i)
NetlistElaboration with Reduce::Yes on a bound over a member of a pattern
parameter passed down. Shares its ground with cause 1 (the value of the
parameter in the instance): passes 826/828.

### Did the pins move the targets?

No. Before the move to slang v12.3 / Surelog v2.3 the three rows read
SLANG_REJECT in testflags mode, and after it too (they are not in
`results/moved_by_slang-v12.3-surelog-v2.3.txt`); the harness change that
records a crash as an open row made them SLANG_CRASH, and pass 824 made them
CMP_NOTEQUAL. Every cause below is the exporter's.

## The law: § ifacePathSelIdxObj830 (cause 4)

Switch `R11U830_IFPATHSELOBJ_OFF` (every site). Trace `R11U830_TRACE=1`.

A path through an interface port or modport port (`p.q[<index>].n`) is named
and built from its index OBJECTS, as `compileSelectExpression` builds it and
`decompileHelper` names it (point (i) of cause 4 above): one bit_select per
index of a member, named by the member, its index the compiled index, the
name the members joined with each index's decompile (a constant by its
decompile, a reference by its name, an operation by prettyPrint, a path or a
call empty). Written once as shared helpers in ExprEmit.cpp
(`splitPath830`, `selsByOffset830`, `groups830`, `memberSels830`,
`objDecompile830`, `renderPathIdx830`, `renameUnder830`) and used at the four
builders of such a path:

| site | builder | what it took from text before |
|---|---|---|
| 1 | `buildDottedHierPath` (every member select of the path) | the bracket text: a ref_obj `q[0   ]`, a `.` in a bracket cut the path |
| 2 | emitExpr's ElementSelect arm over a dotted interface path (the members before the trailing select) | the same, and a path trailing index kept its text in the name |
| 3 | emitSyntaxExpr's syntax-built path of a definition-view generate block (TypeEmit.cpp) | a `.` in a bracket cut the path; a spaced literal index fell to the identifier arm |
| 4 | emitExpr's RangeSelect arm over a dotted interface path (the members, and the bounds' decompiles in the name) | the members as site 2; a bound reading a path rendered empty |

A path index of a non-trailing select takes pass 306's nested shape (its
base on the next element's token, its leaf registered in pass 306's
design-final drain so it keeps its bare name). Under a range bound, a path in
a call argument stores no name on its leaf (golden reads the chain); a path
that is an operand of the bound keeps its bare name (v11u518 vo controls).

### Grid A (tools/probe/r11u830repro/cases/A, 51 cells, both views)

Base = `pristine.bin`, new = `final.bin`. View d: `-parse` / default; view
e: `-elabuhdm` / `--elabuhdm`. In view e Surelog logs ERR:UH0725
(unresolved hierarchical reference) on every cell whose port is a plain
interface port with a member of an element; those e cells are not evidence,
the modport cells (a19, a42) and the cells without the error (a10-a12, a14,
a29-a35) are.

| result | cells (same in both views) |
|---|---|
| wrong on the base, STRICT_EQUAL now | a02 a03 a04 a05 a08 a09 a16 a17 a18 a19 a20 a22 a33 a35 a37 a40 a41 a42 a43 a44 a46 a47 a48 a49 a50 (25) |
| STRICT_EQUAL on the base and now | a01 a06 a07 a10-a14 a21 a23 a27-a32 a34 a36 a45 (19; a45 a different byte layout, equal) |
| wrong on the base, wrong now, closer | a24 a25 (endcol of the interface's struct_net: a base residue), a26 (nested select path index: col), a38 (syntax-built middle path index: fullname) |
| wrong on the base, bytes the base's (abstention) | a15 (macro), a39 (assignment target), a51 (struct path outside a generate block) |

Cells right on the base and wrong after: 0. Our exit status is the base's
on every cell (no EXIT line).

### Neighbouring laws, byte for byte

Our base and new binaries, both views, on the 2270 probe cases of passes
17, 69, 94, 154, 157, 161, 178, 183, 209, 244, 255, 306, 308, 428, 518, 526,
634, 647, 667, 687, 696 and 752 (tests/probe/r11u<N>repro and v11u<N>repro):
every database byte-identical except `v11u518repro/cases/vo/iface_param_ips`
(both views; STRICT_EQUAL to golden with both binaries). An intermediate
build moved 84 cells of passes 518 and 647 (struct paths with an operation
index, and a bound operand path): sites 2 and 4 were then narrowed to
interface roots, site 3's split to a `.` inside a bracket, and the leaf rule to
call arguments; the run above is after that.

### Never-instantiated definition (cases/U/u01_uninst)

The definition with an interface port is not instantiated by `top`. Without
`--top top` slang rejects it ("top-level module 'sub' has unconnected
interface port"), exit 3 with the base and with the new binary, default,
`--elabuhdm` and `--single-unit`. With `--top top`: exit 0 with both, in
the three flag sets; the definition listing moves toward golden (view d,
diff lines 563 to 428; Surelog elaborates `sub` as a second top, so the
instance part has no counterpart).

### The rows after the law

| row | exit | uhdm-cmp | strict | golden reached | ours | only golden | only ours |
|---|---|---|---|---|---|---|---|
| degu | 0 | 255 | 1 | 45332 | 45321 | 588 (628) | 577 (602) |
| mouse | 0 | 255 | 1 | 13974 | 13915 | 469 (509) | 410 (435) |
| vfriendly | 0 | 255 | 1 | 45317 | 44960 | 938 (978) | 581 (606) |

(base in brackets). Cause 4 is gone from mouse's keys
(`tcb_lite_lib_logsize2byteena` and the gpio's `sub.req.adr[+:3]`); mouse's
first difference is now cause 6 (`REG_RST [0:4-1]` in
`tcb_lite_dev_gpio`, golden the operation `4-1`, ours the constant 3); degu
and vfriendly still open with cause 8.

## Causes left, with their minimal sources

* Cause 5: `cases/X` (x01-x06, both views). A literal override (`.ILL(1'bx)`),
  a non-overridden default and a wide override are equal on the base; an
  override by a LOCALPARAM whose value is x (x05) and by a member of a
  localparam pattern (x04, the rows' `.CFG_VLD_ILL(CFG.VLD_ILL)`) are not:
  golden's instance param_assign holds the declaration's constant `1'bX`
  (BIN:X, constType 3) and the elaborated continuous assignment reads that
  constant; ours writes the constant `x` UINT:0 constType 9 and keeps the
  reference. Where ours builds that constant was not found in this pass (no
  law trace fires on x05).
* Cause 6, cause 3, cause 7, cause 2 and cause 8: not taken; the minimal
  shapes are the ones in the step-0 table.

## Gate and content scan (final binary)

The prediction was written before the gate (0 regressions in every stage,
no conversion, the 25 new probe cases EQUAL, content moves in the rp32
family). The gate, stages probe, surelog, uhdm2rtlil and svtests, exit 0:

| stage | regressions | conversions | changes | only fresh |
|---|---|---|---|---|
| probe | 0 | 0 | 0 | 44 (the 25 cases of this pass, 19 of passes 826/828 in the base) |
| surelog | 0 | 0 | 0 | 0 |
| uhdm2rtlil | 0 | 0 | 0 | 0 |
| svtests | 0 | 0 | 0 | - |

Content scan against the control sweep of the head before passes 826/828:
72603 STRICT_EQUAL and 2 RAW_STRICT_EQUAL byte movers, 44 ONLY_SWEEP probe
cases (above), 5 NOT_EQUAL: the three rp32 rows (this pass and passes
826/828) and `Earlgrey_f49474bc` in both modes (pass 826's target; this
pass's share in it is not separated, our binary is not run on that test
outside the gate).

No independent verifier ran on this pass.
