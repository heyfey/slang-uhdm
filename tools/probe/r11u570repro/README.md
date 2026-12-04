# r11u570 — the typespec Surelog gives a constant under a struct pattern: a formal member read's leftover, and a nested member read of an overridden parameter

Base a409e3fdc (8a821ddde plus the verified patches of passes 565, 566 and 567). Target: the
census head "golden has a `ref_typespec` under a `constant`, ours has none" (18 rows of 9 tests).
No independent verifier has run on this pass yet.

Direction in every note: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.

## Verdict

Two switched laws (`R11U570_OFF=1` drops the pass). They close the first divergence of three of
the nine target tests (six rows); none of the three converts, each stops at a later layer of
another head (below). The other six tests are named residues with their first differing object
and the Surelog source that decides it. The gate numbers are at the end.

## The clusters (first divergence of every target test, pristine binary)

| cluster | tests | first differing object (golden typed, ours bare) | decided by |
|---|---|---|---|
| A. formal member read leftover | StructParamPatternInitCast, StructParamFuncBodyFieldCompare | the leftover constant a const function's `r.X = c.X` stamps on the struct typedef's member (`typespec_member` value), typed with the CALLER struct's member typespec | UHDM templates/ExprEval.cpp:3953-3977 (hierarchicalSelector, named tagged-pattern constant arm) — **law 1** |
| B. nested member read in a parameter initializer | GenForIfaceLocalparamNestedGen | the instance's param_assign Rhs, nested positional constant `DAT` of `CFG.BUS.DAT`, typed with `bus_t.DAT`'s typespec in place | ExprEval.cpp:4049-4066 then :3994-4008 (positional operation, then positional constant arm) — **law 2** |
| C. in-place positional typing from a continuous-assignment read of an imported package parameter | genloop_inst_no_override_pkg_param_child | the generate instances' param_assign Rhs of the imported `PKG_DEFAULT`, constant `accum_cnt` (29:16) typed with its member's logic_typespec (read `PKG_DEFAULT.accum_cnt[0][1:0]` in a cont_assign) | ExprEval.cpp:3994-4008 reached from the cont_assign's reduction; § patMemberReadInPlaceTs498 measured a cont_assign read as bare (r11u435 PS/PM, r11u143 pq03), so the distinguisher (package-imported parameter? select after the member? generate instance?) is not measured — residue |
| D. range bound shared with the generate-for condition | GenForStructParamBound | `logic dly [0:CFG.HSK.DLY]`'s elaborated right bound: golden's object is the constant the generate-for condition `i <= CFG.HSK.DLY` reduced last (parent operation 16:24, in the weaklyReferenced tail), a clone typed with `hsk_t.DLY`'s int_typespec; ours mints its own bare constant | the generate-for unrolling (DesignElaboration) reducing the condition through decodeHierPath/hierarchicalSelector, the range then reusing the object — residue |
| E. returned constants of an evaluated function | const_func_case_chain | the return statements' constants in the package's elaborated function listing (`return 32` 12:19, every case item the fold reached; the never-reached `default: return 0` stays bare) typed with the function's return int_typespec | ExprEval.cpp:8277-8288 (evalStmt return_stmt: reduceStmtExpr hands the constant back as itself, setValueInInstance on the function name types it in place); needs a model of which statements Surelog's evaluator reached — residue |
| F. typedef bound reading an imported COMPUTED package parameter | param_shadows_wildcard_import | the package `q` listing's `typedef logic [W-1:0] ptr_t`, constant `W` typed with `p::W`'s int_typespec; ours types it when `W`'s value is a literal (grid WI wi01 wi03 equal) and not when it is computed (`$clog2(N)` wi04 wi05 wi09 wi10, `N / 2` wi08) | the substitution site of the package typedef's bound (not located in this pass; pre-r11u code, no r11u switch changes wi01's typing) — residue |
| G. large designs | BlackBePipeInt (constant 2047:16 typed with integer_typespec 1886:2), ibex_tracer (constant 1035:9 typed with logic_typespec 57:13) | not decoded (left per the brief) | — |

## The laws

1. **§ leftoverSrcMemberTs570** (`R11U570_LEFTSRCTS_OFF`, src/ParamEmit.cpp, the
   § patLeftoverOrphanCopy151 copy in the member-leftover drain). A const function evaluated for a
   parameter (`parameter c_t C = mk(B)`) with a body write `r.W = c.W` leaves on the struct
   typedef's member the caller's pattern element as hierarchicalSelector hands it back; the named
   arm (ExprEval.cpp:3953-3977) types that constant with the member typespec of the walked
   pattern operation's OWN struct type (the caller parameter's type, given to the operation by
   ExprEval.cpp:380-397 / 2853-2872), so the leftover carries the SOURCE member's typespec, not
   the written member's (fl04: `logic [15:0]` source into an `int unsigned` member keeps the
   logic_typespec). Ours copied the element without a typespec. The law takes the member
   typespec from the enclosing pattern operation's struct typespec, or, when that operation is
   not reachable (a cast element under a detached call, StructParamFuncBodyFieldCompare), from
   the caller parameter's package typedef (top view); the ref's full name is the enclosing
   pattern operation's ref's (fl01 `p`; empty otherwise, as golden). Abstains when the element
   already has a typespec or no member of that name is found. Grid FL: fl01 fl04 fl05
   NOT_EQUAL -> STRICT_EQUAL; fl03 (literal body write) control, equal on both. Residues fl02
   (positional element), fl06 (parameter-reference element), fl07 (sign-cast element), fl08
   (module-local caller) diverge earlier on another rule on both binaries.

2. **§ patNestedMemberReadInPlaceTs570** (`R11U570_NESTEDMEMBERTS_OFF`, src/ModuleEmit.cpp,
   `stampInPlace498`). The depth-two read `P.a.b` in a parameter initializer of an instance whose
   struct parameter `P` is overridden: hierarchicalSelector walks the instance's param_assign Rhs,
   types the positional nested operation for `a` in place when it has none (ExprEval.cpp:
   4049-4066), recurses, and types its positional constant operand for `b` in place
   (ExprEval.cpp:3994-4008, bIndex from the operation's struct typespec, :3860-3880). Extends
   § patMemberReadInPlaceTs498 (same scan, same abstentions) from depth one to depth two.
   Measured predicate beyond 498's: the struct parameter must be OVERRIDDEN at the instance —
   ng01 (module), ng05 (interface), ng08 (unpacked) typed in golden; ng02, ng07, ng09 (default
   value) bare in golden, and the first build without the condition regressed
   iface_scalar_localparam and iface_struct_field_partsel (default value, unpacked), which the
   condition restores. Grid NG: ng01 ng05 NOT_EQUAL -> STRICT_EQUAL; ng03 (depth one) control.
   Residues ng02 ng04 ng06 ng07 ng09 (an earlier divergence of the pattern operation itself, on
   both binaries), ng08 (an earlier divergence, golden-only ref absent; the law's stamp there is
   golden's).

## After the laws (next layer of the moved tests)

- StructParamPatternInitCast: `Cfg.XLEN'(1)` (35:14) — golden keeps the cast operation with a
  logic_typespec, ours folds it to a constant of size 1000000 (the census head "golden
  operation, ours constant", pass 569's).
- StructParamFuncBodyFieldCompare: the same cast at 47:14 — golden's cast typespec is a
  logic_typespec [63:0], ours a void_typespec.
- GenForIfaceLocalparamNestedGen: see the gate section.

## Gate

Full gate (`tests/sweep.sh`, all five stages) on the final binary: exit 0, `regressions=0` on
every stage (probe, surelog, uhdm2rtlil, downstream, sv-tests).

- Probe: 37 conversions, 12 changes, 168 new rows (this pass's 7 cases, all EQUAL, plus 161 of
  passes 565-567). Seven conversions are the movers of passes 566 and 567 on the base
  (r10v103repro v103_c5_slots, r10vbuvm24repro gv24i, r11u401repro ea03_lead, v11u401repro
  vs04_two_lead, v11u441repro va05 and vu09, r11u424repro UI/ui11). The other 30 conversions
  and all 12 changes are § leftoverSrcMemberTs570: the formal member read leftover grids of
  earlier passes (r11u151struct D, r11u159verify dd, r11u167repro fs/pc, r11u173verify fb,
  r11u242repro F, r11v167repro fb, v11u210repro M/vm02, v11u242repro Z). With
  `R11U570_LEFTSRCTS_OFF=1` those 57 rows read exactly as the baseline. Each change is
  NOT_EQUAL -> STRICT_NOTEQUAL (fullname, depth or value). These rows were not predicted by name
  before the gate (the shape scan covered only the nested reads); all of them move toward golden.
- Surelog: 3 conversions, uhdm2rtlil: 7 conversions, all of them movers of passes 565-567 on the
  base (UnitScopeReferences, lrm_unit_scope, ConfigInDesignSource testflags, lrm_config_block
  testflags, ibex_ex_block, ibex_prefetch_buffer). No target row changes status: the three moved
  targets stop at a later layer (above). Downstream and sv-tests unchanged.
- Switch-off identity: `R11U570_OFF=1` writes the pristine binary's bytes on every grid case,
  the target sources and the regression rows of the first build (36 sources).
