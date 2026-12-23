# Pass 780 (r11u780repro): laws from the census heads of r11u776 (three delivered, two after the cut of the second)

Targets: the heads of tools/probe/r11u776repro/census.tsv:
- head 2 (70 cases, a constant's vpiDecompile);
- head 4 (24 cases, a call golden folds to a constant);
- head 5 (23 cases, a constant's vpiParent);
- head 10 (14 cases, an xor golden folds).

Each law below is one rule of Surelog's output. It is proved on a golden grid in both views, `-parse` and `-elabuhdm`. Equal cases are under tests/probe/r11u780repro/cases. Residues are under tools/probe/r11u780repro/cases. The clause table is in CLAUSES.

Base binary: the pushed head 6c761c7929 (passes 774 and 775 landed). No independent verifier ran in this pass; the master's verify-pass follows.

## Step 0: shapes of head 2

Each shape has the same first divergence in both views.

| Shape | Cases | What | Taken |
|---|---|---|---|
| A | 15 | a type parameter whose default is an array of a named type, read with written packed dims | law 1 |
| B | 15 | an x/z or narrow parameter widened at the cont_assign | pass 779's ground |
| C | 5 | `$unsigned(negative)` is 64 bits | no |
| D | 10 | a folded concatenation or replication decompiled as a bit string | no |
| E | 5 | sized or based parameter defaults | no |
| F | 3 | `CFG.d[0]`, likely a Surelog LRM contradiction | not a target |
| G | 17 | singles; g09/h04, a26 and cb02/vq02 are possible LRM contradictions | not targets |

Heads 4 and 10 hold several shapes each. Head 5 splits in two:
- 5a (9 cases): a literal arm of a generate ternary whose condition reads a parameter. This is law 2.
- 5b: a parameter, enum or replication arm minted as a constant with parent cont_assign. That is another rule, not taken.

## Law 1: § tpDimPkdArrWraps780 (R11U780_TPPKDWRAP_OFF)

Surelog v1.96 CompileType.cpp:2303-2352 handles a named type written with packed dims. The result wraps the named type:
- a packed_array_typespec for a struct, enum, union, bit or packed-array type;
- a logic_typespec for a logic type.

The wrapper's Elem is an unnamed ref to the named type. Its ranges are the written dims, and its span runs from the type name to the last dim. Law 510 (tpDimVecWrap510) covers the logic and bit defaults, and law 627 covers the aggregates. This law adds a type parameter whose default is a PACKED ARRAY (`localparam type rt_t = id_t [3:0]`). It acts at three sites:
- ModuleEmit.cpp, tpDimVecWrap510 (`pkd780`): the definition net.
- TypeEmit.cpp, emitTypeParamArrayVar: the instance's packed_array_var. Under § tpPackedArrayTsVar108 its typespec was the bare parameter; it is now the wrapper.
- UhdmExporter.cpp, § defNetTpDimLastInstPat275 / § defNetTpPatNestedSig281: these look through the wrapper (`unwrap780`). Every instance's wrapper Elem then reads what golden reads (`instWraps780`):
  - the instance's own compile, cloned and parented at the definition's type parameter (golden `work@child.rt_t.id_t` on every instance, a21);
  - the last instance's copy, which is the definition net's own object (a01);
  - the default itself, when the instance's element is the default's (a02, a22 v).

  An instance reached by no named override keeps its own object (a18, the ordered override of § 281v).

Grid cases/A: 22 cells, both views. The clauses and pairs are in CLAUSES.

Equal in both views:
- a01, a02, a15, a18, a20, a21, a22;
- the controls a03, a04, a05, a06, a12.

Census head-2 cases converted:
- r11u108 f5a10;
- r11u110 i11;
- r11u281 n03, n11, n12;
- v11u108 b25;
- v11u110 d01, d02.

## Law 2: cut at the move onto the head (master)

The pass delivered a second law, the lift of law 626's abstention
for a generate-scope conditional that reads a parameter. Pass 778
wrote the same lift at the same line independently (its law
genTernArmKeptParamRead778, verified with its own grid and landed
first). The hunk, the switch, the clause lines and the T cells of
this pass were removed when the patch was moved onto the head
that holds pass 778; the ten conversions the gate of this pass
counted for it (r11u22repro b07 b08 d18 d20 f04, r11v22repro v02
v10 v13, vw18, gr13) are pass 778's.

## Law 3: § genXorFolds780 (R11U780_GENXOR_OFF)

Since v1.88, UHDM's reduceExpr has `case vpiBitXorOp` (templates/ExprEval.cpp:4967-4996 in v1.96). It folds `^` like `&`: `UINT:<v0 ^ v1>`, size 64. Law 503 took `^` out of the leave-the-operation sets everywhere except the generate scope's fold, in two places:
- the operator fence genTernOpsEvalable22;
- the encoder caFoldEnc27 and the int64 machine genTernInt64Eval22.

This law opens `^` at those sites as `&` is open. `~^` keeps its fence.

Grid cases/X:
- x02 `^` vs x01 `&`: both are UINT size 64.
- x05 `~^`: golden keeps the operation.
- x06 `(6 ^ 3) + 1`: INT:6 size 64.

Converted: r11u22 e04, e07 (parse view); r11u23 f22; r11u27 Ua07.

## Checks

- Switch-off identity: with R11U780_OFF=1 the binary writes the base's bytes on all 1458 neighbour cells (the passes 22, 23, 27, 108, 110, 275, 281, 299, 433, 503 and 626 with their verifiers) and on every case of this pass, in both views.
- No moved non-equal cell, in either view, holds an object (kind, name, parent kind) that neither golden nor the base has (idlist195; 14 cells).
- Suite stages surelog and uhdm2rtlil: no row moved (regressions=0, conversions=0).

## Residues

Shape A (law 1), first divergence golden first:
- r11u108 f5a21, v11u281 vn03: fullname. A ref under the wrapper reads empty `<in>` or another chain.
- v11u281 vr15: line.
- Ports (a11, r11u110 e12, v11u281 vn05, r11u108 f5a24, v11u299 vn12): golden's weakly referenced list holds the override's logic_typespec once more. These cells move, but stay not equal.
- a13: an interface variable (golden logic_var).
- a17: a 2-state override (bit_var).
- a19: an unpacked dim beside the written dims.
- a14: a function's local variable.
- a16: a typedef over rt_t.
- a09, a10: a body localparam type.
- a07, a08: a non-parameter typedef of a struct or enum array with written dims. Golden wraps; ours flattens in makeTypespec.

Law 2 (cut at the move; its T cells were removed with it, see above):
- Head 5b: c07, c09, w15, c26, h06, x04, x05, h01, h03, h05, b13, e03. These are another rule. vp01 and vp10 belong to pass 779's 427 cases.

Law 3:
- X x04, r11u22 e01: `^` in a bound ternary arm folds to the right value. The encoding is INT where golden has UINT, as for its `&` twin x03 on the base. That is the arm encoder, not this law.
- Head-10 cases with a select Lhs, an interface or a replication operand: v11u269 o09, o32, o41, o51, o65; v11u475 vx06, vx10; r11u173 x07; r11u301 a06; v11u304 vc16.
