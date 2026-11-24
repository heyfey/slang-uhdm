# v11u531: verification of pass 531 (§ patMemberPortListKeepsRef531, § tfLocalDimSizeSymbolic531, § modArrSizeFormSymbolic531, § tfLocalArrSignedElemSpan531)

Verifier pass of r11u531. Implementer base 65303aebf; rebased onto b1f8cc091 (pass 529 landed) with no
conflict. Binaries: pristine 65303aebf (md5 bf42f688), r11u531 at 65303aebf (md5 a960641a), pristine
b1f8cc091 (md5 fd746bd4), final = b1f8cc091 + r11u531 + the two verifier fixes (md5 654943f1).
Direction: golden = Surelog v1.88.

## Verdict: ACCEPT-WITH-FIX

No pristine-right, patched-wrong cell on 98 grid cases. One law is wrong where the implementer did not
measure it, and one claimed residue was cheap enough to take:

1. **§ tfLocalArrSignedElemSpan531 was the wrong rule.** It extended the span of any written signing on
   `int` only. The Surelog site the implementer did not find is CompileType.cpp:1183-1216
   (compileBuiltinTypespec): every integer atom is spanned `populateCoreMembers(type, isSigned ? type :
   sign, var)`. So the span runs through the signing keyword only when it is `unsigned`, for `int`,
   `integer`, `byte`, `shortint` and `longint`. `time` (:1218-1222) never takes it. Measured: `int signed`
   spans `int` only (golden 3:5-3:8; the r11u531 binary wrote 3:5-3:15, vf05). `byte`, `shortint`,
   `longint` and `integer unsigned` span through `unsigned` (vf06-vf09). The fix (TaskFuncEmit.cpp, inside
   the law's own guard, `fixOn(531, "R11V531_SIGNSPAN_OFF")` restores the implementer's condition) takes
   vf05-vf09 from STRICT endcol(4) to EQUAL.
2. **Residue taken: § modArrEmptyConnPort531v** (ModuleEmit.cpp emitModuleArray,
   `lawFixOn(531, "R11V531_EMPTYPORT_OFF")`). A named empty connection `.y()` of a module array keeps a
   nameless broadcast port that spans `.y()` and has no HighConn. Ours dropped it together with the missing
   actual. This is InstArraySizeExpr's last diff. vm10, vm13 and vm16 go from NOT_EQUAL to EQUAL; the
   positional control vm14 is unchanged. It is limited to module arrays outside a generate block (vm15 in
   a generate block is NOT_EQUAL on both binaries, and its bytes are unchanged).

The patch touches only src/ExprEmit.cpp, src/ModuleEmit.cpp, src/TaskFuncEmit.cpp, src/TypeEmit.cpp,
tests/LAWS.md and the pass's own directories. It does not edit results/ or dispatch a fenced test.

## Reproduction (implementer's grid, 41 cases)

Every cell reads as the implementer tabled it, at 65303aebf and at b1f8cc091 alike:
- EQUAL on the law binary: sp s01 s02 s05 s06 s10-s14 s16-s19, fl f01-f04 f06 f07 f09 f10 f13, ma m01-m05 m07.
- EQUAL on both binaries (the controls): s07, s08, s15, m06, g03.
- NOT_EQUAL on both binaries (residues): s03, s04, f08, f12, g01, g02, g04, g05.

## Attack grid (tools/probe/v11u531repro/cases; the moved cells are under tests/probe/v11u531repro/cases)

pristine b1f8cc091 -> final binary.

| case | shape | pristine | final | note |
|---|---|---|---|---|
| vp08 | two instances, one overridden | NOT_EQUAL | EQUAL | moved |
| vp09 | interface with `#(...)` | NOT_EQUAL | EQUAL | moved |
| vp11 | `import p::*` header, package typedef, member reading a package parameter | NOT_EQUAL | EQUAL | moved |
| vp13 | top with a port list, no instance | NOT_EQUAL | EQUAL | moved |
| vp14 | `int` members | NOT_EQUAL | EQUAL | moved |
| vp16 | program with `#(...)` | NOT_EQUAL | EQUAL | moved |
| vp18 | `parameter B = A` default read by the pattern | NOT_EQUAL | EQUAL | moved |
| vp02 / vp15 | pattern in a function body / always_comb | EQUAL | EQUAL | law does not fire (md5 unchanged), moved |
| vp05 / vp06 | member expression `A + 1` / `default: A` | EQUAL | EQUAL | outside the bare-ref arm, moved |
| vp10 | no port list, body parameter | EQUAL | EQUAL | abstains (RULE 1 kept), moved |
| vp04 | nested pattern `'{a: '{x: A}}` | NOT_EQUAL | NOT_EQUAL | law fires; definition view equal now, residue: an elaborated-view object golden lacks |
| vp07 | `parameter type T = s_t`, `T S = '{a: A}` | NOT_EQUAL | NOT_EQUAL | law fires; residue: struct_typespec(s_t) |
| vp12 | packed array of struct pattern | NOT_EQUAL | NOT_EQUAL | law fires; residue: packed_array_typespec (first diff unchanged) |
| vp17 | unpacked struct | NOT_EQUAL | NOT_EQUAL | law fires; residue: module_inst (first diff unchanged) |
| vp01 / vp03 | cast in an assign / localparam in a generate block | NOT_EQUAL | NOT_EQUAL | law does not fire (md5 unchanged); residue |
| vf05 | `int signed p [R]` | NOT_EQUAL | EQUAL | r11u531 binary: STRICT endcol(4); verifier fix 1; moved |
| vf06 / vf07 / vf08 / vf09 | `byte` / `shortint` (literal size) / `longint` / `integer unsigned` | NOT_EQUAL (vf07 STRICT endcol) | EQUAL | r11u531 binary: STRICT endcol(4); verifier fix 1; moved |
| vf23 | task, `int unsigned p [2][3]` | STRICT endcol | EQUAL | span law, moved |
| vf15 | static function, initializer `'{default: 0}` | NOT_EQUAL | EQUAL | moved |
| vf17 | `int p [2][R]` | NOT_EQUAL | EQUAL | moved |
| vf18 | `[R+W/2]` | NOT_EQUAL | EQUAL | moved |
| vf19 | two instances, one overridden | NOT_EQUAL | EQUAL | moved; downstream EQUIVALENT -> IDENTICAL |
| vf20 | task, `logic [7:0] p [(R)]` | NOT_EQUAL | EQUAL | moved |
| vf11 | packed local `logic [R-1:0]` | EQUAL | EQUAL | abstains, moved |
| vf01 | program function | NOT_EQUAL | NOT_EQUAL | law fires; ref_obj diff gone, residue: program (elaborated) |
| vf10 | `logic signed [7:0] p [R]` | NOT_EQUAL | NOT_EQUAL | law fires; residue: logic_typespec |
| vf16 | typedef'd element `w_t p [R]` | NOT_EQUAL | NOT_EQUAL | law fires; residue: logic_typespec(w_t) |
| vf02 / vf03 | class method in a module (module R) / package class (class R) | NOT_EQUAL | NOT_EQUAL | dim law abstains; golden keeps a bare ref_obj R (residue, same shape as the law) |
| vf04 | `[$bits(T)]` | NOT_EQUAL | NOT_EQUAL | abstains; residue: sys_func_call |
| vf12 | range form `[0:R-1]` | NOT_EQUAL | NOT_EQUAL | outside the size arm; residue: operation |
| vf13 | local in a named block inside the function | NOT_EQUAL | NOT_EQUAL | abstains (md5 unchanged); residue |
| vf14 | function-local localparam R | NOT_EQUAL | NOT_EQUAL | abstains; golden ref_obj R is bound to an implicit logic_net work@top.R (residue) |
| vf21 | generate-block function | NOT_EQUAL | NOT_EQUAL | abstains (as f12) |
| vf22 | $unit parameter | NOT_EQUAL | NOT_EQUAL | abstains; golden ref_obj UR is bound to the parameter (residue) |
| vm04 | `[$clog2(N)]` | NOT_EQUAL | EQUAL | moved |
| vm05 | two instances, one overridden | NOT_EQUAL | EQUAL | moved |
| vm07 | `[(N)]` | NOT_EQUAL | EQUAL | moved |
| vm09 | $unit parameter size | NOT_EQUAL | EQUAL | moved |
| vm11 | `[N-M]` | NOT_EQUAL | EQUAL | moved |
| vm10 / vm13 / vm16 | `.y()` / `.a(), .b()` / overridden child with `.y()` | NOT_EQUAL | EQUAL | verifier fix 2, moved |
| vm14 | positional `(a, )` | EQUAL | EQUAL | fix 2 abstains, moved |
| vm01 / vm12 | ranged form / generate for | EQUAL | EQUAL | abstains, moved |
| vm03 | `[p::N]` | NOT_EQUAL | NOT_EQUAL | law fires; first diff unchanged (constant), residue |
| vm08 | `I a1[N][2]` | NOT_EQUAL | NOT_EQUAL | law fires; residue moved on to module_inst |
| vm02 / vm15 | generate-block array | NOT_EQUAL | NOT_EQUAL | abstains (md5 unchanged) |
| vm06 | interface array inside an interface | NOT_EQUAL | NOT_EQUAL | abstains (md5 unchanged) |

35 cases moved to tests/probe/v11u531repro/cases (vp 12, vf 12, vm 11). Each has a LAW file. 22 stay here
as residues.

Downstream (uhdm2rtlil plugin, all 98 grid cases as a corpus, pristine b1f8cc091 -> final binary):
95 IDENTICAL + 3 EQUIVALENT -> 96 IDENTICAL + 2 EQUIVALENT. vf19 went EQUIVALENT -> IDENTICAL. vf04 and
vm08 stay EQUIVALENT (constant-only, `nohier`). No case moved away.

## Residues, ranked

1. The elaborated pattern member that reads a `'0` parameter (s03, s04): golden has `BIN:0`, decompile
   `<w>'b0`, constType 3; ours has `UINT:0`. param_struct_pattern_cast_child_const stops here. Not taken,
   because the elaborated pattern-member fold site is not the law's site.
2. Subroutine-local sizes golden keeps symbolic in other shapes: a class method (vf02, a bare ref_obj, the
   law's shape), a function localparam (vf14, ref bound to an implicit net) and a $unit parameter (vf22,
   ref bound to the parameter).
3. Package-parameter sizes: f08 (function local), vm03 (`[p::N]` instance array).
4. Generate-block subroutines and arrays: f12, vf21, vm02, vm15; generate-block function formals g01,
   g02, g04 and g05.
5. Typedef'd or signed-logic elements (vf10, vf16), `$bits` (vf04), range form (vf12), named block
   (vf13), program elaboration (vf01).
6. Pattern shapes past the law: nested (vp04), type parameter (vp07), packed array of struct (vp12),
   unpacked struct (vp17), assign cast (vp01), generate-block localparam (vp03).

## Switch-off identity

- R11U531_OFF=1 against pristine b1f8cc091: 118 of 118 md5-identical (98 grid cases + 20 random EQUAL
  probe cases, seed 531). The verifier fixes are covered: fix 1 sits inside the TFARRSIGNSPAN guard and
  fix 2 is a lawFixOn. Cases whose bytes change when one switch alone is set (of 118): PATPORTLISTREF 25,
  TFLOCALDIMSYM 19, MODARRSIZESYM 14, TFARRSIGNSPAN 25.
- uhdm2rtlil: 20 random names (seed 531), both modes, same work directory with the old output deleted:
  34 of 34 databases are identical between pristine and R11U531_OFF=1.

## Full gate (final binary, base b1f8cc091, against the b1f8cc091 control rows of /tmp/int529)

| stage | rows | moved | detail |
|---|---|---|---|
| probe | 34937 (34870 + 67 new) | 2 toward golden | r11v169repro/cases/pf/pb11 and v11u228repro/cases/FR/d08 go NOT_EQUAL -> EQUAL (both by PATPORTLISTREF: `'{x: (A)}` in a definition with `#(...)`). The 67 new cases (32 r11u531, 35 v11u531) all read EQUAL, strict equal |
| uhdm2rtlil, both modes | 3066 | 2 | func_local_2d_unpacked_array d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:line(1) (as claimed) |
| Surelog suite minus the fenced tests, both modes | 1758 | 4 | CastStructPatternParam d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal (as claimed); InstArraySizeExpr d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal (verifier fix 2) |
| sv-tests | 2346 | 0 | |
| downstream | 1533 | 0 | verdict per row identical to control |

No row moved away from golden.
