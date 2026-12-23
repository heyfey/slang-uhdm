# Pass 726 verifier (v11u726repro): ACCEPT-WITH-FIX for all four laws

This pass verifies r11u726repro.
- Base: 6978f4a9f (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
- The implementer's patch was applied in place.
- Direction everywhere: golden = Surelog, base = the base binary, ours = the
  verified binary.
- Every cell was run in both modes (default and `--elabuhdm`), and is legal
  for both tools in both modes.

## Verdict per law

| Law | Verdict | Fixes (switch) |
|---|---|---|
| § paramOpOperandSel726 | ACCEPT-WITH-FIX | § opSelLiteralLeaf726v (R11V726_OPSELLIT_OFF) |
| § genLpOpFoldInt32Size726 | ACCEPT-WITH-FIX | § lpOpSizeOperators726v (R11V726_LPOPS_OFF) |
| § relayOpValueCopy726 | ACCEPT-WITH-FIX | § relayPositionalReorders726v (R11V726_RELAYPOS_OFF), § relayCopyParentPa726v (R11V726_RELAYPAR_OFF), § relayFlatSourceFolds726v (R11V726_RELAYFLAT_OFF), § relayGenChildKeepsFold726v (R11V726_RELAYGEN_OFF) |
| § ternDefaultOpShare726 | ACCEPT-WITH-FIX | § ternArmOwnKeepsParent726v (R11V726_TERNPAR_OFF) |

OverriddenTableSelect (surelog) still converts on the verified binary: a
single-row `verify_golden.py` run reads CMP_EQUAL with strict equal, in
default and in testflags.

## Fixes

The clauses and their cases are in `CLAUSES`. Grids: `cases/A` (select),
`cases/R` (relay), `cases/S` (size), `cases/T` (ternary), and `cases/M` (the
master's cells d01 to d04).

1. **§ opSelLiteralLeaf726v.** The select folds only when the element its
   indices reach is written as a literal.
   - v09 `P[1][1]` reaches 3'b101 (golden folds) against v08 `P[1][2]`,
     which reaches `K` (golden writes a ref_obj K, and the cont_assign holds
     K's own value).
   - The same boundary in the module's default: v05 (equal) against v04.
   - The implementer's binary wrote the folded constant for K: a value
     golden does not write.
2. **§ lpOpSizeOperators726v.** The size law is a claim about every
   operator. On the operator grid s01:
   - Golden size 32: `+ - * / % & | ^ && || >> >>> **` and unary
     `- ~ ! & | ^ ~& ~|`.
   - Golden BIN, size 1: `== != < > <= >=` (s03).
   - No fold: `=== !== ==? ~^` and unary `+` (s06).
   - A value that is not the LRM's: `<< <<<` (s04, 9<<2 gives 36).
   - Width above 32 is truncated to 32 bits (s05).

   The law now fires only for the size-32 operators, with a type of at most
   32 bits.
3. **§ relayPositionalReorders726v.** A positional actual `c #(P)` gives a
   copy that is reordered for the formal's ranges at every level.
   - r13 against r12 (the named actual, not reordered).
   - A source that is already reordered is unchanged (r02, r09 and r10 are
     equal).
   - An untyped formal `parameter P = 0` keeps the source's order (r14,
     golden re0) against r17 (the same formal typed `bit [17:0]`, re1).
4. **§ relayCopyParentPa726v.** The copy's top operation is parented at the
   relayed parameter's param_assign, not at the source operation's parent:
   - two levels in master cell d03;
   - r03 against r01.
5. **§ relayFlatSourceFolds726v.** A source concatenation none of whose
   operands is a concatenation: golden folds the child's value.
   - r23 (struct formal, flat source: golden a constant) against r22 (the
     same formal, nested source: golden the copy).
   - The implementer's binary rewrote the base's (already wrong) operation
     on r21, which is v11u722 va23 (a flat source under a struct formal):
     two new parent keys. The base's bytes stand now.
6. **§ relayGenChildKeepsFold726v.** A relay of a copied parameter into a
   child in a generate block of its parent (d03 `gb.ingen`, r05).
   - The implementer's binary wrote a ref_obj `mat_p` there, which neither
     golden nor the base writes. Golden shares the parent's operation.
   - The base's fold stands.
7. **§ ternArmOwnKeepsParent726v.** A taken arm naming a parameter of the
   module itself (t02, d04 a3): golden shares the operation, reordered, but
   keeps its own parent.
   - Only an arm naming a package parameter moves it to the taker's
     param_assign (t01, t03: five instances).

## Identity

- `R11U726_OFF=1 R11V726_OFF=1` gives the base's bytes on 1426 cells in both
  modes:
  - the neighbour cases of passes 496, 538, 663, 710, 715, 717 and 722
    (tests and tools);
  - the implementer's cases, the master's cells, and my grid.
- `R11V726_OFF=1` gives the implementer's bytes on all 1426.
- Each switch alone moves only the cells of its own law.

## Residues

| Cell | What remains |
|---|---|
| d03 | idnew 5 (default) / 3 (elab): the base's top override copy under o1's param_assign, the same in r12; and ingen, where golden re-parents the shared operation's operands at ingen's cont_assign |
| d01 | module-level readers, and a net-declaration assign (v06) |
| T a1 | a second taker in the same instance shares the operation in golden; ours stays at base |
| rp::TA (qualified arm) | golden shares the package's operation, reordered; not taken |
| v11u722 o12 | `{{K}, 4'h5}` relayed: the dumps are identical, and the bytes differ only by id order (the implementer's binary is the same) |

### Surelog value bugs (golden is not the LRM)

These were measured in generate scope, under `bit [3:0] A = 4'd9`:

- `localparam L = A << 2;` golden 36, the LRM gives 4.
- `localparam L = W + 1;` with a 40-bit W: golden truncates to 32 bits.
- `localparam L = A + A;` golden 18, the LRM gives 2. The base already
  writes that value (pass 18), so the law keeps it; OverriddenTableSelect
  depends on it.

## Movers prediction (written before the gate)

- surelog: conversions=2, OverriddenTableSelect in default and testflags;
  regressions=0.
- uhdm2rtlil, probe and svtests: no status movement, regressions=0.
- The content scan: the implementer's content movers, less the rows of a
  flat-source relay (§ relayFlatSourceFolds726v), which return to the base's
  bytes.

## Notes

- No independent verifier is needed: this pass is the verifier.
- Slips: two script edits of src/ParamEmit.cpp (a sed and a python exact
  replacement) during the work. Both were reviewed in the diff.

## Landing check (master, land-change 1a)

The verified patch on the head with passes 721, 723, 724 and 727
(one merge conflict, in `src/law/LawState.h`: both blocks kept),
four held-out cells of the master (`landing/`) and the 20 cases
of the ten B pairs, both modes, base = the head's binary. Every
run exits 0; slang and Surelog accept every cell in both modes.
Order-free distance to golden (base to landing; golden's objects
missing; objects beyond golden):

| Cell | default | elaborated |
|---|---|---|
| d01_select_positions_and_shared_operands | 1300 to 1294 (213 to 212; 45 to 38) | 1647 to 1603 (211 to 210; 96 to 81) |
| d02_generate_localparam_operators | 1265 to 1229 (213 to 213; 41 to 41) | 1465 to 1429 (213 to 213; 75 to 75) |
| d03_relay_levels_and_forms | 6016 to 5630 (886 to 845; 131 to 102) | 6630 to 6094 (921 to 877; 190 to 141) |
| d04_ternary_default_arms | 2606 to 2500 (342 to 342; 320 to 266) | 2856 to 2720 (374 to 368; 323 to 269) |

No cell is further from golden and no new object lacks a parent.
Keys read by count (golden / base / landing), all in d03 and all
named in the residues above:

- `constant 2:42`, `2:50`, `2:58` under an operation: 34 / 33 / 35,
  with the same constants under a cont_assign 4 / 0 / 3: one triple
  stands under the shared operation where golden parents it at the
  continuous assignment of the generate-block child (`ingen`). The
  parentless triple is the base's (2 / 3 / 3).
- `operation 2:41` and `2:67` under an operation, default mode:
  40 / 36 / 41: the base's surplus override copy at the top
  instance `o1` (the outer operation under a param_assign stays
  33 / 35 / 35) now holds its own operands.
- `ref_typespec` under a constant: 70 / 67 / 63. By the constant's
  span the base's surplus goes down, golden's objects are not
  lost: at the leaf default `TA` (5:67) 10 / 20 / 17, at `any_p`'s
  default (5:128) 35 / 37 / 36; the other spans are unchanged.

Of the 20 pair cases eight convert in each mode, three were equal
before, the others keep the base's distance or come nearer (the
fold side of § relayFlatSourceFolds726v goes from a structural to
a strict `type` difference in the default mode). On the equal case
of § ternArmOwnKeepsParent726v one constant triple moves from the
operation to the cont_assign as in golden; the parentless triple
there is the base's.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog OverriddenTableSelect converts (default
and testflags); 47 new probe cases, all EQUAL; uhdm2rtlil,
downstream and sv-tests: no mover. Content scan against the sweep
of the previous head: the row and the new cases only. The sv-tests
tnoc database reads strictly equal to the previous head's (its
dump holds the sweep's work directory).
