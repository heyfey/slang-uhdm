# v11u746repro: verifier of pass 746 (Rggen)

Base 8333cafb5 (Surelog and UHDM v1.96). The implementer's patch is applied in the
same tree; this pass adds two fixes, cases and the clause table `CLAUSES`.
Rggen of the Surelog suite converts in both modes on the verified binary (its
bytes are the implementer's in both modes; neither fix reaches Rggen).

## Verdict per law

| law | verdict |
|---|---|
| § compoundLitKept746 | ACCEPT. The retirement of compoundLitWriteBackSat2 and satArrArgFirstElem5 holds on every cell that reaches them (85 probe cases of r10rgg2/5/6/7 and their verifiers; 14 new cells over the operator, literal form, place and count). |
| § genIfPoisonBitwise746 | ACCEPT-WITH-FIX. The replication clause is golden's opposite (master's z02); the boundary of the pattern clause is the width and the origin of the value, not the operator alone. Fixed by § genIfArgForm746v. |
| § pvLhsDefParam746 | ACCEPT-WITH-FIX. Its default-mode form IS golden's (the master's reading of z06 counted the dump's tail, not the objects); its value clause is reached by no legal source and is cut by § pvLhsValueClauseCut746v. |

## Item 1: the poison, golden's rule

The arm is read from the instance's own marks (`work@top.u0.g_*.<x>_mark`) and the
instance's `NEXT` param_assign value, golden / base / ours, in both modes (the
two modes agree in every cell). Four conditions per cell (`NEXT > 0`,
`NEXT == <value>`, `NEXT == 1`, `NEXT < 3`), so the value, Surelog's partial
value and "no value" (every else arm) answer differently.

What golden does, by the form of the argument (grids G1, G2, G3, E; 150 + 38 cells):

| argument (every element 3) | golden's NEXT and arm |
|---|---|
| concatenation, replication (as a parameter, through a chain, in the call), '0, a call, a 64-bit pattern, an overridden pattern parameter, a pattern written in the call, an unpacked array | the value, every operator (`&`, `|`, `^`, `!=`, `+`, `<<`, `?:`, reduction, explicit cast) |
| positional untyped pattern parameter of more than 64 bits (directly, through a chain, from a package; not overridden) | `&`, `|`, `^` on a value that flows from an element (direct, right operand, under a unary minus, an inner `+`, a local copy of the formal, a scalar local copy of the element, a call through an outer function, two formals) give a 128-bit partial value (`128'b...1` for `& 1`, `...111` for `| 4`) and the else arm everywhere; `!=`, `+`, `<<`, `?:`, `|x`, an explicit cast `int'(l[i]) & 1` and an unrelated local under `&` read the value |
| `'{default:..}` or `'{n{..}}` of a packed type, a typed pattern `t'{..}`, an explicit cast in the call, a sized literal of 128 bits (also through a chain) | golden keeps the func_call as NEXT's value: else arm under every operator, `+` included |
| any argument: `~^`, a part-select, an indexed part-select, two indices | else arm (the implementer's clauses, unchanged) |

The implementer's law poisoned a formal under `&`, `|`, `^` when the argument was
a pattern OR a replication parameter, and relaxed every other form. Against
golden (G1+G2+G3, 147 cells, both modes alike): 27 cells where the base had
golden's arm and the implementer's binary did not (WRONG GENERATE ARM: in-call
`'{default}` and `'{n{}}`, typed pattern, 128-bit literal, cast in the call,
chains to them, under `!=` and the bitwise operators; a pattern parameter
through a chain, under a unary minus, an inner `+`, a local copy), and the
replication cells kept the base's wrong arm.

§ genIfArgForm746v (src/ParamEmit.cpp, `R11V746_ARGFORM_OFF`) classifies each
argument: FULL (the third row) and WIDEPAT with a binary bitwise operator anywhere
in the body give the base's walk (abstention, base bytes); everything else gets the
relaxed walk (part-selects, two indices and `~^` still poison) with no bitwise
poison at all. On the 188 cells (G1-G3, E, z01-z03): golden's arm in 177 (85
where the base had it, 92 fixed); the 11 others are the base's own arm (named
residues below); no cell where the base had golden's arm and the verified binary
has not. The master's
cells: z01 (golden NEXT = 128'b..1, else arms) base/ours else; z02 (56) golden
then arm of `NEXT > 50`, base else, ours then; z03 (7) golden `NEXT == 7`, base
else, ours then.

## Item 2: § pvLhsDefParam746 in the default mode

In golden's default-mode dump of z06 the Lhs of each param_assign of the view
`work@top.g.d2.b` is printed as an object seen before, `parameter (work@bus_if.AW)`.
Golden's object list holds one parameter of that full name, the definition's
(parent the definition's interface_inst); the other five views' Lhs are their own
copies `work@top.<inst>.b.AW` with parent param_assign. So golden's Lhs is the
definition's parameter, which is what the law writes; the base wrote a minted copy
(parent interface_inst `b`). The extra dump lines the master counted are that
copy, left in the file and printed in the dump's tail: the object set of the
law's database equals the base's (621 objects, the same keys), no new unreached
object (the unreach tool reads 0 in all three). The order-free distance of the
dumps rises from the tail print alone.

Grid V2 (18 cells, both modes): the generate-scope receiver bound to an
instance overridden to 12, to the default, to a package / expression / $clog2
default, with a type parameter, a localparam, an interface array element, a
generate loop of three, a child of a child, a modport and a plain port. Golden's
Lhs is the definition's parameter in all 18 (default mode); the base wrote the
copy in 16 (the two plain-port cells already had it), the law writes golden's in
18. Golden's view value is the definition's value (8) even where the bound
instance overrides AW to 12, and our definition-named copy carries the same, so
the clause "does nothing when the definition's value differs from the copy's"
is reached by no cell: cut (§ pvLhsValueClauseCut746v, src/ModuleEmit.cpp,
`R11V746_PVVALUE_OFF`; same bytes on every cell). Objects: no new key; in four
cells (w_expr, w_lp, w_lp_same, w_pkgdef) the copy, its ref_typespec and its
int_typespec are collected (three objects golden lacks); one int_typespec key
reads one below golden only because golden's object of that key
(int_typespec under ref_typespec `work@top.d0.b`) is absent in the base too.
Elaborated mode: the same bytes as the base in 16 cells, the two plain-port cells
convert.

## Item 3: § compoundLitKept746

The 85 probe cases of r10rgg2/5/6/7 and r10vrgg2/5/6/7 (single-file ones by the
cell runner, all by check_probe): 76 EQUAL on both, 3 convert
(rec_p2_n4_yes_typed_param, m_sat_13x, p_noarg_n8), 6 open on both. Golden's
compound literal is the written one in every cell where it is read: strict equal
in 79; in v3_retlast golden UINT:1, base 0, ours 1; in w_two_ctx_order and
y_one_consumer_PA golden and ours 1 (unchanged); v4, v8, v_iface_chain carry no
compound literal divergence. Grid G4 (the escaping write index, demanded): `+= 1`
at one, two, three instances and in a generate scope, `+= 2`, `+= 32'd1`,
`+= 1'b1`, `+= STEP` (a localparam), `++`, the plain form, `-= -1`, `*=`, `|=`,
`<<=`, both modes: 6 convert (base CMP_FAIL), 6 equal on both, 2 (`|= 0`, `<<= 0`)
the same bytes on both (another cause, below). No cell shows a saturated or
first-element literal in golden. z04 and z05: the same bytes on base and ours in
both modes; their divergences (INT against UINT instance values; a kept func_call)
are older causes.

## Items 4 to 7

- Rggen (both modes) on the implementer's binary: CMP_EQUAL in both; md5 of the
  verified binary = the implementer's in both modes; `R11U746_OFF=1` and the five
  switches together give the base's md5 in both modes.
- Switch-off identity on 313 cells x 2 modes (G1-G4, V2, E, the implementer's 46
  cases and residues, the master's z cells, the probe cells of r10rgg5/6/7 and
  r10vrgg2/5/6/7): `R11U746_OFF=1` and all five switches = base bytes in 626/626;
  `R11V746_OFF=1` = the implementer's bytes in 626/626; every exit status 0.
- Object identity (lcobjects: no new key, no reached object beyond the base, no
  golden object lost) on every cell of G1-G3, E (both modes), the implementer's
  cases, V2, G4: no flag except the four V2 cells explained above.
- Hunks beside passes 740, 743, 744: only the end of src/law/LawState.h (all
  three append there; keep every block). A wrong merge of src/ParamEmit.cpp
  shows on tests/probe/v11u746repro/cases/E/cat_or and E/call_repl_ne (the base
  and the implementer's binary miss golden's arm), of src/ModuleEmit.cpp on
  tests/probe/v11u746repro/cases/V2/w_ovr (default mode bytes).

## Residues (the base's own arm; golden's in parentheses)

1. FULL argument under `+`: G1 dflt_add, hex_add, rpat_add, tpat_add, litpat_add,
   litrepl_add (golden else, base and ours then).
2. WIDEPAT abstained where golden reads: E pat_castand, G2 castand_pat, G3
   unrel_pat (golden then, base and ours else).
3. WIDEPAT flows the base's walk does not see: G3 lcl_and_pat, G2 nested_pat
   (golden else, base and ours then).
4. Every pattern, replication or FULL cell keeps the open divergence of the
   instance's value (golden keeps an operation, a func_call or the 128-bit partial
   value where we write the constant), so none of them is strict equal.

## Surelog bugs (records, not filed)

- `localparam bit [7:0][15:0] LIST = '{16'd3,...x8}; NEXT = cnt(LIST)` with
  `r += (l[i] & 1)` over 8 elements: golden's NEXT is
  `128'b0...01` (1), LRM 13.4.3 and 11.4.10 give 8; `| 4` gives `...0111` (7, not
  56). The generate `if (NEXT > 0)` then takes the else arm although NEXT is 1.
- G4 or_x2: `list_index |= 0; list_index += 1;` makes golden's NEXT_N 2 where the
  function returns 7 (the same with `<<= 0`), LRM 11.4.1.

## Grid axes and what every cell shares

Argument form (15), operator (`&`, `|`, `^`, `~^`, `!=`, `+`, `<<`, `?:`, `|x`,
cast), operand position, local copy, two formals, nested call, width (64/128),
override, chain, package, in-call, unpacked; generate condition both sides. All
poison cells have one instance in `top` and a module-level function (G4 varies
one to three instances, a generate scope).

## Gate (verified binary)

Prediction of movers: probe CONVERSION r10rgg6repro/cells/rec_p2_n4_yes_typed_param,
r10rgg7repro/cells/m_sat_13x, r10rgg7repro/cells/p_noarg_n8; CHANGE
r11u130 p13_struct_param_const; only-fresh 83 (the implementer's 46 and these 37);
surelog CONVERSION Rggen default and testflags; uhdm2rtlil none; svtests:
conversions only among the generated rggen/tnoc rows, no regression.

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` through the
sweep lock on the frozen verified binary, exit status 0.

- probe: `regressions=0 conversions=3 changes=1 only-fresh=83 only-committed=0`;
  CONVERSION r10rgg6repro/cells/rec_p2_n4_yes_typed_param, r10rgg7repro/cells/m_sat_13x,
  r10rgg7repro/cells/p_noarg_n8; CHANGE r11u130repro/grid/g6/p13_struct_param_const
  (fullname 2 -> 1).
- surelog: `regressions=0 conversions=2`: Rggen default and testflags CMP_EQUAL.
  Earlgrey_0_1 CMP_NOTEQUAL in both modes (no TIMEOUT); Google testflags TIMEOUT as
  in the baseline.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

The movers are the prediction exactly.

Content scan against the control sweep of 8333cafb5: 96 databases moved, 83 of
them the new cases (ONLY_SWEEP). The other 13:

| row | scan | read against golden |
|---|---|---|
| probe r10rgg6 rec_p2_n4_yes_typed_param, r10rgg7 m_sat_13x, p_noarg_n8 | NOT_EQUAL vs control | gate conversions |
| probe r10vrgg5 v3_retlast, v4_single, v8_postzero | NOT_EQUAL vs control | the compound literal now golden's (v3: golden UINT:1, base 0, ours 1); each keeps a divergence of its own |
| probe r11u130 p13_struct_param_const | STRICT_NOTEQUAL fullname | one fullname difference fewer (gate CHANGE) |
| probe r11u123canon t07_nested_struct_dag16 | RAW_STRICT_EQUAL | bytes differ, the walk reads equal (as in the implementer's scan) |
| surelog Rggen default, testflags | NOT_EQUAL vs control | gate conversions |
| surelog Tnoc default, testflags | RAW_STRICT_NOTEQUAL depth | § pvLhsDefParam746 (57589 firings; no other law of the pass changes it). 11 keys move, 10 toward golden's count (e.g. parameter FLITS 15:19 under receiver_if[0]: golden 1, control 407, ours 406; ref_typespec under FLITS: 3308 / 6453 / 6452); one key, int_typespec 16:15 under a ref_typespec (golden 3421, control 3088, ours 3087), drops the collected CHANNEL_WIDTH view copy's own type (the copy, its ref_typespec and its int_typespec go together), not one of golden's |
| svtests generated/rggen | DIFFERENT before and after | § compoundLitKept746 (1 literal, 17 array values dropped), the relaxed walk of § genIfPoisonBitwise746 (the g_reduce arm) and § pvLhsDefParam746 (746 firings): 84 keys move, 82 to golden's exact count (4 more u_reducer instances in g_reduce, as golden has); the two others grow by one per new instance with an older divergence of every reducer instance (the SUB_N_LIST value constant's parent func_call where golden's is param_assign, 13 -> 17 against golden's 17 under param_assign; the int_typespec of N, 326 -> 330 against 250) |
| svtests generated/tnoc | DIFFERENT before and after | the same 11 keys and counts as the Tnoc suite rows |

No uhdm2rtlil row moved.

## Landing check (master, land-change 1a)

The verified patch on the head three landings later (passes 743, 740
and 744 beneath it; one textual conflict, the appended sections of
`src/law/LawState.h`, both kept whole). Seven held-out cells of the
master (`landing/z01` to `z07`: a pattern, a replication and a pattern
with a zero element as the argument of a counting function, each
under two generate conditions that the right value and "no value"
answer differently; compound `-=` and `*=` at three instances; an
array formal summed after a function-built argument; three interface
instances with different overrides, one receiver in a generate scope;
an interface in a generate loop with a localparam) and the 4 cells of
the first pairs, in the default mode and with `-elabuhdm`, control
binary of the head against the landing binary:

- Every run exits 0; every cell is legal for both tools in both
  modes.
- The generate arm, read from the instance's own objects: the landing
  binary takes golden's arm in z01, z02 and z03 in both modes (z02 and
  z03 took the other arm on the control; on the implementer's binary
  z02 still did: the replication clause the verifier reversed).
- z02 and z03 are nearer (order-free distance 62 to 8 and 171 to 117;
  with `-elabuhdm` 112 to 8 and 221 to 117); z01, z04, z05 and z07
  give the control's bytes; all five keep older causes (the instance
  value of a packed pattern parameter; INT against UINT of an
  instance's parameter value; a function call golden keeps in a
  param_assign).
- z06 reads STRICT_EQUAL on both binaries in both modes; in the
  default mode the bytes differ and the dump is four lines longer
  than the control's (the base's minted parameter copy, now referred
  to by nothing, printed once more): the reached object keys are the
  same on both binaries, as the verifier read it.
- No cell holds fewer of golden's objects than the control; no reached
  key stands above golden's and the control's count.

The pass's own 275 cases on the landing binary against the verifier's
binary, both modes: all give the same bytes.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. The movers are the verifier's, line for
line: Rggen CMP_NOTEQUAL to CMP_EQUAL (strictly equal) in both modes;
three probe cases to EQUAL (r10rgg6repro rec_p2_n4_yes_typed_param,
r10rgg7repro m_sat_13x and p_noarg_n8); r11u130repro g6/p13 stays
STRICT_NOTEQUAL with one fullname difference fewer; the 83 new probe
cases read EQUAL. No uhdm2rtlil row, no downstream verdict and no
sv-tests verdict moved. Content scan against the control sweep of the
head: those rows, three open probe cases (r10vrgg5repro v3, v4, v8:
the compound literal is golden's now), Tnoc in both modes and the
rggen and tnoc rows of the sv-tests stage (open; toward golden, as the
verifier read them).
