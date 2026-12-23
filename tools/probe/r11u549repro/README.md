# r11u549repro — function-body fill literals and interface-typedef function locals (census549)

Implementer pass 549. Started at base 63dd0f712 and rebased onto 66be64101 (pass 545 landed) before
the final measurement. No independent verifier has run yet.
Direction in every note: LHS / golden = Surelog, RHS = ours.

## Census

`census549.py` (census545.py pointed at the control /tmp/int546 at 63dd0f712, plus the table
writer) ranks 525 rows: 427 CMP_NOTEQUAL and 98 STRICT_NOTEQUAL, in 159 heads. The table is in
`census549.md`. Excluded up front: the rows that passes 545, 547 and 548 claim (their READMEs) and
stamped_gen_param. Most heads with 4 or more rows split into one mechanism per test. This pass took
two sub-clusters that share a decoded Surelog rule:

- rank 1 (constant/constant `|vpiDecompile`, golden `'1`/`'0` at size -1, ours sized):
  func_formal_struct_field_select_rmw, func_local_dyn_indexed_partsel_write,
  func_local_packed2d_outer_partselect.
- rank 9 (logic_net / <null> under module_inst, golden has a minted wire):
  func_zero_arg_reads_signal, iface_port_typedef_func_local_member.

## Laws

| law | switch | site | rule |
|---|---|---|---|
| § fillSelLhsKeepsUnsized549 | R11U549_FILLSELLHS_OFF | src/ExprEmit.cpp, the function-body fill of an assignment's unbased-unsized Rhs | The base rule sizes `'0`/`'1` in a module function that is called as a continuous assignment's direct Rhs. That sizing is ExprEval's evalFunc run (UHDM templates/ExprEval.cpp:8155-8165, evalStmt's assignment arm; setValueInInstance's size -1 rewrite at :7849-7874, `size = ExprEval::size(lhsexp)`). A select or member Lhs takes the select arm instead: the bits are written and the literal stays `'1`/-1. The law therefore sizes a whole-variable Lhs only. This is the same gate the parameter-evaluation arm already had (probe t7). |
| § fillCondArmUnreached549 | R11U549_FILLCONDARM_OFF | same site; counter `condArmDepth549` (src/law/LawState.h), raised at the `if`/`case`/pattern-case arms in src/StmtEmit.cpp | evalStmt runs an `if`/`case` arm only when its condition reduces (ExprEval.cpp:8085-8135). An unvalued formal sets invalidValue and the run stops. So the base rule abstains inside an arm, and § evalFuncUnsizedFill516 still fills the arms a run reaches. |
| § subLocalRefVarImplicitNet549 | R11U549_SUBLOCALNET_OFF | src/ExprEmit.cpp, § vifTdRefVarLocalImplicitNet481's gate | § 481 mints a wire for a module-subroutine BLOCK local that is a ref_var. This law also mints it for a local declared in the task or function itself. UhdmWriter::lateBinding's `uhdmfunction`/`uhdmtask` arms skip a ref_var among the subroutine's Variables() (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:3475-3479, `if (decl->UhdmType() == uhdmref_var) continue;`), and the walk ends at the module-level mint (UhdmWriter.cpp:4066-4085). Golden: `hdr_t header; header = hdr_t'(data);` gives logic_net work@child.header at 18:5. |

With no switch set, every law fires. `R11U549_OFF` drops the whole pass.

## Grid (63dd0f712 and 66be64101 pristine binaries against this patch; cmp / strict)

| case | shape | pristine | patched |
|---|---|---|---|
| F/f01 | `b[i] = '1` in a function, runtime argument | NE | EQ / type(1) |
| F/f02 | `b[3:1] = '1` | NE | EQ / EQ |
| F/f03 | `case (k)` arms `b = '1` / `b = '0`, runtime k | NE | EQ / EQ |
| F/f04 | `r.hi = '1` member | NE | NE (residue) |
| F/f05 | always_comb part-select (control) | EQ | EQ |
| F/f06 | `b[i] = '1`, constant call | NE | NE (residue) |
| F/f07 | `m[3:1] = '0` on 2-D packed | NE | EQ / EQ |
| F/f08 | function never called (control) | EQ | EQ |
| F/f09 | case arm a constant call reaches | NE | NE (residue) |
| F/f10 | whole `c = '1` in a for body (control) | EQ | EQ |
| F/f11 | `if (P == 1) b = '1` | NE | EQ / EQ |
| F/f12 | if/else arms, runtime condition | NE | EQ / EQ |
| G/g01 | function local `hdr_t h` (interface typedef), `h = ...; return h.a` | NE | EQ / fullname(12) |
| G/g02 | the same local in a begin block (§ 481's shape) | NE | NE (residue) |
| G/g03 | two whole writes, whole read | NE | EQ / fullname(14) |
| G/g04 | task local | NE | EQ / fullname(12) |
| G/g05 | local read in an if condition | NE | EQ / fullname(12) |
| G/g06 | module signal `h` of the same name | NE | NE (residue) |
| G/g07 | beside a plain typedef local | NE | EQ / fullname(12) |

No cell is pristine-right and patched-wrong. The cases that read EQUAL or STRICT_NOTEQUAL were
moved to tests/probe/r11u549repro/cases (14 cases, each with a LAW file). On the worktree's
check_probe they read EQUAL 8 and STRICT_NOTEQUAL 6 (f01 type(1); g01, g03, g04, g05, g07 fullname).
The fullname residue of G is the interface-typedef struct_typespec copy: golden's parent is
module_inst work@child, ours is interface_inst work@types. No law here touches it.

Residues, each with its first differing object:
- f04: the struct-member write `r.lo = i` leaves the evaluator's actual on the typespec member
  (§ memberActualLeak).
- f06, f09: the folded call's returned object is the stored variable's constant. Golden has
  `00000100` / `11111111` BIN at the literal's span; ours mints UINT.
- g02: the block-local ref_var. Golden is ref_var, ours is struct_var, at function > begin.
- g06: golden binds the subroutine local's Lhs to the module's same-named logic_net. § 481 abstains
  there.

## Movers

Predicted before measuring: the three rank-1 rows and the two rank-9 rows. Nothing else in the
Surelog suite, the probe set or sv-tests.

Measured with binary 66be64101 + this patch, against the control /tmp/int545:

| stage | selection | rows | changed |
|---|---|---|---|
| uhdm2rtlil, --mode both | the 273 tests whose sources hold a function or task (sel549.py), 60 random CMP_EQUAL tests and the targets: 333 tests | 666 | 8 |
| Surelog suite, --mode both | every judged test (fenced names dropped) | 1124 | 0 |
| probe | 300 random cases plus every case with a function and an unbased fill or an interface typedef: 647 cases | 647 | 0 |
| sv-tests | 40 random rows | 40 | 0 (regressions 0) |

The 8 changed rows:

    func_formal_struct_field_select_rmw  d/t  CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:fullname(4)
    func_local_dyn_indexed_partsel_write d/t  CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:type(1)
    func_local_packed2d_outer_partselect d/t  CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:type(1)
    func_zero_arg_reads_signal           d/t  CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:fullname(5)

iface_port_typedef_func_local_member d/t stays CMP_NOTEQUAL. Its head moved past the minted `h`
to the module net `n` of the interface typedef `nib_t`, the next layer.
