# v11u520 — verification of pass 520 (four laws for the last open v1.88 sv-tests rows)

Base 6a1c95e87 (v1.88 matrix, passes 494-517 landed) for every measurement below, then rebased onto
cf86e76e6 (+ pass 519) for the delivered patch (section "Rebase"). Implementer patch /tmp/r11u520.patch
(made against 0543368e9) applied with `git apply -3`; verified patch /tmp/r11u520.verified.patch =
`git diff cf86e76e6` of this tree. Binaries: pristine = the master's pris_6a1c95e87.bin; implementer =
this tree after the conflict resolution alone; verified = this tree (Release, in-tree deps, frozen
copies). Verdict = uhdm-cmp, then uhdm-strictcmp; golden = Surelog v1.88 with the check_probe.py arguments.
Direction in every diff: golden first, ours second.

## Verdict: ACCEPT-WITH-FIX

Every implementer number reproduces at 6a1c95e87: grid PB b01-b17, b20-b22 and UA u01 u02 u06 u07 u09 c01
NOT_EQUAL -> EQUAL (26), c03 c04 c05 EQUAL both, the 10 tools residues NOT_EQUAL both; sv-tests utd-sv
ctu_jtag_id, ctu_mask_id, generic/typedef/typedef_test_18 DIFFERENT -> EQUAL; probe movers r11u48repro
h17 h18, r11u432repro UP/up02, r11u414repro RM/rm01 -> EQUAL, r11u113repro b/b26_unit_ius -> STRICT_NOTEQUAL
(fullname). No cell went pristine-EQUAL -> patched-not-EQUAL on the grid, the attack grid or any gate
stage. One wrong object on a pristine-wrong cell (fixed: ELEMW) and three law boundaries extended
(ASC, NEGIDX, UNPACKDIM; the last is the fx68k residue the brief named).

## Conflict resolution (src/ModuleEmit.cpp, emitContAssigns)

Two hunks conflicted with pass 516 (§ packedTableElemFold516, R11U516_TABLESEL_OFF), none with the
pass 515 CA guard (R11V515_CAFOLD_OFF) or R11V516_SHAREDCA_OFF, which sit in other hunks and are kept
as they were.
1. The `shareCell301` plain-Lhs term: both `!modParamSel520` and `!tableSel516` are kept.
2. The elaborated Rhs fold chain: § packedTableElemFold516's block first, then
   § modParamBitOpFold520's and § modParamSelFold520's, each an independent `if (!rhs && ...)` arm
   behind its own switch. Where both could fire (a select of a packed-array parameter), 516's arm runs
   first; 520's no longer fires on a multi-bit element at all (ELEMW below).

## Verifier fixes (all `fixOn(520, ...)`; R11V520_OFF gives the implementer's bytes)

| fix | switch | site | rule, golden cases |
|---|---|---|---|
| ELEMW | R11V520_ELEMW_OFF | src/ModuleEmit.cpp `modParamBitOp520` operand test and the § modParamSelFold520 bit arm | only a one-bit select is reduceBitSelect's bit. A packed-array parameter's multi-bit element `P[1]` of `logic [1:0][3:0] P` (overridden, so § packedTableElemFold516 abstains) took a 1-bit `1'b0` fold where golden has the 4-bit element BIN:0011 with its typespec (S s10b; with the fix the pristine bytes) |
| ASC | R11V520_ASC_OFF | `modParamBitAt520` (new, src/ModuleEmit.cpp) | UHDM ExprEval reduceBitSelect (templates/ExprEval.cpp:2040-2131) keeps the index UNFLIPPED for an ascending logic range: `binary[k]` of the MSB-first value padded to its size = bit (size-1-k) from the LSB. r11u520 PB b23 (`[1:9] P = 9'b110; P[2]` -> 0, the LSB rule gives 1), S s04 |
| NEGIDX | R11V520_NEGIDX_OFF | same | a negative index wraps the `uint32_t index_val` past the size: BIN:0 (:2127-2130). S s18 `[3:-4] P`, `P[-2]` -> golden 1'b0; the case's remaining diff is the pre-existing range constant of `-4` (UINT:65532 vs 0, STRICT value) |
| UNPACKDIM | R11V520_UNPACKDIM_OFF (under R11U520_UNITBOUND_OFF) | src/TypeEmit.cpp end of `buildUnpackedRanges` | the same v1.88 lookup (CompileExpression.cpp:3774-3806, Surelog 6db44ea204) compiles an UNPACKED dimension of a module net or variable: a bare `$unit` parameter as `[K]` or as a `[l:r]` bound is the clone of the parameter's Rhs constant (its size, ref_typespec named by the declaration's full name onto the parameter's typespec), where v1.87 folded it untyped at 64 (§ unitParamSizeDimWide432's reading). Only a bound the builder already folded to a constant is replaced. r11u520 UA c02, U u10 u10b, tests/probe r11u432repro UD ud01 ud03 ud04 ud05 ud08 (control NOT_EQUAL -> EQUAL), and sv-tests fx68k's `nRam[NANO_DEPTH]` (its first diff moves on, below) |

Tried and dropped: an interface-instance arm for § modParamSelFold520 / § modParamBitOpFold520. Golden folds
the interface cells too (S s08, O o11), but the elaborated interface cont_assigns are written by the
interface listing code (src/ModuleEmit.cpp, the `noDefCas88` path), not emitContAssigns, so the arm was dead;
removed, both cases are residues.

## Attack grid (tools/probe/v11u520repro/cases, 77 cases + r11u516 P p07; pristine 6a1c95e87 -> verified)

Axes: S parameter selects (signed, int/integer/bit/logic typed, packed struct, enum, ascending bit and
part, negative range, variable index, indexed part, x/z value, expression init, defparam, two-level
hierarchy, two instances with an override, header parameter, packed array element with and without an
override, net declaration assignment, concatenation Rhs, generate loop and if, interface, package);
O bit-op trees (~, ~^, mixed ^ & |, nesting, three operands, a literal operand, `+`, two parameters,
range Lhs, variable Lhs, part-select operands, override, interface, generate scope); U `$unit` bounds
(port, net, variable with init, ascending, typed/localparam/sized/hex/expression/negative values, shadowed by
a module parameter, `$unit::K`, both bounds, two modules, a child instance, function local, interface,
unpacked `[K:0]` and `[K]`, struct members unpacked and packed, `$unit` typedef element).

| pristine | verified | n | cases |
|---|---|---|---|
| NOT_EQUAL | EQUAL | 39 | O o02 o03 o05 o06 o09 o13 o15 o16 o17 o18; S s02 s04 s16 s17 s20 s21 s22 s23 s24 s26 s28 s29 s32 s33; U u04 u06 u07 u08 u10 u10b u11 u12 u18 u20 u21 u23 u24 u26; r11u516 P p07 |
| NOT_EQUAL | STRICT_NOTEQUAL | 4 | S s18 (value), U u01 (fullname), u19 (fullname), u22 (endcol) |
| EQUAL | EQUAL | 6 | O o08 o10, S s06 s09, U u02 u16 (controls) |
| STRICT | STRICT | 1 | U u13 (file, pre-existing) |
| NOT_EQUAL | NOT_EQUAL | 28 | residues below |
| EQUAL | not EQUAL | 0 | no break |

The 50 EQUAL/STRICT cells are gate cases under tests/probe/v11u520repro/cases/{S,O,U,X} with LAW files
(X/p07_vec_bit moved from tools/probe/r11u516repro/cases/P, its only copy); the implementer's b23 and c02
moved to tests/probe/r11u520repro/cases. The r11u432repro UD cases that convert carry
`unitParamBoundKeepsTs520` as a second LAW line. Stage-2 grid (every tools/probe case of r11u515,
v11u515, r11u516, v11u516, r11u520, v11u520; 192 cases): one move, r11u516 P p07 NOT_EQUAL -> EQUAL; none away.

## Residues, ranked (first differing object; none a pristine-right cell)

1. Interface home (S s08, O o11; implementer's abstain): golden folds the interface instance's cont_assign
   (BIN 1'b1 at the value / UINT:0 64-bit); the interface listing path keeps the shared cell.
2. Generate scope (S s07 s27, O o12, r11u520 b18): golden folds the gen-scope cell's Rhs to the same
   BIN; ours the def bit_select. tests/probe r11u432 UD ud06 (gen-scope unpacked dim) stays NOT_EQUAL.
3. Other operand shapes (golden folds, ours abstains): `~P[1]` (o01), `~(..)` (o04), literal operand (o07),
   `+` (o14), `{P[1],P[0]}` (s30), `Q = P; Q[1]` (s31), indexed `P[2+:2]` (s12), expression init (s13),
   x/z value (s15), net declaration assignment (s25).
4. Value-typing faces, pre-existing: signed (s01 INT:-91 vs 165), struct/enum (s03 s34), defparam
   param_assign type (s14), packed array table forms (s10 s10c s10d, pass 516's residue 3).
5. `$unit`: packed struct member (u03, implementer's u05), child instance elaborated bound (u09), interface
   variable (u14), `$unit::K` (u17), sized `[3:0] K = 4'd7` (u25: golden types K int_typespec).
6. sv-tests generated/fx68k: the nRam dimension is now golden's; the first diff moved to fx68kAlu.sv 172:19,
   the port actual `(oper != OP_SBCD)` reading a `$unit` localparam in an elaborated child: golden the clone
   (size 32, ref_typespec work@fx68k.excUnit.alu.aluCorf.bAdd onto the int_typespec), ours UINT size 64 untyped.
   A `$unit` parameter read inside an expression is a law of its own.
7. sv-tests generated/scr1: unchanged (cross-root-file `$unit` parameter, golden INT:11 size 64 at 36:16-36:35,
   ours the `W-1` operation over an unbound ref_obj); needs the v1.87 cross-file laws retired for v1.88.
8. rggen (design-level order), hdlconvertor p489 (pass 514's continuation-port decode): unchanged.

## Switch-off identity (6a1c95e87; grid 134 + 20 random probe cases seed 5202 + 20 random uhdm2rtlil names
seed 5201 both modes = 154 + 38 databases, same work directories, old output deleted first)

- R11U520_OFF=1 on the verified binary = pristine: 0 of 192 databases differ.
- The four implementer switches together = pristine: 0 differ.
- R11V520_OFF=1 on the verified binary = the implementer's binary: 0 differ.
- Each switch alone vs the verified binary (databases changed, of 154): MODPARAMSEL 37, MODPARAMOP 15,
  UNITBOUND 24, MEMBERDIM 8, ELEMW 1 (s10b), NEGIDX 1 (s18), ASC 2 (b23, s04), UNPACKDIM 9.
- Verified vs pristine: 81 of 154 grid/probe databases, 0 of 38 uhdm2rtlil databases.

## Gate (verified binary at 6a1c95e87 vs the master's control rows at 6a1c95e87)

Fenced names dropped by word boundary inside the filter scripts before dispatch (probe, uhdm2rtlil, Surelog
suite, sv-tests, downstream).

| stage | rows | toward | away |
|---|---|---|---|
| probe (tests/probe) | 34067 common + 80 new | 18: r11u48 h17 h18, r11u414 RM/rm01, r11u431 US/us01 us03, r11u432 UD/ud01 ud03 ud04 ud05 ud08, UP/up02, r11u436 IU/iu15, v11u432 VD/vd06 vd08, v11u436 VD/vd07 vd08 vd11 -> EQUAL; r11u113 b/b26_unit_ius -> STRICT_NOTEQUAL fullname | 0 |
| new probe cases | r11u520repro 31 EQUAL, v11u520repro 44 EQUAL + 5 STRICT_NOTEQUAL (s18 value, u01 fullname, u13 file, u19 fullname, u22 endcol) | | |
| uhdm2rtlil, both modes | 3066 | 0 | 0 |
| Surelog suite minus fenced, both modes | 1758 | 2: StructRandMember d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal | 0 |
| sv-tests | 2346 | 3: utd-sv ctu_jtag_id, ctu_mask_id, typedef_test_18 DIFFERENT -> EQUAL | 0 (rsd SURELOG_CRASH -> TIMEOUT, Surelog side, machine load) |
| downstream (uhdm2rtlil plugin, --jobs 2, EQUIV_MEM_GB=6) | 1533 | 0 | 0 (IDENTICAL 1327, EQUIVALENT 81, DIVERGENT 35, STATUS_DIFF 22, SLANG_REJECT 66, SURELOG_FAIL 2 = control) |

Rows to promote (from the landing gate): the 18 probe rows and 3 sv-tests rows above, Surelog
StructRandMember default/testflags. Not in the implementer's claim: 13 probe rows (all but h17 h18 up02 rm01 b26; which law moves each
was not traced) and StructRandMember.

## Rebase onto cf86e76e6 (+ pass 519)

`git diff 6a1c95e87` of the verified tree applied to cf86e76e6 with `git apply -3`: every src hunk clean;
tests/LAWS.md taken from cf86e76e6 and regenerated. Rebuilt (Release, in-tree deps). Against the master's
control rows at cf86e76e6 (/tmp/int519) and its pristine /tmp/pris_cf86e76e6.bin:

| set | rows | result |
|---|---|---|
| every tests/probe case of r11u515, v11u515, r11u516, v11u516, r11u519, v11u519, r11u520, v11u520 + the 18 probe stage movers + r11u432 UD/UP | 389 | 0 away; the same 18 rows toward (17 -> EQUAL, b26_unit_ius -> STRICT_NOTEQUAL fullname); r11u432 UD/ud06 NOT_EQUAL as before; the 81 new cases 76 EQUAL + 5 STRICT_NOTEQUAL as at 6a1c95e87 |
| R11U520_OFF=1 vs the pristine cf86e76e6 binary, same 389 databases | 389 | 0 differ |
| sv-tests ctu_jtag_id, ctu_mask_id, typedef_test_18 | 3 | DIFFERENT -> EQUAL strict equal |
| sv-tests fx68k, scr1, hdlconvertor p489 | 3 | DIFFERENT (control DIFFERENT) |
| Surelog StructRandMember d/t | 2 | CMP_NOTEQUAL -> CMP_EQUAL strict equal |

The full stages at cf86e76e6 were not re-run here (the landing gate runs them).
