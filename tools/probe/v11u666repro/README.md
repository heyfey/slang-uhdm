# v11u666: the verifier of pass 666

Base `8ad517f19` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`, Surelog and
UHDM v1.96), slot F, the implementer's patch applied with `git apply -3`.
Direction everywhere: `<` / A = golden (Surelog), `>` / B = ours.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § labelNamesAtomicStmt666 | `R11U666_LABELSTMT_OFF` | ACCEPT-WITH-FIX: § labelNamesDeassign666v (a gap: `release` / `deassign` are named by golden too) |
| § varImplicitTypeLocal666 | `R11U666_VARIMPLICIT_OFF` | ACCEPT |
| § memberLeakFormalIsActual666 | `R11U666_LEAKACTUAL_OFF` | ACCEPT-WITH-FIX: § leakLastCallAbstains666v, § leakKeyIsDeclaration666v, § leakLastWriteWins666v, § leakOneDefinition666v |
| § leakPkgTopListingOnly666 | `R11U666_LEAKPKGDEF_OFF` | ACCEPT |
| § evalBodyFormalArgBare666 | `R11U666_EVALFORMALARG_OFF` | ACCEPT |
| § pkgParamBitSelFoldLoc666 | `R11U666_PKGPARAMBITSEL_OFF` | ACCEPT |
| § defGenPortCallPkgLastResort666 | `R11U666_DEFGENPORTCALL_OFF` | ACCEPT |

Master switch of the fixes: `R11V666_OFF` (with it set the verified binary writes the implementer's
bytes); `R11U666_OFF` gives the base's bytes. State only in src/law/LawState.h (`leakDef666v`).

## 1. Reproduction (the verified tree's binary, both modes; the implementer's binary gives the same)

- The 12 uhdm2rtlil rows by their own command lines from the control sweep, both modes (default
  and testflags): yosys_issue_538_labeled_statements, var_decl_in_block, func_struct_return,
  func_struct_local_return_comb, ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor,
  PkgParamAsFunctionArg: STRICT_EQUAL, every run exit 0, idnew 0, no new unreached object.
- const_func_case_chain (open), both modes: § evalBodyFormalArgBare666 removes the three
  ref_typespecs under ref_obj `width`, `cfg`, `lane_no` in get_conv_lane_int_formats (golden has
  none: keys beyond golden 35 to 32, reached beyond golden 6 to 3, total 753 to 750 = golden's 750;
  unreached unchanged). A move toward golden, nothing added.
- The implementer's 116 cases: 100 STRICT_EQUAL in both modes, its 16 residues as it reports.
- The master's 29 held-out cells (lc666): the master's numbers exactly, both modes.

## 2. What broke, and the fixes (all in the leak mechanism and one label kind)

The post pass of § memberLeakFormalIsActual666 points a struct member at the actual of the LAST
continuous-assignment call it RECORDED. Four held-out shapes showed that "the last call it
recorded" is not "the last call golden's evaluator reduces":

1. **§ leakLastCallAbstains666v** (`R11V666_LEAKLASTCALL_OFF`). A later call whose actual is
   of a form the law does not model (a parameter, a select, a cast, a call) or that is nested in an
   operation of the right side wrote no entry, so an EARLIER call's actual stood in.
   - Master's m03 (`f(P, x)` last): golden `parameter work@top.P`, ours the third call's `'1`.
   - ma03 (`assign o2 = f(y, x) ^ 6'h1;` after `assign o = f(x, y);`), elaborated: STRICT_EQUAL on
     the base, STRICT_NOTEQUAL on the implementer's binary (ours held `x`). A right-to-wrong cell.
   - The fix: such a call writes a null entry, and the member keeps the base's object.
2. **§ leakKeyIsDeclaration666v** (`R11V666_LEAKKEY_OFF`). Entries were keyed by one instance
   body's SubroutineSymbol and formal, so for a module instantiated twice with the call in a
   generate block, only the FIRST instance's elaborated call matched.
   - ma15: golden `work@dut.l1.g[1].h.x` (the last instance), ours `l0`'s. Reached objects beyond
     golden went from 5 to 6 (`gen_scope_array 'g[1]'` under l0).
   - The fix: key by the function's declaration syntax and the formal's position. ma15 is now
     STRICT_EQUAL in both modes.
3. **§ leakLastWriteWins666v** (`R11V666_LEAKLASTWRITE_OFF`). The post pass put the formal's actual
   back over a LATER write of the same member.
   - ma17 (`r.a = p; ... r.a = 3'd1;`): golden and the base hold the literal, ours held `x`.
     ma18 is the same with an operation.
   - The fix: a later write whose right side is not a bare formal drops the member's earlier
     records. Both cells are now STRICT_EQUAL in both modes.
4. **§ leakOneDefinition666v** (`R11V666_LEAKONEDEF_OFF`). Calls from TWO module definitions:
   golden holds the call met last in the instance tree walked depth first from the top, and ours
   emits definitions in another order (by name).
   - ma06 / ma06b: golden `work@ch.u` whatever the file order, ours `work@dut.x`.
   - ma06d: golden `ca` (instantiated after `cb`), ours `cb`.
   - The fix: the law abstains for such a formal, and the member keeps the base's object.
   - ma06c had matched by the accident of name order. It is now at the base's object for the
     member and stays nearer golden than the base (§ leakPkgTopListingOnly666 still applies).
5. **§ labelNamesDeassign666v** (`R11V666_LABELDEASSIGN_OFF`; a gap, not a break). A labelled
   `release` / `deassign` is named by golden (`release: (r1)` 5:5-5:18), and the law kept the
   named_begin. Fix: the law's kind list now takes ProceduralDeassign (la03, la12: STRICT_EQUAL
   in both modes).

Per-switch reverts (each switch set alone, both modes, against the implementer's binary's bytes):
- LEAKLASTCALL: ma01, ma02, ma03, m03, m07.
- LEAKKEY: ma15.
- LEAKLASTWRITE: ma17, ma18.
- LEAKONEDEF: ma06, ma06b, ma06c, ma06d.
- LABELDEASSIGN: la03, la12.
- `R11V666_OFF`: all 14 cells.

None of the implementer's 116 cases changes bytes under any fix.

## 3. The three leak laws as rules of golden (source and file)

- **memberLeakFormalIsActual666**: a function whose body writes a member of a struct-typed local
  from a bare formal (`r.m = p;`), called as the WHOLE right side of continuous assignments of
  ONE module definition. Golden's typespec_member `m` of that local's struct typespec holds, as
  vpiExpr, the actual object of the LAST such call: the ref_obj / constant / operation under the
  func_call in the definition's cont_assign. A generate-scope assignment's elaborated call comes
  after every definition-view one; with several instances, the last instance's call wins.
  - The law writes it for a net or variable reference, a literal and an operation that does not
    fold.
  - It abstains (the base's object stays) in these cases:
    - the last call's actual has another form (parameter: m24, ma01; select, cast, call: ma02,
      ma09, ma10);
    - the last call is nested in an operation (ma03, ma04);
    - the calls stand in two module definitions (ma06, ma06b, ma06c, ma06d).
  - A later write of the member (a literal, an operation) is what golden holds (ma17, ma18).
- **leakPkgTopListingOnly666**: for a function declared in a PACKAGE, that member value stands
  only on the struct typespec of the elaborated package listing (topPackages). The definition
  listing (allPackages) keeps the member without vpiExpr. A module function (m01) and a `$unit`
  function (ma14) carry it in their own listing.
- **evalBodyFormalArgBare666**: in the body of a package function as listed in the elaborated
  package, a call argument that is a bare formal of the enclosing function (`nbytes(c)` inside
  `mk(c)`) has no ref_typespec. An operation over the formal is stamped with the callee's formal
  typespec (m32). A module function's body is outside it (m34).

## 4. The post pass (src/UhdmExporter.cpp, after caCopyCallValueTs651 (pass 651))

- It rewrites one pointer only: `typespec_member::Actual_value` of the members recorded at the
  leak site. Each is set to the expression object recorded at the call-argument site: the call's
  argument, parented to its func_call. It creates nothing and erases nothing.
- The object it replaces (the body's ref_obj to the formal) is still held as the vpiRhs of the
  body's assignment, so nothing becomes unreferenced and nothing stays parentless.
- No other law writes a typespec_member value after it. The member writers in ParamEmit
  (stampEvalFuncLeftovers) run before it.
- The garbage collectors that run later in uhdm_main (619v, 650v, 637, 657v) erase only
  parentless, dimension-fold or alias-bits leftovers, never a call's argument.
- Measured: every cell, both modes: exit 0, no new unreached object beyond the named
  generate-scope copies (section 6), idnew empty outside them.

## 5. Attack grid (held-out: 62 cells of mine plus the master's 29, both modes = 182 runs; each cell exit 0 unless slang rejects the source, exit 3)

| grid | cells | verdict on the verified binary, d/e |
|---|---|---|
| L labels | la01-la13 | 10 convert (la03 force/release, la05 end labels, la06 unique/priority/casez, la07 condition on a named block's local, la08 package function, la09 generate-if always_ff, la10 disable of a labelled for / labelled while, la11 labels in case arms, la12/la12u deassign). la01 (task and void-function call), la02 (`$display`), la04 (fork): equal on the base and on ours (golden keeps the named_begin). la13 `l1: begin : l1`: slang rejects |
| V var locals | va01-va07 | 4 convert (two declarators, initializer and `var signed` with no dims, a fork block, a package task). va03 (a typedef type: explicit, the law is silent, another cause), va07 (a package-level `var`: the law is silent, another cause), va06: Surelog and slang reject |
| M leak | ma01-ma18 + twins (26) | 15 convert (ma01n ma03n ma05 ma06n ma07 ma11 ma12 ma13 ma14 ma15 ma15n ma16 ma17 ma17n ma18). Residues: ma01 ma02 ma03 ma04 ma09 ma10 (the law abstains, base object), ma06 ma06b ma06c ma06d (two definitions), ma08 (a conditional write: the law is silent, same bytes as the base) |
| P bit-select fold | pa01-pa10 + pa03n (11) | 7 convert (typedef'd parameter, 8-bit formal bit 5, a parameter valued by a parameter, a package localparam, a chain of three in a generate-for, two calls of two parameters, pa03n). pa03 (always_comb): equal on base and ours. Residues: pa05 (import together with the qualified name: located, a typespec cause remains), pa08 (a direct `pkg::P[1]` select: 663's / 520's ground, untouched), pa09 (an unsized initializer, as p08) |
| G generate port call | ga01-ga05 | 4 convert (two packages, import of the second; header wildcard in a generate-for with a nested if; generate-if inside generate-if; the packages' order swapped). ga04 (import inside the generate block): nearer, another cause |

The master's cells that stay at the base's distance:
- **g01, g04**: QUALIFIED calls (`pk::g(a[i])`). The base writes a ref_obj named
  `pk::g(a[i])` for the whole call on the definition view's port, so the law's site (the func_call
  it binds) is not reached. Golden binds `pk::g`. A gap of the base's road, not of the predicate
  (residue g01 in CLAUSES).
- **g02**: golden binds nothing on that definition-view call (an explicit import with a
  generate-if around a generate-for), and the law does not fire there.
- **ga01 / ga05 settle the "first package" question**: with two packages declaring the name, golden
  binds the package declared FIRST, even when the other one is imported.
- **p01-p05**: they put the bit-select on the ACTUAL (`h(pk::PP[0])`). The law acts on a
  bit-select of the FORMAL inside the body (`return x[1]`) folded through the call, so none of
  them reaches its site, and their remaining differences are other causes. My pa cells take the
  law's construct: 7 of 10 convert.

Grid invariants and the cell that flips each:
- one instance: ma12, ma15, pa07, l06 flip it;
- no generate: ma05, ma15, ma16, la09, pa07, ga02 flip it;
- one package: ga01, ga05;
- the actual a reference: ma01, ma02, ma09, ma10, ma11;
- written once: ma07, ma17, ma18;
- one definition: ma06, ma06n.

## 6. Objects (every cell, both modes; idlist + idnew + unreach)

- No key above golden's and the base's count in any cell, except in five elaborated cells (l20,
  l22, v12, l06, v04). There the objects of the base's unreached generate-scope copy take the
  law's form.
- Counts in those five cells (unreached, base to ours):

  | cell | unreached | what changes key |
  |---|---|---|
  | l20 | 60 to 57 | 3 if_else, 3 + 3 assignment and 3 bit_select change key |
  | l22 | 53 to 51 | 2 if_else, 2 + 2 assignment and 2 ref_obj change key |
  | v12 | 62 to 62 | 3 ref_typespec move from 0:0 to 4:11 |
  | l06 | 226 to 220 | 6 if_stmt, 6 for_stmt, 6 assignment and 6 bit_select change key; 6 named_begin gone |
  | v04 | 61 to 61 | 3 ref_typespec move to 11:11 |

- Reached objects beyond golden never rise in any cell, and no cell has more unreached objects
  than the base.
- Parent comparator (`--parent 3`) on every moved cell: the only parent records are the base's
  own. These are the import_typespec parented per view (golden keeps one unparented) and the
  `$unit` struct_typespec without parent (ma14; the base has it parentless too). None is on an
  object a law writes.

## 7. Where § pkgParamBitSelFoldLoc666 meets pass 663's genCaParamBitSelFold663

One location rule, two operands. UHDM's reduceBitSelect gives the fold the START of `op` (the
constant its base operand reduces to) and a one-column end. The laws differ only in what `op` is:
- **663**: a direct select of a module parameter in a generate-scope continuous assignment. `op` is
  the parameter's value constant, located at its default value's first column.
- **666**: a select of a FORMAL folded through a call whose actual is a qualified package parameter.
  `op` is the reduced actual, a constant at the qualified reference's place at the call.

Golden pa08 shows the first form on a package parameter: `assign b = pkg::P[1]` in a generate
block folds to `1'b1` at 2:29-2:30, the package parameter's default value. Pass 663 abstains there
(its b14). The two laws never write the same statement:
- 663 needs a select as the whole right side;
- 666 needs a call, and its site is the module-level emitContAssigns;
- the generate-scope call (p11, p12) is neither law's (a residue of both).

## 8. Switch-off identity (verified binary; the whole probe set plus the pass's residue cases)

The run covers 49,384 dut.sv: all of tests/probe, including both passes' new cases, plus the
residues of tools/probe/r11u666repro and v11u666repro. Both modes give 98,768 runs per
comparison, and each run of each pair records its exit status. Two comparisons:
- the verified binary with `R11U666_OFF=1` against the pristine binary;
- the verified binary with `R11V666_OFF=1` against the implementer's binary.

Result: 98,766 runs are byte-identical with equal exit statuses in both comparisons.
- Exit statuses: 0 in 98,738 runs, 3 in 4 and 4 in 24 (slang rejects the source).
- The other 2 runs are elab-mode runs where all four binaries exit 139: r10uvm193repro/
  g193_c_argface and r11u296repro/cases/CI/ci06_struct_member. The pristine binary crashes there
  the same way and writes no file, so this is a crash of the base, not of the pass.

## 9. Gate

Prediction (written before the run), `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`
on the frozen verified binary:
- probe: `regressions=0`, the 7 conversions the implementer measured
  (§ pkgParamBitSelFoldLoc666: r11u144repro/grid/pf/a, pf/e,
  r11u149verify/cases/pf/n04_concat_param_repl, r11u546repro/cases/P/p01_whole_rhs, p06_child,
  p12_pkg_func_call, v11u144repro/brk/pf/x3), and only-fresh = 144 (r11u666repro 100,
  v11u666repro 44). My fixes only abstain or correct within the leak's member value and one label
  kind, so no other mover is expected.
- surelog: `regressions=0 conversions=0`.
- uhdm2rtlil: `regressions=0 conversions=12`: the six targets in both modes.
- svtests: `regressions=0 conversions=0 changes=0`. Of the 180 rows that are not equal at the
  base, no test source holds a labelled procedural statement, an implicit-type `var` local or a
  call with a qualified package-parameter actual. Two constraint tests match a loose label
  pattern, and the Tnoc row is a user exception. The UVM rows read the bundled library, so their
  content may move without a verdict change: the content scan reads them.

Measured (the frozen verified binary, md5 eba6f7e48fd9168f2e23312fc2d714d8; exit status 0):
- probe: `regressions=0 conversions=7 changes=0 only-fresh=144 only-committed=0`. The 7
  conversions are exactly the 7 predicted rows.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=12 changes=0 only-fresh=0 only-committed=0`. The 12 are
  the predicted six targets in default and testflags.
- svtests: `regressions=0 conversions=0 changes=0`.

Content scan (`scripts/content_scan.sh` of the gate against the control sweep of 8ad517f19):
- 53,946 pairs differ in bytes. 53,576 are STRICT_EQUAL and 4 are RAW_STRICT_EQUAL. 366 moved:
  144 ONLY_SWEEP, 11 STRICT_NOTEQUAL and 211 NOT_EQUAL.
- 144 ONLY_SWEEP: the new probe cases (r11u666repro 100, v11u666repro 44).
- probe, 7: the 7 predicted conversions.
- uhdm2rtlil, 12: the six targets in both modes (converted).
- uhdm2rtlil const_func_case_chain, both modes: § evalBodyFormalArgBare666 removes three
  ref_typespecs on the bare formal arguments `width`, `cfg` and `lane_no` of
  `pk::get_conv_lane_formats(...)` (line 35). Golden has no vpiTypespec on those three ref_objs.
  The move is toward golden; the first divergence is unchanged.
- Checkout-path noise, 36 + 9 + 156 rows: uhdm2rtlil ibex_* and prim_lfsr_perm (36), the Surelog
  UVM-library rows (9), and sv-tests chapter-16, chapter-18 and UVM rows (156). Each row was rerun
  with the pristine binary on its own command line in this worktree. Every rerun gives the gate's
  content (STRICT_EQUAL with `--canon-fullname 2`, exit status 0): the move is the checkout path,
  not the pass.
- No unpredicted mover.

## Landing check (master, land-change 1a)

On the landing binary (head after passes 663 and 665): 29 held-out
cells in both modes (`landing/<cell>/dut.sv`: l01 to l07 labelled
statements, v01 to v04 `var` locals without a type, m01 to m08 struct
members written in function bodies and the formals they leak to, p01
to p05 package parameters as arguments and their folded bit-selects,
g01 to g05 calls as port actuals in generate blocks). Every run exits
0; 14 from not equal to STRICT_EQUAL per mode, 3 nearer, none further;
reached objects beyond golden rise nowhere and no cell holds more
unreached objects than the base. The first clause pair of every law of
both clause tables rerun (28 cells, both modes): every run exits 0, 21
convert per mode, none further.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: yosys_issue_538_labeled_statements,
var_decl_in_block, func_struct_return, func_struct_local_return_comb,
ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor and
PkgParamAsFunctionArg equal in both modes; the downstream verdicts
unchanged. Probe: 7 older cases from strict-not-equal to equal (the
located fold of a package parameter's bit-select; passes 144, 149 and
546), 144 new cases, all equal. Surelog suite and sv-tests: no row
moved. Content scan against the control sweep: these rows and one open
row, const_func_case_chain (both modes), moved toward golden as the
verifier read it (three typespecs gone from bare formal arguments); no
other row moved.
