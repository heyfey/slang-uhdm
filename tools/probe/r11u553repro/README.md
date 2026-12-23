# r11u553repro — § evalFuncSelBinForm553: a folded call that returns a select-built value is a vpiBinaryConst (census553 rank 1)

Implementer pass 553. Base 99c2d1ae9, rebased onto c93bdea9f (pass 550) and then 6b3ca26c2
(pass 551) before the final measurement. No independent verifier has run yet.
Direction in every note: LHS / golden = Surelog v1.88, RHS = ours.

## Census

census553.py (pass 549's census549.py pointed at the control /tmp/int549, 99c2d1ae9) ranks
513 rows in 159 heads: 421 CMP_NOTEQUAL and 92 STRICT_NOTEQUAL. The table is census553.md in this directory (excl553.txt the exclusions; scan553.py the
mover scan, run from the checkout root). Excluded up front: stamped_gen_param, Scr1SvTests and Rggen (pass
552's rows), the rows passes 550 and 551 claimed, and the fenced tests.

Rank 1 (constant / constant, `|vpiDecompile`, golden-only, 24 rows in 12 tests) splits by
mechanism. This pass took one sub-cluster, the folded call whose value a select built:

| face | tests | this pass |
|---|---|---|
| a function local written by bit selects, returned | NestedFuncSameFormal (Surelog) | landed |
| a part-select read of a local, returned | PartSelectDeclRange (Surelog), negative_lsb_range_select (uhdm2rtlil) | landed |
| a struct-pattern function result (`f = '{A: a, D: d}`) as a parameter value | TypeParamPortBits (Surelog), typeparam_port_bits_localparam (uhdm2rtlil) | residue, grid P |

The other rank-1 rows (bits_type_param, BlackParrotComplex, genscope_cond_fold_runtime_arm,
iface_member_packed_elem_select, param_array_wildcard, reordered_pattern_param_override,
yosys_issue_6406_sv_casts) are other mechanisms and were not worked.

## The law

| law | switch | site |
|---|---|---|
| § evalFuncSelBinForm553 | R11U553_SELBIN_OFF | src/TaskFuncEmit.cpp: the Emu497 replay (`selBase553`, the select-Lhs arm of `exprStmt`, `assign`, `runCall`) and the continuous-assignment fold pass after § evalFuncFoldRetTs497 |

Surelog source (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp):
- setValueInInstance's part_select Lhs arm (:7543-7608) and bit_select Lhs arm (:7609-7768)
  rebuild the WHOLE variable as a fresh constant `BIN:<bits>` of the declared width, with
  `VpiDecompile` the bare bits. Unwritten bits are `x`. The bit_select arm types the constant
  with the variable's own typespec. The part_select arm's constant is typed by the closing stamp
  (:7876-7896), `local_vars[name]`, which is the same declared type.
- reduceExpr's part_select arm (:6907-6947) and indexed_part_select arm (:6948-7000) read a
  constant-valued name the same way: a BIN constant at the select's width, decompiled as the
  bare bits.
- A plain name read hands the stored object on. `return <name>` stores it under the function's
  name, and evalFunc returns it (cloned for a logic return, :8649-8684). So the continuous
  assignment's folded Rhs is that BIN constant. adjustSize keeps the BIN's own width under a
  wider left side (f07) and truncates it to a narrower one (f16).

What the law does:
1. The replay records, per local, whether its stored constant is BIN and at what width. Three
   things make it BIN: a bit or part select Lhs over a plain packed local of 64 bits or fewer;
   a part select or indexed part select READ of such a local; a bare read of a BIN-holding
   local, or a call that returned one.
2. A select Lhs write marks the local as owning its own stamp, so the fold takes the local's
   declared typespec (golden f01, f10: the `d` local's logic_typespec, not the return type's).
3. The written local keeps its value: the write is run in slang's frame, instead of the local
   being dropped. Before this, a later `return d` could not be read and the call counted as
   failed (R11V497_CALLFAIL_OFF), so a nested `outer(inner(2'b10))` never reached outer
   (golden f10, f18: outer folds and is stamped).
4. The continuous-assignment fold whose call returned a BIN value is rewritten to
   `BIN:<bits>` at min(stored width, our width), decompiled as the bare bits.

The law abstains in these cases, all measured equal on both binaries:
- an operation over the value (f06, `return d ^ 2'b01`);
- a later whole write (f09);
- a bit-select READ (f12, `return t[5]`): reduceBitSelect's sized `1'b1`, which ours already
  writes;
- a select-free whole assignment (f15).

## Grid (tools/probe/r11u553repro/grid.sh BIN OUT CASE_DIR...)

| cell | shape | pristine cmp/strict | patched cmp/strict |
|---|---|---|---|
| F/f01 | bit writes of a local, returned | NE/NE | EQ/EQ |
| F/f02 | `return t[7:4]` | NE/NE | EQ/EQ |
| F/f03 | part-select writes, returned | NE/NE | EQ/EQ |
| F/f04 | `return t[2 +: 4]` | NE/NE | EQ/EQ |
| F/f05 | whole copy of a bit-written local | NE/NE | EQ/EQ |
| F/f06 | operation over the value (control) | EQ/EQ | EQ/EQ |
| F/f07 | 2-bit BIN under an 8-bit left side | NE/NE | EQ/EQ |
| F/f08 | the return variable written by bit selects | NE/NE | EQ/EQ |
| F/f09 | a whole write after the bit write (control) | EQ/EQ | EQ/EQ |
| F/f10 | package functions, `outer(inner(2'b10))` | NE/NE | EQ/EQ |
| F/f11 | negative-lsb local, `return cnt[9:0]` | NE/NE | EQ/EQ |
| F/f12 | bit-select read (control) | EQ/NE | EQ/NE (same bytes, an unrelated span) |
| F/f13 | the call as a typed localparam's value | NE/NE | NE/NE (residue R1) |
| F/f14 | return-variable part selects, two instances | NE/NE | EQ/EQ |
| F/f15 | select-free (control) | EQ/EQ | EQ/EQ |
| F/f16 | 4-bit BIN under a 2-bit left side | NE/NE | EQ/EQ |
| F/f17 | a BIN value through a second function | NE/NE | EQ/EQ |
| F/f18 | module functions, `outer(inner(2'b10))` | NE/NE | EQ/EQ |
| F/f19 | one package call | NE/NE | EQ/EQ |
| F/f20 | two calls of one function | NE/NE | EQ/EQ |
| P/p01-p04 | struct-pattern function result as a parameter | NE/NE | NE/NE (residue R2) |

No cell is pristine-right and patched-wrong. The 19 cells that read EQUAL or STRICT_NOTEQUAL
are in tests/probe/r11u553repro/cases/F, each with a LAW file. f13 and P stay here.

## Residues

- R1 (f13): `localparam logic [1:0] P = f(2'b10)` with f returning a bit-written local. The
  first differing object is golden's `assign y = P` copy: a `2'b01` BIN constant, where ours
  is UINT:1. Golden's param_assign constant is BIN too. This is the parameter path
  (§ paramFoldRetTs515 / § typedParamFoldTs519), which this law does not rewrite.
- R2 (P p01-p04, TypeParamPortBits, typeparam_port_bits_localparam): a package function
  `mk = '{A: A, D: D}` used as a struct parameter's value. Golden's elaborated param_assign is
  the assembled `64'b...` BIN constant, where ours is UINT:21474836512. Golden also lists the
  member-stamped struct_typespec copies in the weakly-referenced tail. All four cells read
  NOT_EQUAL on the pristine binary too, with or without the type parameter. This is the
  assembler of § modStructFuncAssembleBin (src/ParamEmit.cpp), which handles member writes
  (`r.X = ..; return r`) and not a whole-pattern write to the function name.
- PartSelectDeclRange: the fold now matches (§ evalFuncSelBinForm553). The row stops one layer
  later, at the module-scope `assign a0 = p[13 -: 5]` over a `[5:15]` localparam. Golden folds
  it to BIN:00111 (reduceExpr's indexed_part_select arm through the declared range), and ours
  keeps the indexed_part_select. This is not this law's shape.

## Measurement (final binary = 6b3ca26c2 + this patch; control /tmp/int551 at 6b3ca26c2)

| stage | rows | moved | regressions |
|---|---|---|---|
| probe: the 207 tests/probe cases whose functions select-write or return a part select, plus 300 random (505 control rows), plus this pass's 19 new cases | 524 | 0 control rows changed; the 19 new cases read EQUAL (18) or STRICT_NOTEQUAL differ:file(1) (f12) | 0 |
| uhdm2rtlil, both modes: the 57 scan-candidate tests, plus 60 random CMP_EQUAL tests, plus negative_lsb_range_select | 234 | negative_lsb_range_select d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) | 0 |
| Surelog suite, both modes: the 14 scan candidates (fenced dropped), plus NestedFuncSameFormal, PartSelectDeclRange and TypeParamPortBits | 34 | NestedFuncSameFormal d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) | 0 |
| sv-tests, 40 random | 40 | 0 (EQUAL 35, BOTH_REJECT 5, identical to the control) | 0 |

Movers predicted by name before measuring: NestedFuncSameFormal, PartSelectDeclRange and
negative_lsb_range_select. Observed: NestedFuncSameFormal and negative_lsb_range_select
converted. PartSelectDeclRange's first divergence moved to the next layer (residue above) and
the row stays CMP_NOTEQUAL. No unpredicted mover.

Note on the probe control: 25 of the 505 rows read NOT_EQUAL on this binary, on the pristine
/tmp/pris_6b3ca26c2.bin (re-run here) and in the control /tmp/int551/probe.csv alike. One
example is r10rgg6repro/cells/*_typed_param. These rows are not attributable to this law.

Switch: `R11U553_SELBIN_OFF=1` gives the pristine bytes (md5 equal to /tmp/pris_6b3ca26c2.bin
on F f01, f02, f10, f14, f18). `R11U553_OFF=1` drops the pass.

Downstream (uhdm2rtlil synthesis) was not measured: §2.8, the database is the target.
