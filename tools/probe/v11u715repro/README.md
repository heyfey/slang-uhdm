# Pass 715, verifier (v11u715repro)

Base 1122a348a (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Verified in place in the implementer's worktree (the patch applied, not
rebased). All cells are read in both modes (default; Surelog `-elabuhdm`
against ours `--elabuhdm`), with the collection on. Triples read
golden / base / verified. "ofd" is the order-free distance (multiset of
dump lines, `id:N` normalised, indentation stripped); "go" golden's
object keys ours lacks; "oo" our keys golden lacks; "idnew" keys the
verified database holds more often than golden and the base.

## Prediction of the gate's movers (written before the gate)

- probe: `regressions=0`, the implementer's nine new cases only-fresh
  (STRICT_EQUAL); no other probe case changes.
- surelog: `regressions=0 conversions=0`.
- uhdm2rtlil: `regressions=0`, conversions ff_nested_cfg_guard in default
  and testflags (two lines), nothing else.
- svtests: `regressions=0 conversions=0 changes=0`.
- Content scan: besides the probe cases and ff_nested_cfg_guard, only
  open rows whose sources hold a struct parameter defaulted to a package
  parameter built by a member-writing function, each read against golden.

## Verdict per law

| Law | Verdict |
|---|---|
| § ovDefAsmRefFold715 | ACCEPT-WITH-FIX (§ asmRefPkgHolderBits715v, § ovDefUnsizedFillAbstains715v) |
| § leftoverCloneRefChainName715 | ACCEPT, one named residue (k02b, k10: a name on a clone inside a struct copy golden does not build) |

ff_nested_cfg_guard (uhdm2rtlil) reads STRICT_EQUAL on the verified
binary in both modes (gate below).

## What broke and the fixes

1. **The fold wrote the ACTUAL's bits into the definition listing**
   (§ asmRefPkgHolderBits715v, `R11V715_PKGBITS_OFF`). The drain took the
   bits from `elabParamPa[base]`, the LAST elaborated listing of the
   package parameter's symbol. A module that imports the package lists an
   import copy of that symbol under every instance; where the module's own
   parameter has the package parameter's name, golden and ours give that
   copy the instance's ACTUAL. So the definition listing got the last
   instance's override: k03 golden `11110000001111001` (the default
   `mk(8'hF0)`), implementer's binary `10000001001111001` (`CFG2`); the
   same on k02, k04, k06, k11, k13, k14 (7 of 19 held-out cells, both
   modes). The master's cells read right only because their last
   instance happened to carry the default's value (j01 m3.c, j02 b2).
   Fix: the emitter records the PACKAGE holder's own elaborated
   param_assign (`pkgHolderPa715v`, LawState.h) and the drain reads it for
   a DEFINITION-listing entry (R1's and this law's). Elaborated entries
   keep the old read: there the R1 predicate does not see a defparam
   (k01: golden INT 4729, the defparam's value, at the defparam'd
   instance; reading the package bits wrote the default's). Pair k03 / k17
   (golden's import copy carries the actual with the colliding name, the
   default without); after the fix every definition listing of the grid
   but the abstentions carries golden's value bit for bit. The base's own
   R1 had the same wrong read for a non-overridden first instance beside
   a later override (k15: base `CFG2`'s bits, golden and verified `CFG`'s).
2. **A value golden does not write where its value is not the LRM's**
   (§ ovDefUnsizedFillAbstains715v, `R11V715_FILLABSTAIN_OFF`). A builder
   member written with the unsized fill `'1` (x01 `c.b = '1` on an 8-bit
   member): golden's package value and definition listing read
   `00000101000000011` (the member is 1), the LRM all ones; our package
   listing (an older law) has the LRM's bits and the fold copied them.
   The law now abstains when the builder chain (followed through whole
   reads of a formal or a parameter, x04) writes `'1`; the base's
   func_call stands. Minimal source of the Surelog value (internal record
   only, nothing filed):

       package p; typedef struct packed {logic [7:0] a; logic [7:0] b;} t;
         function automatic t mk(); t c; c.a = 8'd5; c.b = '1; return c; endfunction
         localparam t C = mk(); endpackage
       module m #(parameter p::t P = p::C) (); endmodule

   golden `C` = `0000010100000001`, LRM `0000010111111111`.

## The master's items

1. **j02.** Key `constant '' 44:27 ^param_assign`: 3 / 3 / 4 both
   modes. Golden's three: `child`'s definition listing (44:27-44:33, BIN
   130) and the elaborated `c0`, `c2` (44:27-44:36). The base's three: the
   elaborated `c0`, `c1`, `c2`. The fourth is the definition constant the
   law adds, golden's field for field (BIN, vpiSize 130, vpiConstType 3,
   decompile bare, ref_typespec `(work@child)` to `cfgp::cfg_t`, span
   44:27-44:33; the definition parameter's BIN too). The surplus is the
   base's `c1` constant: the PATTERN-literal override, where golden writes
   the actual's operation tree (68:16); older, untouched (pn diff has no
   line there). `ref_typespec ^constant` 73 / 79 / 80: the +1 is the same
   definition constant's reference. Builder-call override (`c0`) and
   positional `#(cfgp::CFG2)` (`c2`): no write where golden does not.
   `bare` (bare `CFG` through the import): its definition listing was
   already golden's on the base and is unchanged. ofd 9268 / 9245
   (default), 9265 / 9242 (elab); go 1123 / 1123; oo 542 / 542.
2. **j01.** The reference the law adds is `ref_typespec (work@child)` on
   `child`'s definition constant (44:27-44:33), golden's (1 / 0 / 1).
   The base's three above golden are clones of member `u`'s value in our
   surplus struct copies (31 clones against golden's 24 at the builder
   argument) net of four golden references we lack (37:36). Every
   definition listing equals golden's block line for line in both modes
   (base 27 lines off): `child` from `cfgp::CFG`
   (`...0001000000010...0110`, 130 bits), `mid` from `cfgp::CFG2` (already
   golden's on the base: `mid`'s first instance `m2` is not overridden,
   R1 wrote it). The value is the declaration default's: `mid`'s
   definition carries `CFG2`'s bits while `m2.c` and `m3.c` (relays) read
   `CFG2` and `CFG`. ofd 7921 / 7903; go 893 / 892; oo 523 / 522.
3. **j03, the bits.** All 18 listings (3 parameters x definition + 5
   instances) equal golden's in both modes: PW/PK 200 bits
   `0x5ffff0000ffff0000000000000000000001` (G[*].l PW `0x9...`), PB 1 bit
   `1`; base: the definition PW kept the func_call. Top bit set (k03
   `8'hF0` in the top member, k04 a signed struct with `-8'sd3`): golden's
   bits after the fix. A value that is not the LRM's: the `'1` fill above
   (x01, x04: abstains). ofd 2746 / 2728 (d), 2795 / 2777 (e).
4. **j04.** The law fires on the interface `cbus` and the module `user`
   definition listings (golden's BIN); the localparams `Ways` and `Copy`
   are not the law's (base = verified, both modes); the rest of the
   golden-verified diff is older (import copies HEX against golden's BIN).
   ofd 9558 / 9480.
5. **Pass 708.** All 148 cases of r11u708repro and v11u708repro (tests and
   tools) in both modes: none further from golden, no idnew; 10 convert to
   STRICT_EQUAL (F f07, f09, f13, f14, f15, f16; P p00, p01, p02, p04) in
   both modes; d03 and f10 are rejected by slang (both binaries). The
   abstention "the instance OVERRIDES the parameter" (708's CLAUSES) is the
   shape of F f07 to f16 and P p00 to p04: each converts. The
   once-per-definition rule of 708's verifier (f17): idnew 0, ofd 1352 /
   1321, go 167 / 165, oo 24 / 22 (the fix's package bits also move f17
   nearer; implementer's binary 1346).
6. **The NAME.** Golden's rule, measured: every TYPED value a struct copy's
   member owns has the member reference's name (j01 23 of 23, j02 29 of
   29); the shared value owned by a param_assign keeps `cfgp` (j01 1).
   Verified: 31 of 31, 36 of 36 (base 14 of 26, 18 of 33). `cfgp` / chain
   names: d01 3 / 7 / 3, 13 / 12 / 15; d12 3 / 11 / 3, 21 / 24 / 31; d09
   3 / 5 / 3, 11 / 9 / 11; d02 3 / 6 / 3, 19 / 16 / 19 (chain counts above
   golden where we build more copies than golden: each extra copy's clone
   takes that copy's member name, which the base already writes on the
   copy's member reference). Three-level nesting with a parameter `P`
   (k07): every level's chain starts `work@dut.c0.P.cfgp::cfg_t.m...`, as
   golden's. Residue: k02b (a body parameter) and k10 (an untyped
   parameter): the law writes `CFG.cfgp::cfg_t.a` / `work@dut.c0.CFG.
   cfgp::cfg_t.a` on the clone of a struct copy golden does not build
   (k02b against k20: golden builds the package parameter's `CFG.` copy
   for a header parameter only); the base already writes that name on the
   copy's member reference; ofd unchanged (414, 681). Named in CLAUSES.
7. **b06 and c03.** Key `constant '' 11:52 ^param_assign` (c03 12:52):
   1 / 1 / 2 both modes. Golden's: the definition listing (11:52-11:58,
   BIN `000001011`); the base's: the elaborated `u_child` constant
   (11:52-11:61, UINT 3, ct 9) where golden writes the cast operation
   (15:14). The verified binary writes both: golden's (new) and the
   base's older one. Named in CLAUSES (with the pattern override k12, the
   same shape).
8. **The B pairs.** b01 / b03: golden differs (definition constant
   against operation): kept. f01 / f05: golden writes the same fold on
   both sides (the override is not a boundary of golden; the law drops
   R1's `!overridden` for the definition listing): not a pair, removed
   from CLAUSES. f02 / d12 and d11 / f08: coverage, golden folds on both,
   removed. d01 / a01: golden has a chain-named clone in d01 and no
   struct-valued member in a01: kept. d12 / d01: coverage, removed.
9. **Switch-off identity.** 213 cells (implementer's 32, pass 708's 148,
   the master's 4 and c03, mine 28) x 2 modes and 41 suite rows of the 47
   tests whose sources hold a struct-typed parameter defaulted to a
   package parameter (Surelog 15, uhdm2rtlil 32, sv-tests 0, through
   fence.py; 82 row runs, 8 of them slang-rejected: ArianeElab,
   ArianeElab2, ParamOverload3, TaggedParam). On every legal run:
   `R11U715_OFF=1` = base bytes; all four switches = base bytes;
   `R11V715_OFF=1` = implementer's bytes; my two switches = implementer's
   bytes; each implementer switch with mine off = the implementer's binary
   with that switch. Exit status 0 of all three binaries on every legal
   run (d03 and f10 of pass 708 are rejected by slang: no database from
   any binary). The verified binary differs from the implementer's on 15
   legal cells per mode (k01-k04, k06, k08, k09, k11-k15, x01, x04 and
   708's f17) and on no suite row; from the base on the suite rows
   ff_nested_cfg_guard and struct_param_func_config only (both modes).

## Attack grid (tools/probe/v11u715repro/cases)

Axes: override form (defparam k01, builder call, pattern k12, concat
k13, ternary in a generate k08, a module localparam k09, positional,
same value k19), declaration (body parameter k02/k02b, header, untyped
k10, no import k18, a name other than the package parameter's k07/k17),
place (generate-if and -for k06, interface in a generate k11, two
definitions k14), order (override first k16 or last k15), value (top bit
k03, signed negative k04, x member k05, unsized fill x01/x03/x04, nested
three levels k07). Definition listing against golden, verified binary:

| cell | golden | base | verified |
|---|---|---|---|
| k01 defparam | BIN default | func_call | golden |
| k02 body, override | BIN | func_call | golden |
| k03 top bit | BIN F0.. | func_call | golden (implementer: the actual's) |
| k04 signed | BIN | func_call | golden (implementer: the actual's) |
| k05 x member | struct_var | func_call | func_call (abstains) |
| k06 `'1`, generate | BIN (b = 1) | func_call | func_call (abstains) |
| k07 nested, `P` | BIN | func_call | golden |
| k08 ternary, generate | BIN | func_call | golden |
| k09 localparam actual | BIN | func_call | golden |
| k10 untyped | BIN | func_call | func_call (gap) |
| k11 interface, generate | BIN | func_call | golden |
| k12 pattern | BIN | func_call | golden |
| k13 concat | BIN | func_call | golden (implementer: the actual's) |
| k14 two definitions | BIN, BIN | func_call x2 | golden |
| k15 plain then override | BIN | the actual's | golden |
| k16-k19 | BIN | func_call | golden |
| x01 `'1` / x04 nested `'1` | not LRM | func_call | func_call (abstains) |
| x02 / x03 / x05 | BIN | func_call | golden |

Coverage: of the 25 cells where golden folds the definition listing, the
verified binary writes golden's value in 21; the abstentions are k10
(untyped), k06, x01, x04 (`'1`); none writes another value. No cell is
further from golden than the base (ofd, go, oo), both modes; the only
idnew keys are the named k12 / b06 / c03 / j02 shape and j01's golden
reference.

What all cells share: one package `cfgp` with a member-writing builder;
the reader imports the package (but k18); one file. Not varied: a builder
in another package than the struct type, a class parameter.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit status 0.

- probe: `regressions=0 conversions=0 changes=0 only-fresh=9 only-committed=0`
  (the implementer's nine cases).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`:
  `CONVERSION ff_nested_cfg_guard default CMP_NOTEQUAL -> CMP_EQUAL`,
  `CONVERSION ff_nested_cfg_guard testflags CMP_NOTEQUAL -> CMP_EQUAL`
  (strict: equal, both modes).
- svtests: `regressions=0 conversions=0 changes=0`.

The movers are the prediction's, nothing else.

## Content scan (gate against the control sweep of 1122a348a)

`content moved: 167` (the script exits 1 when content moved: its normal
value). 54163 pairs differ in bytes; 53994 STRICT_EQUAL.

| pairs | verdict | read |
|---|---|---|
| 9 | ONLY_SWEEP | the implementer's nine probe cases (STRICT_EQUAL to golden) |
| 2 | NOT_EQUAL | ff_nested_cfg_guard default and testflags: the gate's conversion |
| 156 | NOT_EQUAL | sv-tests rows that include the bundled UVM: this tree's sv-tests stage takes UVM from the worktree, the control from the main checkout (the path only). A spread sample of 12 (every 13th: uvm_files, chapter-18 x5, chapter-16 x2, generated x4) rerun with the BASE binary on the row's own command line reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's database in all 12 |
| 1 | RAW_STRICT_EQUAL | probe r11u123canon t07_nested_struct_dag16 (too large for the canonical walk; the implementer read it the same way) |
| 1 | RAW_STRICT_EQUAL | sv-tests generated tnoc (too large for the canonical walk) |

No Surelog-stage row and no other uhdm2rtlil row moved. The suite rows
of the identity check (struct_param_func_config among them, which the
implementer's law re-orders) read STRICT_EQUAL in content against the
control. No uhdm2rtlil row moved its database while staying not equal.

## Files

- Verified binary: scratch `v715/verified.bin` (the tree's build).
- Cases: tools/probe/v11u715repro/cases/K (k01-k20, k02b, k05b, k07b),
  cases/X (x01-x05): residue and evidence cells (none reads STRICT_EQUAL:
  older causes), so no case under tests/probe/v11u715repro.
- No independent second verifier ran beside this one.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 711 to 714 (it
applied without a conflict), built in the main tree. Four held-out
cells written before verification (`landing/<cell>/dut.sv`) and
the eight cases of the four B pairs, both modes, the base being
the head's binary: every run exits 0, no slang error, no Surelog
error, no cell further from golden.

| cell | default: order-free distance, base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| j01 two built values, a relay through three levels | 7921 to 7903 (893 to 892; 523 to 522) | 7921 to 7903 (893 to 892; 511 to 510) |
| j02 three forms of override, a bare read of the import | 9268 to 9245 (1123 to 1123; 542 to 542) | 9265 to 9242 (1124 to 1124; 530 to 530) |
| j03 two parameters, a generate-for, a 200-bit struct | 2746 to 2728 (424 to 422; 43 to 41) | 2795 to 2777 (430 to 428; 46 to 44) |
| j04 an interface, localparams that read the parameter | 9558 to 9480 (1243 to 1239; 263 to 259) | 9558 to 9480 (1243 to 1239; 259 to 255) |

Two cells hold a key above golden's and the base's count, both
named in items 1 and 2 above: in j02 `constant` at 44:27 under a
param_assign (golden 3, base 3, landing 4) and in j01 and j02
`ref_typespec` under a constant (69, 72, 73 and 73, 79, 80). The
added object is golden's definition constant with its reference;
the surplus one is the constant the base writes at the
pattern-literal override, where golden writes the operation
(j02), and references in struct copies the base builds beyond
golden's (j01).

The B pairs read as the clause tables say: the first cases of
§ ovDefAsmRefFold715 and both cases of
§ leftoverCloneRefChainName715 convert in both modes (CMP_FAIL to
STRICT_EQUAL), the abstention side keeps the base's bytes; the
verifier's pairs (the package listing's bits, the unsized fill)
stay not equal for older causes and move nearer or keep the base's
bytes.

### The landing gate

Full gate on the landing binary (one gate for this pass and pass
716): exit 0, regressions=0 on all five stages. Movers of this
pass: uhdm2rtlil ff_nested_cfg_guard converts (default and
testflags); 9 new probe cases, all EQUAL; Surelog, the downstream
stage and sv-tests: no mover. Content scan against the sweep of
the previous head: the row's two databases and the new cases; the
other rows it lists are pass 716's.
