# Pass 659 (r11u659repro): literals with wildcard digits and the imported untyped parameter

Implementer pass on base e6348ac9c (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `<` / golden = Surelog;
RHS / `>` = ours. No independent verifier has run on this pass yet.

Nine laws, all switched (`R11U659_<NAME>_OFF`):

| Law | Switch | Site |
|---|---|---|
| § untypedImpFoldTsIsDeclTs659 | `R11U659_UNTYPEDFOLDTS_OFF` | src/ExprEmit.cpp, NamedValue arm, the cont-assign fold's typespec clone (`caFold9`): `makeParamTs(ps, typed659, parentBounds)` |
| § rangedUntypedLhsTsInst659 | `R11U659_RANGEDLHSINST_OFF` | src/ParamEmit.cpp, the import copy's Lhs typespec clone (`itsL`): instanced at the home package for a ranged untyped parameter |
| § untypedSizeCastLitImpElab659 | `R11U659_UNTYPEDCASTFLIP_OFF` | src/ParamEmit.cpp, before `noPortImpElab649`: an untyped size cast of a literal takes law 649's no-port-list copy like a typed parameter |
| § untypedSizeCastReadIsInt659 | `R11U659_CASTREADINT_OFF` | src/ExprEmit.cpp, the package fold of a read: size 32 for an untyped size cast of a literal |
| § wildCastReadIsImage659 | `R11U659_WILDCASTREAD_OFF` | src/ExprEmit.cpp, the package fold of a read: a size cast over an x / z / ? literal folds to law 526's BIN image; src/ParamEmit.cpp `unkBinCastImage659` (wrapper of `unkBinCastImage526`) |
| § wildCastTsImpliedRange659 | `R11U659_WILDCASTRANGE_OFF` | src/ParamEmit.cpp `makeParamTs`, the implied `[w-1:0]` of an untyped parameter; src/law/LawState.h `pkgTopListing659` (set in `emitParameters`) |
| § wildCastBareWidthDecompile659 | `R11U659_WILDBAREDEC_OFF` | src/ParamEmit.cpp, law 526's elaborated Rhs; src/ExprEmit.cpp, the read |
| § wildCastElabModDecompile659 | `R11U659_WILDELABDEC_OFF` | src/ParamEmit.cpp, law 526's elaborated Rhs in an importing module's elaborated listing |
| § insideElabCaMemberAtOp659 | `R11U659_INSIDEELABCA_OFF` | src/ExprEmit.cpp, `Inside` arm: the elaborated cont-assign copy does not record law 270's param_assign move |

Leftovers: what § untypedImpFoldTsIsDeclTs659 adds under a clone a later arm
drops, and the reference § wildCastReadIsImage659 replaces, are recorded in
the id windows of impLeftoverGc649v (`gcWin649v`), so unreached objects are
gone from the file (B/b02 base: 2 unreached `ref_obj 'U'`; patched: none).

## 1. The targets by cause

Read by dumping golden and ours (control sweep of e6348ac9c), ids and
paths stripped, and by `uhdm-strictcmp`. Both modes read alike in each target.

| Test (rows) | What differs, where, view | Cause | Taken |
|---|---|---|---|
| hex_literal_wildcard_digits (u:/d, u:/t) | the module's fold of an imported untyped package localparam (`localparam U = 20'h0_8???`, `[19:0]` ranged too): golden's clone of the declaration typespec (span at the declaration, the implied `[19:0]`), ours the whole-declaration span, no range, vpiSigned; the ranged one's Lhs clone lacks vpiInstance | A: the clone was made with `makeParamTs(ps, true)` (typed shape) for an untyped parameter; A2: the ranged untyped Lhs clone was not instanced | yes: § untypedImpFoldTsIsDeclTs659, § rangedUntypedLhsTsInst659; both rows STRICT_EQUAL |
| inside_wildcard_pattern_member (u:/d, u:/t) | `a inside {UCODE}` over `localparam UCODE = (W)'('b??1?_????)`: golden a BIN constant (image), ours a ref; the package's int_typespec lacks the implied [7:0]; the module's elaborated Rhs decompile `8'b??1?????`; plus cause A | A; B1: the read of a wildcard size cast; B2: its implied range; B3: the elaborated module decompile; B4: the inside member's parent in the elaborated cont-assign copy | yes: all; both rows STRICT_EQUAL |
| WildcardCastFold (s:/d, s:/t) | `(dev_w)'('h0_8???)` in a package, read by `inside` and `==`: as above; and the no-port-list module's import copy of a plain size cast (`8'(24)`) stays an operation in ours | A, B1-B4; C: the untyped size cast of a literal in a module without a parameter port list (law 649's copy), and its read's size 32 | yes: § untypedSizeCastLitImpElab659, § untypedSizeCastReadIsInt659; both rows STRICT_EQUAL |
| SizeCastParamWildcard (s:/d, s:/t) | `W'(...)`, `(W)'(...)`, `20'(...)` over `'h0b00?`: the package's elaborated `W'` Rhs decompile is the image (UHDM ExprEval's logic_typespec branch); the module's elaborated listing `20'b...`; implied ranges | B1-B3, B5: the bare-width decompile | yes: § wildCastBareWidthDecompile659; both rows STRICT_EQUAL |

The `package` under the design that the census named for
hex_literal_wildcard_digits and WildcardCastFold is not a cause of its own in
these two tests: it is the first difference the typespec clone (A) makes. No
target needs pass 650, 651, 653, 655 or 656.

## 2. Golden's rules

The clause table of every law is CLAUSES (one line per clause, B = minimal
pair, A = named abstention).

- **§ untypedImpFoldTsIsDeclTs659** — Surelog's read of a package parameter
  substitutes `clone_tree(param_assign->Rhs())` with the parameter's
  declaration typespec (CompileExpression.cpp substituteAssignedValue).
  For an untyped declaration (implicit type: bare, ranged, `signed [..]`)
  the clone is the untyped shape the import copy has: ranged = the
  int_typespec at the packed range with its range; unranged with a sized
  value = the declaration's int_typespec with the value's unlocated
  `[size-1:0]`, bounds parented at the range. Pairs A/a01 and A/a02 against
  A/a06 (typed); an unranged `signed` abstains (A/a14: golden's clone at the
  keyword, no range).
- **§ rangedUntypedLhsTsInst659** — the Lhs typespec clone of a ranged
  untyped import copy is instanced at the home package, as the typed one
  already was (A/a01 against A/a06, A/a02 unranged: no Lhs clone).
- **§ untypedSizeCastLitImpElab659** — an untyped parameter whose
  initializer is a size cast (literal, parenthesized or name width) of an
  integer literal folds in law 649's no-port-list import copy like a typed
  one: Surelog's ExprEval reduces the cast to a constant. A cast of a
  concatenation keeps the operation (B/b26, law 649's residue e14 boundary),
  signed abstains (B/b27); with a parameter port list the base was already
  equal (B/b18).
- **§ untypedSizeCastReadIsInt659** — that parameter's read is size 32
  (the reduced int), where a literal initializer keeps the literal's size
  (B/b21 against B/b23; ranged B/b24 and typed B/b25 keep the declared width).
  A QUALIFIED read (`p::U`) goes through Surelog's package-scope arm and
  keeps the cast width (B/b45, r11u554repro ca/ca10).
- **§ wildCastReadIsImage659** — a read of a package parameter whose
  initializer is a size cast over a literal with x / z / ? digits folds to
  law 526's image: BIN, size = cast width, no decompile (UHDM ExprEval
  vpiCastOp wildcardBinaryImage, templates/ExprEval.cpp:4554-4589). B/b02
  against B/b11 (plain digits: int); read positions inside, `==?`,
  always_comb, header import (b02, b37, b39, b40); a casez item takes
  the param_assign as parent (b38, residue otherwise). A qualified read
  (`p::U`) folds too, decompiled `<size>'b<image>`, and as an `inside`
  member of the definition view it is unparented (B/b44).
- **§ wildCastTsImpliedRange659** — the untyped parameter's int_typespec
  carries the image width's implied `[w-1:0]` in every copy, as a
  based-literal default does; bounds parented at the range except in the
  home package's own elaborated listing and in `$unit` (B/b31 against B/b42,
  B/b02 against B/b05 ranged); a package's import copy of another package's
  parameter parents them (golden BlackBePipeInt, bp_be_pkg's copy of
  bp_common_pkg's `getchar_match_addr_gp`: 15 ranges, 2 unparented bounds,
  ours the same after this boundary).
- **§ wildCastBareWidthDecompile659** — a `W'(...)` cast (bare parameter
  width) is typed with a logic_typespec; ExprEval's logic_typespec branch
  writes the image as decompile, the integer_typespec branch (`8'`, `(W)'`)
  none (B/b03 against B/b02 and B/b01).
- **§ wildCastElabModDecompile659** — an importing module's elaborated
  listing re-renders the folded Rhs as `<size>'b<image>`; the definition
  copy and the package listings keep the forms above (B/b02, B/b31: the
  two listings of each cell).
- **§ insideElabCaMemberAtOp659** — Surelog's elaborated cont_assign is a
  clone (UhdmWriter::writeCont_assign, clone_tree + reduce) that parents
  every operand of the cloned `inside` at the cloned operation; law 270's
  param_assign parent stays the definition's (B/b02, A/u01, A/u15 elaborated
  `^operation`; B/b39 always_comb `^param_assign`). Abstains in generate
  scopes (G/g02).

## 3. Grid coverage

Grids A (declaration x use, 40), B (size casts, 45), G (generate scopes, 6),
E (16) and H (9), plus r11u554repro ca/* (3), 119 cells, both modes, final
binary, cells judged by idnew (golden, base, patched).

- golden differs from the base: 92 cells in each mode; the patched binary
  is STRICT_EQUAL in 73 of them in both modes (A 28, B 32, G 2, E 4, H 7);
  the 27 cells the base already had equal stay equal (0 lost). The 62 A, B
  and G conversions and 4 controls (A/a06, B/b18, B/b25, B/b45) are the
  gate cases under tests/probe/r11u659repro (66).
- G: generate-for with three iterations, generate-if, a module instantiated
  in a generate block and twice outside one, each with a sized (`8'b??1?_????`)
  and a cast (`(W)'('b??1?_????)`) wildcard value: g03 and g04 STRICT_EQUAL
  (base CMP_FAIL); g01, g02, g05, g06 CMP_FAIL as the base, closer (diff
  lines d 225/313, 124/182, 225/307, 101/113; object totals g01 golden 293,
  base 261, patched 272); per key the cast value's objects there equal the
  sized literal's in the base (fold without typespec, the base's generate
  residue).
- objects neither golden nor the base has: 0 by family. idnew prints one
  key in 20 cells, `constant '' 0:0 ^-` (+1 in B, +2 in G): that key holds
  two families, the implied-range bounds of the package's elaborated
  listing (golden and patched alike: 2 per wildcard parameter, base none)
  and the base's import_typespec constant (base 2, golden 1, unchanged by
  this pass); neither family stands above golden's or the base's count
  (b02: golden 2+1, base 0+2, patched 2+2). The targets show the same key
  (+1) for the same reason. G/g02 also prints `constant '' 9:26
  ^param_assign`: golden's constant of the cast read in the generate-if's
  elaborated cont-assign, parented at the operation in golden; ours puts it
  at the param_assign exactly as the base does for the sized literal beside
  it (`10:26`, law 270 in a generate-if; vpiParent is not judged by the
  comparators). The object is golden's, its parent the base's generate-if
  residue.

## 4. Residues (tools/probe/r11u659repro/cases)

| Cell | Cause | vs base |
|---|---|---|
| A/a12 `20'd5` | golden types the package Rhs; base the same | same bytes |
| A/a14 signed unranged | the clone at the keyword, no range (abstention) | same bytes |
| A/u05 casez item, B/b38 | case-item fold has no typespec (base path) | closer |
| A/u06, G/g01, G/g02, G/g05, G/g06 | generate-scope folds carry no typespec; elaborated gen-scope decompile | closer |
| A/u07, B/b36 interface | the interface's import copy | closer (elab STRICT_NOTEQUAL) |
| A/u12 bit-select index | index fold | closer |
| A/u19 package import in a package | the importing package's copy | closer |
| B/b10 typed wildcard cast | the package listing keeps the operation (typed) | closer |
| B/b26 cast of a concatenation, B/b27 signed | abstentions of the flip | same bytes |
| B/b30 unsized octal | golden folds `'o1?` by strtoull to UINT 1 | closer |
| B/b41 module's own wildcard cast | golden folds the module's elaborated Rhs (law 526 is package-side) | same bytes |
| B/b43 `$unit` | golden's `$unit` Rhs is a constant; weakly referenced typespec order | closer by objects |

## 5. Predicted movers

Gate stages probe, surelog, uhdm2rtlil:

- surelog: SizeCastParamWildcard d/t and WildcardCastFold d/t to EQUAL.
- uhdm2rtlil: hex_literal_wildcard_digits d/t and inside_wildcard_pattern_member d/t to EQUAL.
- probe: the 66 new cases under tests/probe/r11u659repro are new rows
  (EQUAL); no existing row moves.
- (A first gate on an earlier binary read one probe regression,
  r11u554repro ca/ca10, a qualified read of `(w)'('h8)`: the read-size law
  now abstains on qualified reads; and one conversion, r11u207repro P/p01,
  package wildcard casts with no importer: § wildCastTsImpliedRange659.
  P/p01 is therefore predicted too.)
- No regressions.

## 6. Evidence

- Switch-off identity: every case of tests/probe (47638) run by the base
  binary and by the final binary with every R11U659 switch set, default
  mode: all byte-identical (0 differ).
- Gate on the final binary, `tests/sweep.sh --corpus "probe surelog
  uhdm2rtlil"`: exit 0; probe regressions=0 conversions=1 (r11u207repro
  P/p01) only-fresh=66; surelog regressions=0 conversions=4; uhdm2rtlil
  regressions=0 conversions=4. All eight target rows strict equal.
- Content scan against the control sweep of e6348ac9c: 56 NOT_EQUAL and 2
  STRICT_NOTEQUAL pairs besides the 66 new cases. Rerunning the base binary
  on each row's own command line in this checkout: the ibex rows,
  prim_lfsr_perm, SimpleUVM, MiniAmiq, SeqDriver, Scoreboard and ApbSlave
  read STRICT_EQUAL against the patched databases (checkout paths only).
  Moved by this pass: the eight targets, P/p01, and two open rows:
  - BlackBePipeInt d/t: the 16 wildcard size-cast package parameters
    (`(dev_addr_width_gp)'('h0_0???)` ...) gain golden's implied ranges
    (§ wildCastTsImpliedRange659); per parameter the family now matches
    golden (getchar_match_addr_gp: 2 unparented and 16 parented bounds,
    golden 2 and 28 over more copies); objects base 173502, ours 173934,
    golden 1057549. idnew prints `NEW 32 constant '' 0:0 ^-`: the same key
    collision as above (golden's 2 unparented bounds per home listing,
    besides the base's 298 other unparented constants; golden 108).
  - param_packed_2d_elem_select_int_typespec d/t: three Lhs typespec clones
    of the ranged untyped `A0..A2` gain golden's vpiInstance
    (§ rangedUntypedLhsTsInst659): dump distance to golden 396 -> 390
    lines, object count unchanged, idnew empty.
