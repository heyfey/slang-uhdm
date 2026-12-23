# v11u751repro: verifier of pass 751

Adversarial verification of pass 751 (tools/probe/r11u751repro). The
implementer's patch has two rounds and seven laws. The verifier rebuilt the
base and the implementer's binary, reproduced their numbers and attacked
every law with new grids on legal SystemVerilog, in both modes (default and
elaborated) under `-nobuiltin`, and in builtin mode for the builtin-class law.
The verifier found four breaks and fixed each one under a law of its own,
with its own switch (§ names below). Clauses: `CLAUSES` in this directory.
Equal cases: `tests/probe/v11u751repro/cases/<grid>/` (79 of them, each with a
`LAW` file). Residue cells and the evidence: `cases/` here.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § builtinClassOutsideClassIsUnsup751 | R11U751_BUILTINCLSUNSUP_OFF | ACCEPT WITH FIX (§ builtinClsGenScopeResolves751v) |
| § macroDeclSortsAtExpansion751 | R11U751_MACROEXPKEY_OFF | ACCEPT WITH FIX (§ macroNestKeyByExpansionChain751v) |
| § droppedCallThisArg751 | R11U751_DROPTHISARG_OFF | ACCEPT (one A clause reworded) |
| § scopedTypeParamIsUnsup751 | R11U751_SCOPEDTPUNSUP_OFF | ACCEPT |
| § clsTdRefFormalRetNoStamp751 | R11U751_CLSKEYREFSTAMP_OFF | ACCEPT |
| § shadowFormalClsElemMemberDrill751 | R11U751_SHADOWDRILL_OFF | ACCEPT WITH FIX (§ drillDeclTsLate751v) |
| § clsTdImpVarIsBareLogic751 | R11U751_CLSTDIMPVAR_OFF | ACCEPT WITH FIX (§ clsTdImpVarHomeScopeTyped751v) |

## The verifier's four laws

- § drillDeclTsLate751v (R11V751_DRILLDECLTS_OFF; src/StmtEmit.cpp records,
  src/UhdmExporter.cpp binds, state in src/law/LawState.h). The drill law gave
  the loop variable a new typespec without a span when the drilled property is
  declared in a class that is emitted after the reader class: the declaration's
  typespec does not exist yet when the loop is emitted. Golden binds the
  declaration's typespec: the index typespec for an associative property, and
  the property's own typespec for a scalar one. The fix records the loop
  variable and binds it after every class is emitted. It binds only when the
  object kind matches.
  Pairs: F/a_eassoc_str (class e, after the reader b) against F/o_eassoc_str
  (the same class named a, before b). F/a_eint against F/o_eint.
  Before the fix: a_eassoc_cls went from base STRICT_EQUAL to STRICT_NOTEQUAL.
  Eighteen a_*/f_* cells, among them the implementer's f05, went from
  CMP_FAIL to STRICT_NOTEQUAL (span), not to equal. After the fix all of them
  are STRICT_EQUAL in both modes.
- § macroNestKeyByExpansionChain751v (R11V751_MACRONESTKEY_OFF;
  src/EmitHelpers.h `includeExpandedKey`). Inside nested expansions, the
  implementer's key compared `getOriginalLoc` offsets that come from different
  buffers. The fix keys one step per level of the expansion chain, outermost
  first.
  Pair: M/nested against M/nested_plain. Golden order is a,b,z,_x_,_y_,d;
  the implementer's was a,b,_x_,_y_,z,d.
  After the fix the order is golden's. The cell now reads STRICT_NOTEQUAL
  endline only: golden writes the macro definition line for an object inside
  the inner macro (line 3 against our 14). That is an older span residue
  (A clause).
- § builtinClsGenScopeResolves751v (R11V751_BUILTINGEN_OFF;
  src/TaskFuncEmit.cpp). With the builtin package compiled (no `-nobuiltin`),
  a function in a generate block resolves `process` in golden. Under the
  implementer's law:
  - B/gen_formal_process went from base STRICT_EQUAL to CMP_FAIL;
  - gen_ret_process and gen_if_ret_process moved further from golden.
  The fix abstains for a generate scope in builtin mode. Under `-nobuiltin`
  the law stands and the bytes are unchanged. Pair: B/gen_formal_process
  against r11u751 B/p24_pkg_func_formal_process.
  Builtin mode after the fix: gen_formal_process is STRICT_EQUAL;
  gen_ret_process and gen_if_ret_process keep the base bytes, an older
  CMP_FAIL (A clause).
- § clsTdImpVarHomeScopeTyped751v (R11V751_CLSTDHOMESCOPE_OFF;
  src/ModuleEmit.cpp `classInheritsContainerImports23`). The bare-logic copy
  is golden's only for a class outside the container where the typedef's class
  lives. Golden keeps the typed class_var copy in a class of the same
  container.
  - Q/home_unit: classes p::c, p::k, p::rt keep class_var; the $unit class s
    gets logic_var.
  - Q/home_unit_zholder: the typedef's class is in package z; p::c gets
    logic_var and z's classes keep class_var.
  The implementer's law wrote logic_var for p::c, p::k and p::rt. That gave
  q02's flag (idnew=3: three new logic_var objects golden does not have).
  After the fix the per-class kinds match golden on q02, home_unit and
  home_unit_zholder.

## Switch-off identity

The identity was checked on 844 cell-runs: every cell of both passes'
directories, both modes, plus builtin mode for B.
- `R11U751_OFF=1` on the verified binary gives the base binary's bytes:
  844/844 identical.
- The four `R11V751_*` switches off give the implementer's binary's bytes:
  844/844 identical.

## Items (master's order)

1. The $unit half of the drill law. F/s_unitnamed is STRICT_EQUAL with the
   half and STRICT_NOTEQUAL (file) without it (the implementer's
   final2.prev.bin). F/sn_unitnamed (no shadowing formal) is base-equal.
   That is the minimal pair.
   - SimpleUVM default/testflags and Scoreboard default: the binary without
     the half reads NOT_EQUAL stage1 against base, so the regression comes
     back. With the half, the difference against base is STRICT_NOTEQUAL on
     line only.
   - z02 is silent: blk has no member blks, and the int formal is not a class.
2. Equal rows whose bytes moved: SimpleUVM d/t, Scoreboard d, SeqDriver d/t,
   MiniAmiq d/t. One object moved in each row: the blk_ loop variable's
   class_typespec uvm_reg_block in uvm_reg_block::get_blocks, from 1228:45
   (the formal's element) to 43:30 (the index of the property
   `blks[uvm_reg_block]`). Golden holds these lines this many times:

   | row | 1228:45 (golden / base / patched) | 43:30 (golden / base / patched) |
   |---|---|---|
   | SimpleUVM, Scoreboard | 4 / 6 / 4 | 3 / 2 / 3 |
   | SeqDriver, MiniAmiq | 8 / 10 / 8 | 44 / 43 / 44 |

   So the move is toward golden. In MiniAmiq the line diff of the whole dump
   grows by 232. That is a dump-alignment artefact: the expanded first
   occurrence of class_defn uvm_reg_block moves. The base and patched
   databases read STRICT_EQUAL against each other there.
   Comparator blind spot: the base and the patched SimpleUVM both read
   STRICT_EQUAL against golden, although they differ in the span of a
   reference target.
3. The stamp law. In grid G3 the template has its own `typedef pg#(T)
   this_type`.
   - Minimal pair: zfd_formal goes from base CMP_FAIL to STRICT_EQUAL;
     afd_formal is base-equal.
   - Also fixed: zfd_int_spec, zfd_task, zfd_second, zfd_oth_aoth.
   - zfd_ret: the stamp is fixed. An older unsupported_typespec(zfd::g_t)
     remains where golden has class_typespec g_t 3:13.
   - Package typedefs keep the stamp, as golden does: the pair
     zfd_int_spec / zfd_pkgtd_before.
   - z01: base and patched are byte-identical (gn=gp=25 default, 91 elab).
     Its divergence is older: for `typedef zfd::g_t h_t` in class pg, golden
     renames the shared object and makes zfd's in-body formals unsupported.
     The law has nothing to do there.
4. Imported variables.
   - z03 reproduced: 914 to 888 default, 1073 to 1039 elab.
   - q01 residue: a package variable typed by a class-scope typedef of a
     non-class type is a logic_net in our package (older), so it has no class
     copy. Cells Q/int_read, vec_read, struct_read, str_read, tparam_scoped
     keep the same bytes.
   - The importing package's own copy: golden adds a logic_var beside the
     typed class_var (Q/cls_read). Ours keeps only the typed copy. This is an
     A clause.
5. Round one.
   - T: fires on this, this second, this twice, an assignment, an expression
     if, a system function argument, a task, an in-body method and a local
     receiver; all STRICT_EQUAL. It abstains on a literal, null, a named
     argument, parentheses, a cast, this.member and a nested call. The
     implementer's A clause said "an assignment of the call", but t08 is an
     assignment with a literal. Reworded.
   - S: fires on oob, in-body, task and second formals, in-body returns,
     module, $unit, and byte and real defaults; all equal.
   - B: in `-nobuiltin`, package, module, generate and interface functions
     are equal. Builtin mode: see § builtinClsGenScopeResolves751v.
   - M: one, two, actual, incl, macro_in_incl and twoctor are equal. nested
     was a break (fixed).
6. The first divergence (uhdm-cmp's first left-hand object) on the gate's
   databases, against the control sweep of the base:

   | row | base | verified |
   |---|---|---|
   | BuildUVMPkg default, testflags | ref_var uvm_process_guard_base::get_process 52405:10 | array_var uvm_reg_block::find_blocks::find_blocks_cache 94666:25 (golden array_var of class_var, ours logic_var) |
   | sv-tests 16.10 property-local-var, 16.2 assert, 16.2 assume, 18.11 in-line-random-variable-control_0, 18.14.3 object-stability_1, 18.5.14 soft-constraints_1, 18.6.2 post-randomize_method_1, uvm_classes_3/uvm_scoreboard_class_3, testbenches/uvm_resource_db_read_by_name | ref_var get_process 97:10 | array_var find_blocks_cache 1520:25 |
   | easyUVM/top, uvm_classes_1/uvm_sequencer_class_1, uvm-examples/uvm_priority_grab_lock | class_var `_local_report_object_` 132:33 | class_typespec uvm_resource 53:3 (a specialization by uvm_integral_t that golden holds and ours lacks) |
7. The gate: below.
8. Hunks beside passes 745 and 750. All three passes append at the end of
   src/law/LawState.h; nothing else is textually adjacent. Two cells would
   show a wrong merge:
   - tests/probe/v11u751repro/cases/F/a_eassoc_str (the late binding and its
     list in LawState.h);
   - tests/probe/r11u751repro/cases/B/p16_pkg_func_ret (builtinRet751 in
     LawState.h).
   The probe cases of passes 740 to 749 (998 cells, both modes) are
   byte-identical between the base and the verified binary.

## Residues

- M/nested and M/nested_inbody: endline/line of objects inside the inner
  macro.
- F/a_unitwild and F/s_unitwild: nearer, an older difference with a wildcard
  $unit import.
- F/a_bare and F/f_scalar: golden drills, but the law abstains (base bytes).
- B builtin-mode gen_ret_process and gen_if_ret_process: base bytes.
- G3/zfd_ret: unsupported_typespec.
- Q: the logic_net package variables, the package's own logic_var copy, and
  the elab-mode duplicate copies (base).

## Rule slips

- In one setup call the verifier ran `rm -f` on scratch dump files inside a
  compound command (scratch only, nothing else removed).
- No independent run of the downstream stage, by the brief.

## The gate (verified binary, every stage but downstream): exit 0

- probe: regressions=0 conversions=2 changes=1 only-fresh=115
  only-committed=0. The conversions are vo06 and vo07, the change is vp06, and
  all 115 fresh cases are EQUAL.
- surelog: regressions=0 conversions=0 changes=0 (Google testflags reads
  TIMEOUT, as in its baseline).
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

The movers match the prediction below.

## Gate prediction (written before the gate)

- probe:
  - conversions v11u472 VO/vo06 and VO/vo07 (to EQUAL);
  - change v11u424 VP/vp06 (NOT_EQUAL to STRICT_NOTEQUAL line);
  - only-fresh = the implementer's 36 cases plus the verifier's 79, all
    EQUAL;
  - regressions=0.
- surelog, uhdm2rtlil, svtests: regressions=0 conversions=0 changes=0.
- Content scan: the UVM rows the implementer's scan moved (SimpleUVM,
  Scoreboard, SeqDriver, MiniAmiq, BuildUVMPkg and the sv-tests uvm rows).
  Movers beyond those, if any, are UVM rows only: nested `uvm_*` macros are
  touched by § macroNestKeyByExpansionChain751v.

## Landing check (master, land-change 1a)

The verified patch was written on the head before pass 745 and is
landed on the head after it. The three-way merge left one file to
resolve, `src/law/LawState.h` (both passes append their state;
every section kept); the line counts of all six sources equal the
patch's. On the landing binary, against the control binary of the
head, both modes, every run exits 0:

- The cases of this pass (implementer's and verifier's, equal and
  residue): of 366 sources, 360 give a database, and on every one
  of them the landing binary gives the verified binary's bytes in
  both modes. The other six give none on either binary in this
  staging (three need their include file beside them, three are
  residue sources slang rejects).
- One pair cell of each law from both clause tables (sixteen): twelve
  read STRICT_EQUAL in both modes where the control does not;
  `nested` reads STRICT_NOTEQUAL on the end line (the named
  residue), `q01` and `home_unit` are nearer golden and not equal
  (named residues), and `macro_in_incl` gave no database in this
  staging (it needs its include file beside it; the gate's probe
  stage reads it EQUAL).
- Three held-out cells of the master (`landing/z01` to `z03`:
  class-scope typedefs of a class as formals, returns and type
  arguments; `foreach` over a property a formal shadows;
  a class that reads imported variables typed by class typedefs):
  `z01` gives the control's bytes (not equal, an older cause),
  `z02` reads STRICT_EQUAL before and after with the same bytes,
  `z03` is nearer golden in both modes (dump difference 914 to 888
  and 1073 to 1039 lines). No cell holds fewer of golden's objects
  than the control and no reached key stands above golden's and
  the control's count.
- Nine held-out cells of passes 745, 747 and 750 (struct parameters
  in generate conditions, generate localparams, constant function
  calls, token pastes, class typedefs): the control's bytes in both
  modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No suite row moved. Probe: two older cases convert
(v11u472repro VO/vo06 and vo07), one moves from NOT_EQUAL to
STRICT_NOTEQUAL (v11u424repro VP/vp06), 115 new cases read EQUAL.
Content scan against the control sweep: the 156 UVM rows of
sv-tests and BuildUVMPkg in both modes (their first divergence
moves on; verdicts stay); SimpleUVM (both modes), Scoreboard
(default), SeqDriver and MiniAmiq (both modes): one line number
each, the loop variable's class typespec, to golden's value, with
the verdicts unchanged; r11u449repro TS/ts04 and ts06 the same;
the three probe movers; the new cases; and nothing else.
Earlgrey_0_1 with the test's flags is listed as held by this sweep
only: the control's run of that row had timed out, and here it
reads CMP_NOTEQUAL as the baseline says.
