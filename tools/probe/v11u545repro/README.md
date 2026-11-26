# v11u545: adversarial verification of pass 545 (three laws on constant values)

Verifier pass of r11u545 (tools/probe/r11u545repro/README.md).  Base 63dd0f712 (passes 494-546
landed), the implementer's patch applied.  Direction in every note: golden = Surelog v1.88; ours =
slang-uhdm.

## Verdict

ACCEPT-WITH-FIX.  Every number of the implementer's README reproduces; no cell of the implementer's
grid or of the attack grid goes from pristine-right to patched-wrong.  The fix: the constant that
§ caTernLitArmKept545 (whole-signal Lhs) and § uarSelLeafLitForm545 install was sized to the Lhs
for every literal form, where writeCont_assign hands it to CompileHelper::adjustSize, which
keeps a DEC literal's size, keeps a BIN literal's size onto a wider Lhs, truncates a BIN literal
onto a narrower logic Lhs, x/z-extends a BIN literal with x/z digits onto a wider Lhs, and masks an
unsized decimal to the Lhs width.  26 attack cells were wrong on the implementer's binary for that
reason (pristine wrong as well) and read EQUAL with the fix.

## Citations

| citation | read at the pinned Surelog | holds |
|---|---|---|
| third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:6802-6805 | reduceBitSelect, vpiAssignmentPatternOp arm: `result = ops->at(index_val)` | yes |
| ExprEval.cpp:5174-5200 | vpiConditionOp arm: `the_val_is_sized_const` (size > 0) returns the arm itself; only size 0 or non-constant arms are re-made as `INT:` size 64 | yes |
| third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4677-4699 | tagged-pattern compile: `ownParam` = the name is a parameter of the component AND the component has at least one port parameter (`isPortParam`); otherwise getValue(Reduce::Yes) substitutes | yes, with a nuance: the condition is "has a port parameter", not "has a `#(...)` list".  `module top #() ...` (an empty list) has no port parameter, so Surelog substitutes and the law keeps the ref; the attack case D d01 reads EQUAL on both binaries anyway (the elaborated value is the same object shape), so no fix was needed |
| CompileExpression.cpp:1144-1150 | these lines are the package arm's pattern expansion; the `clone_tree(param->Rhs())` re-parented at the param_assign is at :1157-1158 (package arm) and :1371-1372 (the component arm a module parameter takes) | the range is off; the mechanism holds |
| CompileModule.cpp:756-785 | body `parameter` / `localparam` declarations compiled with port_param = false | yes |
| third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2162 | writeCont_assign: `rhstmp = m_helper.adjustSize(tps, ..., (constant*)rhstmp, true)` | yes; adjustSize (CompileHelper.cpp:4376-4614) does more than size the constant to the Lhs, which is the fix below |

## Reproduction (63dd0f712; pristine 95bb1563..., implementer 2e5fab86..., verified 449deb69...)

Implementer grid, 71 cases, classified on the pristine and the implementer binary: 30 move to
EQ/EQ, 19 controls EQ/EQ on both, 22 residues; per case exactly the README's table (T 7 / A 2 / D 5
/ E 16 moved).  The 42 tests/probe/r11u545repro cases read EQ/EQ.  uhdm2rtlil:
genscope_param_table d/t and ibex_alu d/t CMP_NOTEQUAL -> CMP_EQUAL, ibex_ex_block d/t CMP_NOTEQUAL
-> STRICT_NOTEQUAL differ:fullname(8), reproduced on the verified binary.  Gate numbers below.

## Switch-off identity

| run | cases | differ from pristine |
|---|---|---|
| R11U545_OFF=1 (verified binary), implementer grid + attack grid | 239 | 0 |
| the three R11U545_*_OFF switches together, same cases | 239 | 0 |
| R11U545_OFF=1, 20 random tests/probe cases (scripts/check_probe.py) | 20 | 0 |
| R11U545_OFF=1, 20 uhdm2rtlil tests x 2 modes (17 random + the 3 movers) | 40 | 0 |

R11V545_OFF=1 and R11V545_ADJSIZE_OFF=1 each give the implementer binary's bytes on all 239 grid
cases (0 differ).  Each law switch alone reverts only its own cells (UARLEAFLIT 59, OWNPATSUBST 25,
TERNLITARM 61 cases differ from the verified binary).

## The fix (R11V545_ADJSIZE_OFF, src/ModuleEmit.cpp `adjSize545`)

CompileHelper::adjustSize (third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4376-4614)
against the Lhs typespec, as measured on grids G and H:

| arm / leaf | Lhs | golden | cases |
|---|---|---|---|
| any | implicit net (no typespec) | unchanged (:4384) | - |
| BIN with x/z, narrower than Lhs | any | x/z-extended to its own width, then zero-extended: `4'bx` -> `8'b0000xxxx`, a clone with no parent (:4421-4451) | G g03, g10 |
| HEX/OCT/DEC with x/z | any | unchanged (get_value invalid) | H h25 |
| UINT (unsized decimal) | any | masked to the Lhs width: `17` onto 4 bits -> UINT:1 (:4458-4470); the written 64-bit digits, not slang's 32-bit truncation | G g18, F f12, f28 |
| BIN | logic / reg / net, narrower | the low W digits, decompile the bare digits: `8'b1010_0101` -> `0101` (:4500-4510) | G g02, g20; H h05, h14, h16, h17 |
| BIN | int | size min(o, W) | H h11, h29 |
| BIN | logic wider, bit, struct, byte | unchanged | G g08, g09, g17; H h07, h12, h30 |
| DEC | any | own size kept (:4397-4400) | G g01, g06, g12, g15; H h06, h08 |
| HEX / OCT | any | size W | G g13, g14, g16; H h09, h10, h27; U u24 |

At the § uarSelLeafLitForm545 sites the leaf is first given the element's width (a leaf with x/z
digits skips the module fold's re-derive, H h14).  A signed BIN literal (two's-complement rewrite
onto an int typespec, G g04, g11) and a literal wider than 64 bits keep the law's size W.

## Attack grid (cases tests/probe/v11u545repro/cases, residues tools/probe/v11u545repro/cases)

pristine -> verified, cmp/strict.  `grid2.sh OUT CASE_DIR...` (this directory) reruns them with
PRIS and PAT set.

| grid | law | cases | moved to EQ/EQ | EQ/EQ on both (controls) | not EQ/EQ |
|---|---|---|---|---|---|
| U | uarSelLeafLitForm545: leaf bases o/h/d/b upper and lower case, signed, x/z, unsized, string, 1-3 dims, variable / parameter index, overridden module parameter, package table, int table, gen-if, wider leaf, default / index patterns, two instances, wire decl | 28 | 13 (u01, u02, u07, u08, u10, u11, u13, u20, u21, u24, u26, u27, u28) | 2 (u09, u18) | u23 NE/NE -> EQ/NE; residues u03, u04, u05, u06, u12, u15, u16, u19, u22, u25 NE/NE; u14, u17 EQ/NE on both |
| H | uarSelLeafLitForm545 + fix: Lhs width and kind against the leaf form, gen-scope twin | 30 | 21 (h01-h12, h14, h16, h17, h18, h25, h26, h27, h29, h30) | - | residues h13, h15, h19, h20, h22, h23, h28 NE/NE; h21, h24 EQ/NE on both |
| D | ownPatParamSubst545: empty `#()`, body `parameter`, `#(...)` with localparam, type-only list, package (explicit, wildcard), overridden body parameter, nested pattern, BIN / int / expression / param-of-param values, two instances, function, task, initial, interface, generate, member keys, in a parameter initializer | 30 | 13 (d02, d06, d07, d08, d11, d12, d13, d14, d15, d22, d24, d27, d29) | 8 (d01, d03, d04, d05, d19, d21, d25, d30) | residues d09, d10, d16, d17, d18, d20, d23, d26, d28 NE/NE |
| E | caTernLitArmKept545 with a ref-obj untaken arm: true/false taken arm, nested, concatenation / parameter / fill arms, Lhs widths, x/z, signed, unsized, port actual, parameter value, generate condition, net decl, instances, overrides, select Lhs, package / localparam condition, 72-bit, parenthesised, interface, gen block | 34 | 2 (e15, e20) | 29 | e04 EQ/NE on both; residues e11, e25 NE/NE |
| F | caTernLitArmKept545 with an operation untaken arm (the law's reach), the same axes | 28 | 22 (f01-f06, f12-f20, f22-f28) | 2 (f07, f21) | f11 EQ/NE on both; residues f08, f09, f10 NE/NE |
| G | caTernLitArmKept545 + fix: arm form x Lhs kind and width | 18 | 16 (g01-g20 except g04, g11) | - | residues g04, g11 NE/NE |

No cell reads pristine-right, verified-wrong.  The fix converts 26 cells that read wrong on the
implementer binary (f12, f28, g01, g02, g03, g06, g08, g09, g10, g12, g15, g17, g18, g20, h05, h09,
h10, h14, h16, h17, h25, h26, h27, h29, h30, u24); it changes no other grid cell's status.
tests/probe/v11u545repro/cases holds the 129 cases that read EQ/EQ (128) or, for U u23,
STRICT_NOTEQUAL (pristine NOT_EQUAL); each has a LAW file.

## Residues (ranked by reach)

1. ownPatParamSubst545, cont_assign in the elaborated view (D d10, d26, d28): golden's elaborated
   cont_assign holds a tagged_pattern whose pattern is the substituted constant; ours writes the
   operation with a bare ref_obj operand (no tagged_pattern) in the elaborated view.  always_comb
   (d27) converts.  Pre-existing; the law only reaches the definition view and procedural code.
2. caTernLitArmKept545 does not reach a ternary in a port actual (F f08), an interface (F f09) or a
   generate block (F f10); pristine and verified identical.
3. uarSelLeafLitForm545, gen-scope twin (H h19, h20, h22, h23): golden re-parents the pattern's own
   leaf at the cont_assign; ours writes a second constant.  Values now agree.
4. Leaf forms the fold does not reach: x/z leaf (U u04, u22), string leaf (U u06), package table
   (U u12 = r11u545 t13), int table with based leaves (H h13), byte Lhs (H h28), default pattern
   (U u16), wire decl (U u25), signed leaves (U u03, H h15).
5. Signed BIN arm onto an int / signed Lhs (G g04, g11): golden rewrites to INT:-6 with an int
   typespec (adjustSize's two's-complement arm).
6. ownPatParamSubst545 abstentions: an expression value (d09), a parameter defined by another
   parameter (d23), a localparam of a generate block (d17), a pattern in a parameter initializer
   (d18), a module localparam read in a generate block (d16), a struct-member key on a cont_assign
   (d20).

## Fence

census545.md and README.md of r11u545repro: 0 lines hold a fenced name (counted by a script that
prints only the count).  Every Surelog-suite row list was built from the control csv with the
fenced names dropped by word boundary inside the script.  One breach of the machine rule, none of
the fence: 12 slang-uhdm / uhdm-cmp / uhdm-strictcmp runs on H h19-h30 against the implementer
binary ran outside the heavy lock while the gate held it.

## Gate (verified binary, 63dd0f712, against the control rows of that base)

Binary 449deb69 (the verified tree); every row compared with the control rows of 63dd0f712.

| stage | rows | moved away | moved toward golden |
|---|---|---|---|
| probe (the worktree's scripts/check_probe.py, all of tests/probe) | 36439 (36268 control + 171 new) | 0 | 62: exactly the 62 conversions the r11u545 README lists |
| new probe cases | 171 | - | r11u545repro 42 EQUAL; v11u545repro 128 EQUAL + U u23 STRICT_NOTEQUAL (pristine NOT_EQUAL) |
| uhdm2rtlil, --mode both, the whole corpus | 3066 | 0 | 6: genscope_param_table d/t, ibex_alu d/t CMP_NOTEQUAL -> CMP_EQUAL; ibex_ex_block d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:fullname(8) |
| Surelog suite, --mode both, the control's names minus the fenced tests | 1758 | 0 | 0 |
| sv-tests, all rows | 2346 | 0 | 0 (identical to the control; against results/golden_svtests.csv the harness lists scr1 EQUAL -> DIFFERENT, rggen SLANG_ONLY -> DIFFERENT and p751 BOTH_REJECT -> SURELOG_ONLY, which the control at this base already reads) |
| downstream (uhdm2rtlil plugin), all rows | 1533 | 0 | 0 (verdict, differs and gate counts identical to the control on every row) |

uhdm2rtlil totals: CMP_EQUAL 2483, CMP_NOTEQUAL 351, STRICT_NOTEQUAL 88, SLANG_REJECT 140,
SURELOG_FAIL 4.  Probe totals: EQUAL 33413, STRICT_NOTEQUAL 2136, NOT_EQUAL 890.
Promotions for the landing: the 6 uhdm2rtlil rows and the 62 probe rows above, plus the 171 new
probe rows.
