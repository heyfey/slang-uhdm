# v11u656repro: verification of pass 656

Law verified: § noSubstImportReadTs656 (r11u656repro; switch
`R11U656_NOSUBSTREADTS_OFF`, pass switch `R11U656_OFF`). Under
`--disable-feature=parametersubstitution` it types the import copy of a
package struct-pattern parameter when the importing scope reads the name.
Target: ParamNoSubst / testflags, CMP_NOTEQUAL to CMP_EQUAL.

Verdict: **ACCEPT-WITH-FIX**. The conversion holds. The held-out grid found
reads the walk took where golden leaves the copy bare, an object of the law
that only an unrelated leftover of golden count-matched, a leftover under a
shadowing parameter, and a coupling with pass 530's verifier switch. Six
fixes follow, each under `fixOn(656, "R11V656_<NAME>_OFF")`, all in
src/ParamEmit.cpp; pass switch `R11V656_OFF`.

## 1. Reproduction

- Implementer's binary rebuilt at the base plus the patch: ParamNoSubst
  testflags CMP_NOTEQUAL to CMP_EQUAL. NoParamSubs, ParamComplexVerilator and
  GenForIfaceLocalparamNestedGen are byte-identical to the pristine binary in
  default and testflags.
- The implementer's grid (cases ns, g3, g4, fa; run.sh modes d, e, dn, en)
  reproduces: 72 moved cells, 0 NEW keys, no rise beyond golden, d/e
  byte-identical. The typed counts of the implementer's README match.
- Final binary (fixes included): the same conversion
  (`verify_golden.py --filter` on the four rows), the other three rows still
  byte-identical to pristine in both modes.

## 2. Fixes

| Law | Switch | What | Pairs (CLAUSES) |
|---|---|---|---|
| § noSubstReadKinds656v | R11V656_READKINDS_OFF | Golden leaves the copy bare for these forms, which the walk took as reads: an attribute instance, a concurrent assertion, a defparam, the delay of a continuous assignment, an enum value, a struct member (its default and its dimension), a package-qualified `p::P` beside the import, a generate loop whose genvar is named P. | pr/attr, assert, defparam, delay, enum, sdflt, smdim/td vardim, qual, genvar (no/rd each) |
| § noSubstHdrParamRead656v | R11V656_HDRPARAM_OFF | A parameter declared directly in the body is no read when the module has a parameter port list, even an empty `#()`. A declaration inside a generate block of that module is still a read. | pr/hdr_yes against hdr_no; hdr_empty against hdr_no; hdr_yes against hdr_gen |
| § noSubstShadowParam656v | R11V656_SHADOWPARAM_OFF | A body parameter with the same name shadows the import, so the law abstains. Without the fix, its reference had no reader and stood as an unreachable leftover (7 NEW keys on k/shparam). | A line: k/shparam, pr/shparam |
| § noSubstReadTsNoClone656v | R11V656_NOCLONE_OFF | The law binds the read's reference through `bindOrParkParamTs` (the parameter's own typespec) instead of setting `rhsRt`, which made the clone machinery mint a struct_typespec clone. With the flag, golden has as many struct_typespec objects with a read as without one (vf nr_uh against ov_uh: 6 = 6 in en). The implementer's clone was count-matched only by an unrelated golden leftover trio (an op75 copy, a parameter P, a clone). That trio is absent in a continuous-assign or net-declaration read of a member written as a based literal, so there the clone stood beyond golden and base (6 NEW keys; uh, sd, sh, ssd, neg, n1, sbx, ref, cat, rep, ub, uo, ud, uH forms). | vf/nr_uh against ca_uh; nr_uh against ov_uh |
| § noSubstReadTsKeepRef656v | R11V656_KEEPREF_OFF | The import-pattern bail keeps the law's reference on its own guard (`refs656`). Before, only pass 530's verifier guard (`R11V530_KEEPREF_OFF`) kept it, so that switch set alone unparented it: 1 NEW key and BEYOND +1 on n08, n17 and n18, measured on the implementer's binary too (n17). | n08 under R11V530_KEEPREF_OFF with and without R11V656_KEEPREF_OFF |
| § noSubstTypedefUse656v | R11V656_TDUSE_OFF | A read inside a typedef counts only when the body uses the typedef as a variable's type, a parameter's type or in a cast. A use by a net declaration, a further typedef, a struct member or a function body does not count. | td/unused against var; member against membervar; net against var; tdtd_used against var; tdlocal against lptype; unused against cast |

`listed656` and `refs656` stay file statics in src/ParamEmit.cpp (note 5).
`listed656` is keyed by a UHDM scope pointer, which the Serializer keeps for
the whole run. `readInBody656`'s memo is keyed by the body's syntax node and
the name; the typedef-use lookup has its own key prefix. src/law/LawState.h
allows state "static in the owning .cpp", and refs530 is the precedent.
Moving them would recompile all seven sources for no byte change.

## 3. Attack grid (held-out, generated; scratch)

Cells per axis in the two flag modes. Each cell is one source with a z0
(`'{a: '0}`) or uh (based literal) value form. "g!=b" counts cells where golden's typed
count differs from the base; "repro" counts those where ours equals golden;
"miss" counts those where it does not (a residue or the base's own cause).

| axis | cells/mode | NODB | g!=b dn/en | repro dn/en | miss dn/en | moved dn/en | to STRICT_EQUAL dn/en |
|---|---|---|---|---|---|---|---|
| k: kind of read (36 kinds × 2 forms) | 72 | 0 | 38/36 | 32/30 | 6/6 | 32/32 | 2/3 |
| pr: pairs (no/rd per kind, header, shadow) | 54 | 0 | 24/24 | 22/22 | 2/2 | 22/22 | 1/2 |
| h: header param list | 11 | 0 | 8/8 | 8/8 | 0/0 | 8/8 | 0/0 |
| i, i2: import forms (wildcard, item, header, $unit, program, none, generate, export chain, interface) | 30 | 0 | 20/20 | 16/16 | 4/4 | 16/16 | 0/2 |
| v: value forms (scalar, nested, unpacked, two packages, typedef of typedef, cast, typed pattern, positional, default, member reference, parameter reference) | 60 | 0 | 44/44 | 36/36 | 8/8 | 40/40 | 0/4 |
| vf: literal forms × read kind | 112 | 3 | 107/107 | 107/107 | 0/0 | 107/107 | 0/8 |
| m: multiplicity (two modules, two instances, override sets, self plus child) | 20 | 0 | 18/18 | 18/18 | 0/0 | 18/18 | 0/5 |
| td: typedef use | 21 | 0 | 13/6 | 12/6 | 1/0 | 12/12 | 0/0 |
| implementer ns/g3/g4/fa | 65 | 0 | 39/41 | 28/28 | 11/13 | 34/34 | 0/11 |

Totals (both flag modes, 884 cells with a database): golden differs from base
in 615, ours equals golden in 550, ours moves away from golden where the base
was right in 0, and no cell is typed beyond golden except n14, whose
over-typing is the base's own (0/2/2). NEW keys (idnew rule, every object
kind counted per key): 0 in 1780 cells in four modes. BEYOND never rises.
d/e: 0 byte differences apart from cells slang rejects (no database in either
binary).

Kinds of read, golden's typed count in dn (flag), z0 form; pair in CLAUSES:

- override actual `#(.R(P.a))`: typed (k/ov; implementer n01 against n02)
- body localparam initializer: typed without a header list, bare with one (pr/hdr_no against hdr_yes)
- packed dimension of a variable or net: typed (td/vardim, td/netdim)
- continuous assignment: typed; its delay is not (pr/delay_rd against delay_no)
- net declaration assignment: typed; variable initializer is not (implementer n21 against n31)
- generate if, case and for conditions; nested generate; instance array range: typed (k/gencond, casegen, genfor, nestgen, instarr)
- typedef: typed only when used by a variable, a parameter or a cast (td pairs)
- always / initial / final / task / function body / function argument: bare (k/alwaysff, initial, final, task, funcarg)
- system function argument `$bits(P)`: golden typed, ours bare (residue)
- gate terminal: golden typed, ours bare (residue, port-like)
- attribute, assertion, defparam, enum value, struct member: bare (pr pairs)
- `p::P` with the import: bare (pr/qual_no against qual_rd)
- genvar named P: bare (pr/genvar_no against genvar_rd)
- instance named P, local variable named P, `P.R` through an instance: typed (k/shinst, k/shvar)
- local parameter named P: golden typed, ours bare (abstention, residue)

Name matching and shadowing (note 2): the walk matches IdentifierName and
IdentifierSelectName text. An instance named P, a variable named P and a
genvar named P do not hide the import's reading in golden, except the genvar
(fixed). A parameter named P is an abstention.

Import forms (note 3): wildcard, item import, header import and `$unit`
import are typed in golden and in ours. A program body is bare in both.
An import inside a generate block is typed in golden and bare in ours
(residue i/gen).

Value forms (note 4): flat, nested and two-package struct patterns, every
literal form (z0, dec, one, ux, uz, add, cst, ucst, uh, sd, sh, ssd, neg,
n1, sbx, ref, cat, rep, ub, uo, ud, uH) and positional, default and member
reference are typed as golden. Scalar parameters are bare in both. Unpacked
and cast forms are the base's (equal). A parameter reference (`P = Q`) and a
typed pattern (`s_t'{...}`: golden 2, ours 1) are residues.

## 4. Objects beyond golden; parents

- Before the fixes, on the implementer's binary, these forms typed where golden
  is bare (golden 0, ours 1): attr, assert, defparam, delay, enum, sdflt,
  qual, genvar, body localparam under a header list (m_twopar_lp, h_lp_hdr,
  h_top_hdr). There were 7 NEW keys on k/shparam, 6 NEW keys on every
  based-literal ca/netdecl read, 2 on v_tdtd, and one leftover reference with
  R11V530_KEEPREF_OFF.
- After the fixes: 0 NEW keys and no rise beyond golden in every cell.
- `uhdm-strictcmp --parent 3` on the 578 moved flag-mode cells: the base stops
  at stage 1 on them, so it lists none. 82 cells pass stage 1 on ours. In 68
  of them every record is also listed by the same cell without the flag,
  where base and ours are byte-identical. 8 have no no-flag reference that
  passes stage 1. 6 (vf/ca_rep, vf/ca_ssd, v/pkg2_ov in dn and en) list
  records the no-flag mode lacks. The dumps show those records equal in the
  pristine and the patched databases (a continuous assignment's constant
  parented at its operation; q::s_t parented at package q), so they are the
  base's own and not this law's.

## 5. Switch-off identity

- Probe set, default mode (47471 cases, fenced filtered, the final binary):
  `R11U656_OFF=1` gives the pristine bytes and `R11V656_OFF=1` gives the
  implementer's binary's bytes on every case. The final binary itself also
  gives the pristine bytes, and so does the implementer's.
- Flag modes, the whole grid (890 cell-modes): `R11U656_OFF=1` on the final
  binary gives the pristine bytes, and `R11V656_OFF=1` gives the implementer's
  binary's bytes, in every cell with a database. The 6 differences are cells
  slang rejects (no file).
- ParamNoSubst testflags on its own command line: `R11U656_OFF` and
  `R11U656_NOSUBSTREADTS_OFF` give the pristine bytes, and `R11V656_OFF` gives
  the implementer's bytes.

Coupling (note 7), the implementer's 36 moved cases in dn/en, pristine and
final binary under the same switch:
`R11V530_KEEPREF_OFF`: 0 NEW keys (the implementer's binary: 1 on n17; n08
and n18 the same on the first fixed build, fixed by
§ noSubstReadTsKeepRef656v). `R11U215_IMPPATFIRST_OFF`: 0 NEW keys.
`R11V656_KEEPREF_OFF` alone: 0, because pass 530's guard still holds the
reference. With both set, the leftover returns (n08: 1 NEW key).

## 6. The flag as a clause (note 6)

The boundary is the flag, not "Surelog evaluates the copy". Typed counts in
d / e / dn / en (golden):

- k/ov_z0: 0 / 0 / 1 / 1. The same override actual is typed only with the flag.
- k/ca_z0: 0 / 0 / 1 / 1.
- k/lp_z0: 1 / 1 / 1 / 1. A localparam initializer is typed in every mode;
  without the flag the base misses it (d: golden 1, ours 0, the base's
  default-mode cause, outside this law).
- k/enum_z0: 1 / 1 / 0 / 0. An enum value is typed only WITHOUT the flag.
- g4/f07 (no read) against f08 (`localparam BYT = CFG.BUS.DAT/8`): without the
  flag golden 2 against 3, base 2 and 2. With the flag golden 3 and 3, base 0
  and 2, ours 1 and 3.

Reads type the copy in both directions across the flag, so neither "Surelog
evaluates it" nor its negation alone draws the line; the law's flag clause
stands. The implementer's flag pair (n01 d/e against dn/en) holds.

## 7. Residues, ranked (golden types the copy, ours does not)

1. g4 interface port views (f01-f04, f07, f09: golden 2-3, ours 1): the
   GenForIfaceLocalparamNestedGen cause, side effects of getValue on shared
   port-view objects. The suite row stays not equal.
2. v/tpat (`s_t'{...}` value: golden 2, ours 1) and v/pref (`P = Q`:
   golden 1, ours 0).
3. i/gen (an import inside a generate block).
4. k/sysfunc and td/childov (`$bits` arguments; the walk skips argument
   lists, and function arguments are bare in golden).
5. k/gate (a gate terminal, port-like).
6. k/shparam, pr/shparam (abstention by § noSubstShadowParam656v).
7. The implementer's: n15 (wide), n42 (packed array), n22 and n35 (port
   actual), n41 (positional override: golden 2, ours 1, no NEW key).

## 8. Movers (predicted before the gate)

The law and every fix are silent without the flag. The probe stage, the
uhdm2rtlil stage and sv-tests never pass the flag. Prediction for
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`:

- surelog: CONVERSION ParamNoSubst testflags CMP_NOTEQUAL -> CMP_EQUAL; nothing else.
- probe: no row changes; only-fresh = the implementer's 19 new cases plus
  this pass's 12 (tests/probe/v11u656repro), all EQUAL.
- uhdm2rtlil: no change.
- svtests: no change.

Gate (final binary, md5 8a64dc4b5d6379377cfc2879c388c1c8,
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` through the
sweep lock):

    probe      EQUAL=44499 NOT_EQUAL=653 SLANG_FAIL=1 STRICT_NOTEQUAL=2330 (of 47483)
               regressions=0 conversions=0 changes=0 only-fresh=31 only-committed=0
    surelog    CONVERSION ParamNoSubst testflags CMP_NOTEQUAL -> CMP_EQUAL
               regressions=0 conversions=1 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    BOTH_REJECT=330 DIFFERENT=172 EQUAL=1787 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)
               regressions=0 conversions=0 changes=0

The movers are the prediction: the one conversion, and 31 fresh probe cases
(the implementer's 19 and this pass's 12). The sweep's exit status was 1 for
one reason only. Its first line, `law index STALE: tests/LAWS.md`, came from
this README, written after the index was regenerated (a slip, §11).
Regenerated, `scripts/law_index.py --check` reads current. The index check
does not depend on the binary, and every corpus stage above read 0
regressions, so the gate's measurements stand. The binary was not rebuilt.

Content scan against the control sweep of the base: `scripts/content_scan.sh` on this gate against
the control of the base: 233 pairs moved in content. 31 are ONLY_SWEEP (the 31 new
cases) and 4 RAW_STRICT_EQUAL. 200 NOT_EQUAL and 2 STRICT_NOTEQUAL remain, of
which 1 is ParamNoSubst testflags (the conversion). The other 201 are 9
Surelog-suite rows (SimpleUVM, MiniAmiq, SeqDriver, ApbSlave in both modes, Scoreboard
default; ApbSlave is the STRICT_NOTEQUAL pair), 36 uhdm2rtlil rows (the
implementer's set) and 156 sv-tests rows (chapter-16 26, chapter-18 63,
generated 55, testbenches 11, uvm 1; the UVM-bearing tests, not in the
implementer's gate).

Note 9: the pristine binary rerun on each row's own command line in this
checkout gives the gate's bytes exactly on all 9 Surelog rows and all 36
uhdm2rtlil rows. For 22 sampled sv-tests rows (every eighth of each
directory), a byte rerun does not reproduce even the gated binary's own bytes
(the harness's invocation context differs from the recorded line), so
those were read with uhdm-strictcmp: pristine rerun against the gate's
database, STRICT_EQUAL on all 22. Checkout-path noise; no open row moved
except the conversion. The remaining 134 sv-tests rows were not rerun.

## 9. Untaken targets (note 11)

- GenForIfaceLocalparamNestedGen: agree. The row's bytes do not move under the
  law (byte-identical in both modes), and the g4 cells show the
  interface-port-view cause above.
- Tnoc: agree that it is not this law. fa/a11 stays 1/0/0 in dn. The function
  evaluation cause was not decoded further here.
- n41: agree. The positional override is golden's op75 substitution against
  the base's ref_obj; the law types one of the two copies with no NEW key.
- n14: agree. Golden 0, base 2, ours 2: the base's own over-typing, untouched
  by the law.
- Unsized literal sized 64 under the flag: not measured independently in this
  pass. The vf grid's z0/dec/one forms reach the same typed counts as golden,
  but that does not test the size field.

## 10. Cases

tests/probe/v11u656repro/cases: 12 cases, strictly EQUAL in the default mode,
each with a LAW file. tools/probe/v11u656repro/cases: 34 cases, the pair and
residue cases that are not equal in the default mode for causes outside this
law. Run them with the implementer's driver:
`tools/probe/r11u656repro/run.sh <out> <binary> <case dir>...`.
CLAUSES: tools/probe/v11u656repro/CLAUSES.

The grid's two copies of whole suite sources (r11u656 g3/p00, g4/f10) left
the patch; the rows ParamNoSubst and GenForIfaceLocalparamNestedGen measure them.

## 11. Slips

- The first grid listed the vf cells by relative path from the wrong directory,
  so they ran as missing; rerun with absolute paths.
- The first refinement counted only a non-empty header list. pr/hdr_empty
  showed `#()` suppresses too, and pr/hdr_gen showed a generate-block
  declaration is still a read. Both are fixed in the final build.
- The first struct-member fix walked the member's dimension (pr/smdim dn went
  from STRICT_EQUAL to CMP_FAIL); now the whole member is skipped.
- The first typedef-use fix counted any use. td/net and td/tdtd_used showed
  a net or a further typedef is no use; fixed.
- One coupling probe of n08 named the case under tests/probe while it lives
  under tools/probe (the run measured nothing); rerun on the right path.
- tests/LAWS.md was regenerated before this README was written, so the gate's
  index check read it stale (exit 1, every stage clean); regenerated after.
- One python edit aborted on an assertion after a build had started; the
  build compiled unchanged sources, and the edit was applied after it ended.

## 12. Generate-scope cells (the master's request at landing review)

tools/probe/v11u656repro/cases/gs: the read of the imported struct parameter
inside a generate-for of three iterations (a continuous assignment: gfor_ca;
an override actual of an instance in the loop: gfor_ov), inside a generate-if
(gif_ca, gif_ov), in a module instantiated inside a generate-if block and
twice outside one (ginst: the module reads P in a continuous assignment and
an override actual), and in a module instantiated in a three-iteration
generate-for and once outside (gforinst). Each comes with a sized (`32'd5`,
_sz) and an unsized (`5`, _us) member value. Final binary, both flag modes;
total objects (idlist195 lines) golden / base / patched:

| cell | dn | en | typed copies g/b/n |
|---|---|---|---|
| gfor_ca_sz, _us | 151 / 153 / 154 | 163 / 168 / 169 | 1/0/1 |
| gfor_ov_sz, _us | 154 / 146 / 147 | 169 / 176 / 177 | 1/0/1 |
| gif_ca_sz, _us | 113 / 115 / 116 | 117 / 119 / 120 | 1/0/1 |
| gif_ov_sz, _us | 112 / 102 / 103 | 117 / 111 / 112 | 1/0/1 |
| ginst_sz | 218 / 188 / 191 | 234 / 227 / 231 | 3/0/3 |
| ginst_us | 242 / 188 / 191 | 258 / 227 / 231 | 3/0/3 |
| gforinst_sz | 214 / 207 / 211 | 243 / 281 / 288 | 4/0/4 |
| gforinst_us | 282 / 207 / 211 | 311 / 281 / 288 | 4/0/4 |

Per key (idnew rule): 0 NEW keys and BEYOND unchanged in all 24 cells. In
each cell checked key by key (gfor_ca_sz dn, gfor_ov_sz en, ginst_us dn,
gforinst_sz/_us en), the one key that moved is `ref_typespec ^operation`,
and patched equals golden there (1, 3, 7) where the base has 0. Where the
total rises above golden's (gfor_ca, gif_ca, gfor_ov en, gforinst_sz en),
the base was already above golden on other keys; the law adds nothing
beyond. The default mode is byte-identical. No cell is further from golden
than the base. gfor_ca_sz and gif_ca_sz dn/en go from CMP_FAIL to
STRICT_EQUAL. The first-listing state keyed by a scope pointer gives one
typed copy per instance body, as golden does across generate iterations
(gfor_ov: 1, gforinst en: 7).

## Landing check (master, land-change 1a)

Run on the head after pass 650, the landing binary against the binary
of that head, in the four modes (default, elaborated, and each with
`--disable-feature=parametersubstitution`).

28 held-out cells under `landing/` on what one source combines and
where the read stands: two struct parameters (both read, one read), a
read twice, two importing modules (one reads, both read), the reader
instantiated three times, a nested member, one of two members, the
whole parameter, a read in always_comb, a function, a localparam, a
variable initializer, a generate condition, a dimension, a port
connection; an explicit, a header and a compilation-unit import, two
packages, a qualified read without import, an `int` parameter, a
parameter port list, an interface; an unsized value read by an
override in a generate-for of three, a nested generate-for, a reader
instantiated in a generate-if and twice outside, an instance array.

| | default | elaborated | flag | flag, elaborated |
|---|---|---|---|---|
| cells | 28 | 28 | 28 | 28 |
| the base's bytes | 28 | 28 | 6 | 6 |
| STRICT_EQUAL on the base | 20 | 20 | 4 | 4 |
| STRICT_EQUAL on the landing binary | 20 | 20 | 6 | 7 |
| nearer golden (7 dump lines per typed copy), not equal | 0 | 0 | 20 | 19 |
| further from golden than the base | 0 | 0 | 0 | 0 |

Without the flag no byte moves. With it the six cells at the base's
bytes are the reads golden leaves bare (always_comb, a function body,
a variable initializer, a port connection, the qualified read) and the
`int` parameter. Most flag cells stay CMP_FAIL before and after on the
mode's other differences; the law is read by the typed copy.

Objects, all of them, split into reached and unreached (112 cell
runs): no new unreached object, no rise of the reached objects beyond
golden, no key above golden's and the base's count, the objects beyond
golden equal to the base's in every cell; golden's objects that ours
lack fall by one per typed copy (the reference golden holds) and rise
nowhere, so the total rises by exactly those.

The first clause pair of every law of both tables rerun in the four
modes (11 cells): every pair reads as its line says, by the typed
copy; no flag on objects.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog suite: ParamNoSubst in its own flags from CMP_NOTEQUAL
to CMP_EQUAL (its default row was equal); no other suite row, no
sv-tests row and no downstream verdict moved; probe: the 31 new cases,
no existing case moved.

Content scan against the control sweep of the head: 32 pairs moved,
the 31 new cases and the converted row. No open row moved in content;
the sv-tests rows that differ in bytes read STRICT_EQUAL (171) and
tnoc RAW_STRICT_EQUAL.
