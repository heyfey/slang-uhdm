# Pass 722 verifier (v11u722repro): ACCEPT-WITH-FIX for all five laws

Verifier of r11u722repro. Base 6a0c4717a (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4), in the implementer's worktree, the implementer's patch
applied. Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.
Both modes for every cell (default, and `-elabuhdm` / `--elabuhdm`).

## Verdict per law

| Law | Verdict | Fix (switch) |
|---|---|---|
| § ovCatParamFoldsBin722 | ACCEPT-WITH-FIX | § ovCatSelectKeepsOp722v (R11V722_OVCATSEL_OFF) |
| § genProcAssertParamRef722 | ACCEPT-WITH-FIX (widened) | § genProcAssertActionParamRef722v (R11V722_ASSERTACT_OFF) |
| § genInitialParamRef722 | ACCEPT | none |
| § genCaReplOperandWidth722 | ACCEPT-WITH-FIX | § genCaReplElemSelectKeepsOp722v (R11V722_REPLSEL_OFF) |
| § genCaUnsizedCloneOwnRefsUnbound722 | ACCEPT-WITH-FIX | § unsizedRefUnboundAtSite722v (R11V722_UNSZSITE_OFF): no save-time step any more |

prim_lfsr_perm: the verified binary writes the implementer's bytes on the
row's default and testflags command lines (and on ibex_dummy_instr's), so
the conversion stands; the gate below reads it.

## Reproduced

- The master's four cells, both modes, on the implementer's binary: every
  number of the brief (order-free distance, objects missing, objects
  beyond golden, verdicts) reproduced exactly.
- The implementer's grid (157 cells, both modes) on the verified binary:
  every case under tests/probe/r11u722repro STRICT_EQUAL in both modes.
- R11U722_OFF=1: the base's bytes on all 280 cells x 2 modes (the
  implementer's 157, my 119, the master's 4). R11V722_OFF=1: the
  implementer's bytes on all 560. Each of my switches alone changes only
  the cells of its own fix (table below). Exit status 0 everywhere.

## Fixes

1. § ovCatSelectKeepsOp722v. Golden keeps the operation (at the actual's
   span) when a bit, part or indexed-part select gives bits of the
   concatenation: cases O o02 `{K[3:0], 4'h5}` against o01 `{K, 4'h5}`;
   o03 `K[0+:4]`, o09, o13 (in a replication), o14 (under a cast), o17
   (under `+`), o18 (under `~`), o19 and o22 (in a ternary's branch) keep
   it; a select only in a ternary's condition (o15) or a call's argument
   (o16) folds. The implementer's law folded all of them: a value golden
   does not write (A va02 va14, O o02..o21; idnew 4 in each). Now they
   keep the base's bytes (the base's operation; golden's own operation
   there differs from the base's in other fields, a residue of the base).
2. § genProcAssertActionParamRef722v. Golden keeps the parameter
   reference in the ACTION statements of an immediate assertion too (pass
   and else): B vb21 `assert (d != 8'h0) x = 8'(P);` against vb22, the
   same statement beside the assertion (folds); vb10 vb23 vb24 vb25 vb26
   (assume, cover, an `if` inside the else action). Implementer's law: the
   base's bytes there (CMP_FAIL); now STRICT_EQUAL in both modes.
3. § genCaReplElemSelectKeepsOp722v. A select in the replicated element
   keeps the operation: D vd22 `{{2{W[3:0]}}, 8'h0}`, vd26 `NIB[3:0]`,
   vd27 `NIB[0]` against vd23 `{{2{NIB}}, 8'h0}` (folds). The element's
   sole-operand exemption in genTernConcatSafe23 let the select through:
   vd22 was STRICT_EQUAL on the base and CMP_FAIL on the implementer's
   binary (order-free distance 12 -> 308).
4. § unsizedRefUnboundAtSite722v. What binds the references after the law
   ran: the generate-local Rhs binder of emitGenScopes (the deep20 walk;
   it runs after the law in the same cont_assign) binds every unbound Rhs reference to a variable of
   the scope. The fix leaves the law's references unbound THERE, and the
   drain before the save is no longer run (it clears the list and
   returns). The drain was wider than the law: it cleared every recorded
   reference bound to the scope's variables by ANY writer, and in the
   elaborated view the copy of the scope that a hierarchical reference
   names holds bindings golden keeps: F vf17 (`assign q = g[1].x;`), vf18
   (`g[0].x`), vf01..vf05 vf09 vf10 vf12 vf14 vf15 (`g[0].x`): base
   STRICT_EQUAL, implementer STRICT_NOTEQUAL actual (golden `a` bound in
   that copy, ours unbound); now STRICT_EQUAL. The deep20 walk also
   descends a system call's arguments, so F vf16 `en ? $unsigned(a) : '0`
   converts (golden unbound) against vf20 `8'h0` (bound). With the fix
   off (R11V722_UNSZSITE_OFF=1) the implementer's bytes, the drain
   included. The implementer's elaborated F cells (f01 f04 f06 f12 f16
   f17 f18, w04) keep STRICT_EQUAL and read closer to golden's dump
   (order-free 87 -> 75 on f16, 520 -> 502 on w04).

An elaborated-view abstention for the unsized law was tried first and
measured worse (the implementer's elaborated F cells went back to the
base's dump, 75 -> 87); it is not in the patch.

## The master's items

1. w01, the override law fires nowhere. Every parameter of w01 is a
   one-dimensional vector or an `int`: Surelog reduces its own listing, so
   the override road (ovUnreduced9: the referenced parameter's elaborated
   value is unreduced) is never entered, and the base's fold already
   writes golden's form at every override: the param_assign Rhs of all 50
   leaf parameters of the five leaf instances under m_default, m_concat,
   m_literal and the top (form, span, decompile, size, const type) is
   identical between golden and the base in both modes (only the port
   list `d, e, f` differs, a declaration quirk). Golden's values: m_concat
   by_header (C overridden by `{4'hA, 4'hB}`): P `8'b10101011`, N `1011`
   (4 bits, truncated), Wd `8'b10101011` at size 8 (not widened to 12),
   S `8'b10101011` (bits as LRM), I `8'b10101011` size 8; m_literal (C =
   8'h55): `8'h55` HEX at the formal's size (N size 4 with decompile
   8'h55, Wd size 12); by_local LC = `{C[3:0], 4'hF}` per instance
   (00101111 / 10111111 / 01011111): golden folds the OVERRIDDEN C, never
   the default. So the law's clause "the kept initializer" is the
   unreduced (multi-dimensional packed) parameter, and the one-dimensional
   neighbours are not a gap: the base covers them. On the law's own road
   my held-out grid A (20 cells) varies the home (header parameter of a
   middle module overridden per instance, va01: per-instance values
   right; localparam with an operand reading an overridden parameter,
   va13), the formal (1-D, int, untyped, signed, 128, 33, 65 bits,
   typedef), the operands (negative signed, x/z digits, replication with
   a computed count), the site (generate-for, generate-if, positional
   override, package-qualified actual): 15 of the 16 cells where golden
   folds now convert; va23 (a packed struct formal) is the law's
   abstention (golden folds, residue). Every folded value equals the LRM
   bits (va07 128 bits, va08 33, va09 65, va10 `-4'sd3` as 1101, va11
   `{(W/2){2'b10}}`).
2. w03. The 29 keys are not lost objects. By parent chain: golden folds
   the instance copies to BIN and keeps the operation only in the
   definition's generate scope (`named_begin work@rep.g`), with its leaf
   constants unparented and the signed `4'sd3` with a ref_typespec. The
   base wrote the operation in the definition (leaves parented there, no
   typespec on 27:29: a base difference) AND in both instances (leaves
   unparented, typespec on 27:29), and those instance copies matched
   golden's definition keys by accident. Parent ignored, no key falls
   below golden's or the base's count except `int_typespec 0:0` (3/4/2)
   and `ref_typespec 0:0` (136/123/119): the typespec of the instance
   copies' 27:29 constants. The definition section of the dump is
   byte-identical between base and patched. Every right-hand side reads
   golden's form and bits in both modes (cmp 32 and 16 bits at W = 32 and
   16, b33, b64, b65, b128 = 127 ones and a zero, two `10101001`, nest
   `11001100`, par `10011001` / `01100110` per NIB, sg `11110011`, mix the
   operation): all LRM bits, BIN multiset identical to golden's.
3. w02. The default mode converts. The elaborated STRICT_NOTEQUAL is the
   fullname of the ref_typespec of the `case (W) 4:` item constant
   (28:13): golden none, ours `work@top.c0` on BOTH binaries (base and
   patched have 28 such ref_typespecs). `ref_typespec under a constant`
   30/58/26: the four missing on patched are golden's ref_typespecs of the
   constant 17:25 under GL's param_assign (`localparam int GL = k + W;`),
   missing on the base too; the 28 the base had beyond golden are exactly
   the assert/assume/cover/initial/final folds the two laws remove. The
   module-level controls (lines 12, 13, 15) keep the base's bytes. My B
   grid (31 cells) varies the read (bare RHS, cast, function argument,
   case expression, repeat count, ternary, package parameter, generate
   localparam, NBA, select), the process (initial, final, always_comb,
   always_latch, always @*, always_ff), the scope (for, if) and two
   instances: all STRICT_EQUAL in both modes on the verified binary.
4. w04 and the step before the save: answered by fix 4. No law clears a
   field at save time any more; the references stay unbound where they
   are written. Default mode stays CMP_FAIL (454 -> 430, as the
   implementer's): the first three causes left are the base's, untouched
   by the pass.
5. ibex_dummy_instr: the verified binary writes the implementer's bytes on
   both command lines.
6. The older laws: every case of r11u23repro, r11u27repro, r11u710repro,
   v11u710repro, r11u715repro, v11u715repro (593 cases, both modes) on the
   base and verified binaries: 10 cells per mode move. r11u27repro
   Ua25_concat3, Uw01_concat, Uw08_concat, Uw64_concat, Uw128_concat and
   u04_concat_sized stay STRICT_EQUAL and read closer (order-free 62-67 ->
   6-8 elaborated, unchanged default); r11u715repro E e01 e02 e05 e06
   (residues) convert to STRICT_EQUAL in both modes. None further.
7. The B pairs: the implementer's clause table named pairs where golden
   does the same on both sides ("alike": b37/b38, b44/b39, b47/b48,
   b40/b41, b46/b25, d23/d22, d30/d29, d27/d32, f12/f17, a01/a07) and
   pairs that vary more than one property (a19/a31, b36/b29, f04/f20,
   f13/f11, f14/f18). The former are taken out of r11u722repro/CLAUSES
   (coverage, not boundaries); the latter are replaced by one-property
   pairs: va22/va24 (untyped against typed formal), vb29/vb31 (final
   against always_comb), vf01/vf07 (`'0` against `8'h0`), vf21/vf22 (own
   against module variable Lhs), vf24/vf23 (own against ancestor
   variable).
8. Switch-off identity: above; suite rows by the gate and the content
   scan.

## Residues

- A va22, pf01: an untyped formal read by a continuous assignment
  narrower than the value: golden keeps the BIN's bits and resizes only
  (`10'b1010100101`, BIN 10 bits, size 8); the base's in-place resize
  truncates the bits. pf01 (a one-dimensional `logic [9:0]` actual, no
  pass-722 law) shows it on the base alone; va22 reads closer than the
  base (gn 35 -> 4).
- A va23: a packed struct formal: golden folds, the law abstains.
- O o01..o22, A va13 va14 va02: CMP_FAIL for the base's own listing of
  the concatenation parameter (golden `vpiReordered`).
- D vd04 (`-4'sd3` operand), vd06 (x digit), vd18 (64-bit element): the
  law abstains (base bytes); vd05 closer; vd26 a base file-field residue.
- The definition-level leaf constants of a folded generate-scope
  concatenation: golden unparented, ours parented (base difference; D
  vd12, w03, the implementer's D cells).
- w02 elaborated: the case item constant's ref_typespec fullname.

## Axes left fixed

Every held-out cell is one file, top module `top`; overrides by name
except va17 (positional); no interface (the implementer's b46 covers an
interface generate scope); no class.

## Gate prediction (written before the gate)

- probe: only-fresh = this pass's cases (129 + 96), no regression.
- surelog: no mover.
- uhdm2rtlil: prim_lfsr_perm default and testflags CMP_NOTEQUAL ->
  CMP_EQUAL; content moves on ibex_dummy_instr (both modes, toward
  golden), nothing else.
- svtests: no verdict mover; content may move on rows with an immediate
  assertion or initial in a generate scope reading a parameter.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 714 to 720
(`src/law/LawState.h` merged by hand: every pass's block is
present), against that head's binary. Four held-out cells
(`landing/w01` to `w04`) and the 18 cases of the nine clause
pairs, both modes; every run exits 0, every cell is legal for
both tools in both modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| w01 overrides by concatenation-valued vector parameters, three instances | 306 to 306: the base's bytes (the law's ground is an unreduced packed parameter; item 1) | 342 to 342 |
| w02 asserts, initial and final blocks in generate scopes, two instances | 758 to 366 (102 to 74; 140 to 24), CMP_FAIL to STRICT_EQUAL | 788 to 528 (106 to 78; 72 to 16), CMP_FAIL to STRICT_NOTEQUAL (fullname, the base's) |
| w03 replications of 8 to 128 bits in a generate scope, two instances | 952 to 564 (141 to 150; 151 to 52) | 1434 to 664 (141 to 150; 217 to 58) |
| w04 unsized constants beside scope-local references | 454 to 430 (8 to 8; 88 to 88) | 520 to 502, STRICT_EQUAL on both binaries |

Named counts. w03: golden's objects missing rise from 141 to 150
and 29 keys of parentless constants (golden 1, base 2, landing 0)
read below golden: golden's are the leaf constants of the
definition's operation, which we do not write on the base either;
the base's two were the instance-level operation's leaves, which
matched golden's key by accident and are now folded into the BIN
constant golden writes at the instance (item 2 of the
verification; the definition section is byte-identical to the
base). The same reading holds for the first cases of
§ genCaReplOperandWidth722 and § genCaReplElemSelectKeepsOp722v's
second case. w02 and § genProcAssertActionParamRef722v: the
reference under a constant reads 26 where golden has 30 and the
base 58 (9, 13, 13 in the pair's case): the four are under the
generate block's localparam and missing on the base too (item 3).

B pairs: the first case of every pair converts (STRICT_EQUAL in
both modes) but for § ovCatSelectKeepsOp722v and
§ genCaReplElemSelectKeepsOp722v, whose first case is the
abstention (the base's bytes) and whose second is the law's side
(nearer or equal); the second case of the other pairs keeps the
base's bytes. No new object key; no cell further from golden.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil prim_lfsr_perm converts (default and
testflags) and its downstream row goes from EQUIVALENT to
IDENTICAL; 225 new probe cases, all EQUAL; Surelog and sv-tests:
no mover. Content scan against the sweep of the previous head: the
row, the new cases and the open row ibex_dummy_instr in both
modes, which moves toward golden and stays not equal (item 5 of
the verification). The sv-tests tnoc database reads strictly
equal to the previous head's (its dump holds the sweep's work
directory).
