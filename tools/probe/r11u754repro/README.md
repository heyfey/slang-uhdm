# Pass 754 (implementer): the Tnoc rows

Targets: Tnoc of the Surelog suite (default and testflags `--top tnoc`)
and `generated/tnoc/tnoc` of the sv-tests stage. All three are the same
design and were CMP_NOTEQUAL on the base (bac43872a plus the verified
passes 751 and 750). Surelog was never run on the rows: their goldens
came from the cache. No independent verifier ran in this pass; the
verify-pass is the master's.

| row | mode | base: first divergence (uhdm-cmp) | pass 754: first divergence (uhdm-cmp) | converts |
|---|---|---|---|---|
| Tnoc | default | `ref_typespec (tnoc_pkg::get_byte_size_width)` under `operation 127:25-127:73` in the elaborated tnoc_pkg: golden has it, ours none | the design: `uhdmallInterfaces` 18 in golden, 12 in ours (`uhdmallModules` 70 / 60) | no |
| Tnoc | testflags | the same | the same | no |
| generated/tnoc/tnoc | sv-tests | the same | the same | no |

Key distance (`idlist195` keys, default mode): base 752976 keys only in
golden and 337571 only in ours; pass 754 752971 and 337570. The keys are
not the distance to EQUAL (the brief: golden holds objects no comparator
reads); the chain below is.

With pass 754 uhdm-cmp reads the design's first three vectors
(`uhdmallPackages`, `uhdmtopPackages`, `uhdmallClasses`) equal on every
row; it stops at the size of `uhdmallInterfaces`, so nothing after it is
read by the comparator.

## Chain of divergences (both modes and the sv-tests row alike)

| # | divergence | minimal cell | cause | taken |
|---|---|---|---|---|
| 1 | `operation 127:25` (`tnoc_clog2(tnoc_clog2(packet_config.max_data_width / 8) + 1)`, the return of get_byte_size_width): golden stamps the outer operation (and 127:36) with the formal `bit [31:0]` typespec of tnoc_clog2 (66:37), ours bare | C c4, D d7, H h1 | Surelog's evalFunc "set args" loop stamps the formal's typespec on the actual reduceExpr hands back; an operation over a struct member is not reduced, so the body's own operation is stamped. Our replay recorded no call it reached inside a running body | § evalRunOpArgFormalTs754 |
| 1b | the same at 127:25 on get_request_header_width's path: our replay stopped at `width += $bits(tnoc_packet_type)` | I i2, H h2 | `$bits` / `$clog2` stopped the replay (not pure) | § sysBitsClog2KeepsRun754 (the store half) |
| 2 | `operation 158:25` (get_byte_end_width) reached through get_flit_data_width: `if (get_common_header_field_width(pc) > width) width = ...` | H h_q3, h_r1_bits; P p9 | a callee whose body reads `$bits` was not pure, so the caller's run stopped after storing its value | § sysBitsClog2KeepsRun754 (the callee half) |
| 3 | the design: `uhdmallInterfaces` 18 / 12 and `uhdmallModules` 70 / 60. Missing in ours: interfaces tnoc_address_decoder_if, tnoc_packet_if, tnoc_utils; modules tnoc_error_checker, tnoc_packet_deserializer, tnoc_packet_serializer, tnoc_port_controller_local, tnoc_vc_arbiter | (the row) | Surelog lists every parsed definition. Ours lists no interface definition outside the hierarchy, and § unrefIfacePortedDefListed527 / § unrefIfaceDefaultConn532 abstain on interface-ported modules with a nested interface port or an invalid read (trace: tnoc_error_checker abstain-nested and abstain-invalid, tnoc_port_controller_local abstain-invalid; the other three modules are only instantiated under unlisted ones) | not taken: a structural family (def views of interface-ported modules whose interfaces have interface ports; slang resolves the nested ports with a null scope) |

Divergences read in the dump below 3, which uhdm-cmp does not reach yet,
and taken because golden pairs prove them:

| # | divergence | cell | law |
|---|---|---|---|
| 4 | tbcm_crc (an interface no instance elaborates), `param_assign CRC_TYPE = TBCM_CRC_32`: ours binds `vpiActual enum_const`, golden none | K k1 | § uninstIfaceParamEnumBare754 |
| 5 | tbcm_selector definition, `type_parameter DATA_TYPE`: golden's typespec is the logic_typespec at 52:5 (`DATA_TYPE data` of demux), ours at 3:35 (the default) | N n6, n10 | § tpFormalSharesDefaultTs754 |
| 6 | folded parameter values of package calls: golden INT (vpiConstType 7), ours UINT (9) | A a2, a4, a5, a6 | not taken: pass 717's model (`return result;` of a variable stored from a for-loop variable), residue |

## Laws

- **§ evalRunOpArgFormalTs754** (TaskFuncEmit.cpp: Emu497::nestedCalls
  records each call a running body reaches; the stamp is written after
  the runs in stampEvalFuncLocals497; state in LawState.h
  `evalRunCalls754`; switch `R11U754_EVALOPARG_OFF`). An argument of a
  package function's call reached inside a body the replay of
  § evalFuncLocalLitTs497 runs, when it is an operation that reads a struct
  member and the call stands in a `return` or an `if` condition, carries a
  `ref_typespec` (full name of the enclosing function) to the callee
  formal's typespec in the elaborated package listing. Not recorded: a run
  with conditions off (§ paramRootCondReads575's condSkip575: a typedef's
  range no variable uses, a defparam body).
- **§ sysBitsClog2KeepsRun754** (TaskFuncEmit.cpp: Emu497::pureExpr and
  pureSub; switch `R11U754_SYSFNRUN_OFF`). `$bits` and `$clog2` are
  values reduceExpr folds: a store reading one does not stop the run, and
  a body reading one is pure.
- **§ uninstIfaceParamEnumBare754** (ModuleEmit.cpp around the
  interface definition's emitParameters, ExprEmit.cpp at the two
  enum-constant binds; state in LawState.h `uninstIfaceParam754`; switch
  `R11U754_UNINSTPARAMENUM_OFF`). The parameter half of
  § uninstIfaceEnumConstNoActual221: an enum constant read in a parameter
  value of an interface no instance elaborates has no vpiActual.
- **§ tpFormalSharesDefaultTs754** (ModuleEmit.cpp, after emitTaskFuncs of
  a module and an interface definition; switch `R11U754_TPFORMAL_OFF`). A
  task or function formal written as the bare name of a type parameter of
  the definition binds the parameter's default typespec, which takes the
  formal's type-name span; the last such formal holds it.

Every clause and its pair: CLAUSES. Grid: cases/ (A to P) here and
tests/probe/r11u754repro/cases (the cells that read STRICT_EQUAL in both
modes).

## Grid

109 cells, both modes (`--elabuhdm` for the second), each legal for both
tools (no `SNT:`/`ERR:` in Surelog's log, no error in ours), exit status 0
of our binary, uhdm-dump and both comparators.

- Golden differs from the base on 94 cells (both modes); 50 move toward
  golden; with pass 754, 37 read STRICT_EQUAL in the default mode and 35
  in the elaborated mode (15 of them equal on the base). The 23 small ones
  that read STRICT_EQUAL in both modes are the cases under tests/probe;
  the H cells (copies of the Tnoc package, 7000 objects each) stay here.
- No cell is further from golden: the plain dump diff grows by 7 lines on
  14 cells in the elaborated mode, and the order-free distance (dump lines
  as a multiset, ids and paths normalised) falls on each (9 to 2, 26 to
  19, 33 to 19).
- Objects neither golden nor the base has: 0. lcobjects / idnew flag C c4
  and D d7 (`ref_typespec '' ^operation`, one more than golden and the
  base): the new object is golden's (under operation 20:16); the count
  rises because the base already holds a weakly referenced ref_typespec
  under the DEF pattern operation 6:26 that golden lacks (in the base's
  bytes, unchanged).
- Switch-off identity: `R11U754_OFF=1` gives the base's bytes on every
  cell in both modes.

## Residues

- Chain step 3 (definitions not listed), the row's next divergence.
- Folded INT against UINT (A a2, a4 to a6; pass 717's encoding model).
- evalRunOpArgFormalTs754: a constant actual (E e2), a module function's
  call (M m1), a call in a case expression or a while condition (J j6, j7);
  golden stamps them, the law abstains. In j6 / j7 golden also stamps the
  DEF pattern operation 6:26, another cause.
- uninstIfaceParamEnumBare754: the interface's own enum typedef (K k6),
  a package-qualified constant (K k5, golden folds it).
- tpFormalSharesDefaultTs754: a default written as a typedef name (N
  n12: golden moves the shared typedef).
- Base over-fires seen on the grid and left: literals stamped in a run of
  a typedef no variable uses (G g5, g6; residue 1 of v11u575), base law 9
  in an untaken arm (E e7) and on assignment right sides from a localparam
  root (J j1, j2, j4, j5 lp).

## Round two (on 09dafc3b9)

Base of this round: 09dafc3b9 (`base`); round one rebased onto it
(`rebased`). No independent verifier ran; the verify-pass is the
master's.

| row | mode | base: first divergence | rebased (round one) | round two |
|---|---|---|---|---|
| Tnoc | default | `ref_typespec (tnoc_pkg::get_byte_size_width)` under `operation 127:25` | the design: `uhdmallInterfaces` size | tbcm_selector, demux: `logic_typespec 54:5-54:28` (`DATA_TYPE [ENTRIES-1:0]`): golden's has a range and an element ref to the logic_typespec at 52:5 (the formal `DATA_TYPE data`), ours neither |
| Tnoc | testflags | the same | the same | the same |
| generated/tnoc/tnoc | sv-tests | the same | the same | the same |

No row converts. Chain of this round, cause by cause (uhdm-cmp, both
modes and the sv-tests row alike):

| # | divergence after the previous step | cell | law |
|---|---|---|---|
| R1 | the held-out cell n01: an older law (base law 9, pkgBodyArgTsCalledAsCaRhs, and round one's stamp) left `ref_typespec (w_pkg::size_width)` on `max_bytes - 1` at 17:18; golden none | T t1, t2, t4 to t6; V; Q q1 q8; Z | § runOpArgBareByStatement754 |
| R2 | `uhdmallInterfaces` 18 / 12: an interface no instance elaborates with a typedef through its interface port was skipped (402's crash guard) | W w1, w2, w4, w8, w9, w11, w14 | § uninstIfaceTdPortConnected754, § uninstIfaceAliasVarNoNetType754 |
| R3 | tbcm_selector, demux: `ref_var demuxed_data` 54:29 (golden), ours `packed_array_var` | Y y1, y3, y8, y9 against y5, y7 | typeParamDimsVarIsRefVar754, cut by the verifier (R3 with R4 is the next cause) |
| R4 (next, not taken) | the typespec of `DATA_TYPE [ENTRIES-1:0]` in a subroutine: golden writes the range (bounds unfolded, `N-1` an operation over an unbound ref_obj) and an element ref to the type parameter's shared typespec (the last bare formal, § tpFormalSharesDefaultTs754's object); ours writes a bare logic_typespec. At module scope (Y y5) ours already writes both | Y y1 (minimal) | |
| R5 (named) | folded parameter values of package calls INT against UINT (pass 717's encoding) | n01, A a2 | |

Item 3 (definitions golden lists, ours not): 3a is R2 (the three
interfaces tnoc_address_decoder_if, tnoc_packet_if, tnoc_utils are now
listed). 3b and 3c are one family and larger than the pass: in Tnoc
tnoc_error_checker (under an untaken generate of tnoc_input_block) and
tnoc_port_controller_local abstain on a nested interface port (null scope:
slang's connectDefaultIfacePorts calls getModport on an unparented default
instance, so the port cannot be connected without patching slang); their
children tnoc_packet_serializer, tnoc_packet_deserializer and
tnoc_vc_arbiter are nested-ported too and are only instantiated under
them. Minimal cell: X x4_gen_untaken (golden lists m and c, ours neither;
golden's m view writes the port read as `hier_path (p.d)` of unbound
ref_objs). Not started: no definition-view object golden does not write.

### Laws of round two

- **§ runOpArgBareByStatement754** (TaskFuncEmit.cpp, the 754 post-pass of
  stampEvalFuncLocals497; state `evalRunValued754` in LawState.h; switch
  `R11U754_RUNOPARGBARE_OFF`). In a package function body that a valued
  run reaches, an operation actual of a call keeps no stamp of the callee
  formal's typespec when the call stands in an assignment right side or a
  declaration initializer, or in a return nested in an if, a begin or a
  loop when the operation reads only formals, variables, parameters and
  literals (Surelog's evalFunc folds it, so the fresh constant takes the
  stamp). The body's own return and a nested return reading a member of a
  formal or variable keep it. A cast actual keeps it (Z z2, z3: uhdm2rtlil
  const_func_case_chain), and only the formal's own stamp is removed.
  Speed: each (call, body) recorded once, one listener over the bodies
  that hold a recorded call (UVM and the sv-tests tnoc row run at the
  base's time).
- **§ uninstIfaceTdPortConnected754** (UhdmExporter.cpp, the loop over
  interfaces no instance elaborates; switch `R11U754_IFTDCONN_OFF`). Such
  an interface with a typedef through its interface port is listed, its
  port connected (AllowTopLevelIfacePorts with getPortConnections) when
  every port's interface has no ports of its own; a generic `interface`
  port or a nested one keeps 402's skip (W w7).
- **§ uninstIfaceAliasVarNoNetType754** (ModuleEmit.cpp, interface
  definition nets; switch `R11U754_UNINSTIFNETTYPE_OFF`). A variable of a
  typedef name in an interface no instance elaborates, or of a typedef
  through an interface port, carries no net type.
- **typeParamDimsVarIsRefVar754** (CUT by the verifier,
  tools/probe/v11u754repro/README.md: the code is removed). It made a
  subroutine local or return written as a type parameter with packed
  dimensions a bare ref_var; the ref_var drops golden's range and
  constants (w02: four golden objects lost), so R3 and R4 are one cause,
  named as the next.

### Grid of round two

205 cells (A to Z here, the probe cases, n01 and n02), both modes, exit
status 0 everywhere (four cells slang rejects were removed). Against the
base: no cell further from golden by verdict. tests/probe cases: all
STRICT_EQUAL in the default mode; C c4 and D d7 are CMP_FAIL in the
elaborated mode on the rebased binary already (unchanged by round two).
Switch-off identity: `R11U754_OFF=1` on the final binary gives the base's
bytes on all 205 cells in both modes. idnew: C c4 and D d7 as in round
one; W w5 (an alias `t_t` at 5:11 with its ref, golden binds the typedef
at 2:11: residue); Y y8, y9 (`logic_net d` minted in the module: golden
binds the read of the ref_var to the first select of `d` in the same
block, and mints the net itself when the selects are nested, y1 and y3:
residue of the binding, not of the law).

Held-out cells: n01, stamp gone in both modes, CMP_FAIL left on INT against
UINT (R5). n02: STRICT_NOTEQUAL `line` in both modes (base CMP_FAIL); the
object left is the definition's `type_parameter DATA_TYPE` of sel_if, its
typespec golden 22:37-22:46 (the formal `DATA_TYPE v` of pass), ours
15:31-15:42 (the default), with the two return ref_vars of mux and pass
bound to it.

### Residues of round two

- runOpArgBareByStatement754: a member of a struct parameter (T t3, t7):
  the replay does not run the call to a value, the base's stamp stays.
- uninstIfaceTdPortConnected754: a modport port's lowconn (W w6, w10).
  W w5 and w12 (a function returning the typedef named an alias of its
  own) are equal with the verifier's § subTdThroughPortShares754v and
  moved to tests/probe/v11u754repro/cases/W.
- R4, R5 and the 3b/3c family above.

## Gate prediction of round two (written before the gate)

Probe stage: the new cases (T, W) EQUAL; no other probe row moves.
Surelog, uhdm2rtlil and sv-tests stages: no verdict moves
(`regressions=0`, `changes=0`). Content moves on the Tnoc rows (both
modes and sv-tests, toward golden) and possibly on open rows with package
functions called in assignments, interfaces never instantiated with
typedefs through interface ports, and subroutine locals written as a type
parameter with packed dimensions.

Gate of round two (probe, surelog, uhdm2rtlil, svtests): the 35 cases of
the pass EQUAL (only-fresh), every stage `regressions=0 conversions=0
changes=0`. The content scan against the control sweep of 09dafc3b9 moves
the three Tnoc rows only (NOT_EQUAL against control, open, toward golden).

## Gate prediction (written before the gate)

Probe stage: the 23 new cases EQUAL; no other probe row moves.
Surelog and uhdm2rtlil stages: no verdict moves (`regressions=0`). Content
moves expected on the Tnoc rows (both modes; open, toward golden) and
possibly on open rows with package functions whose bodies read `$bits` /
`$clog2` or call through struct-member operations, interfaces never
instantiated with enum parameters, and definitions with type-parameter
formals.
