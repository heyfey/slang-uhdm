# Pass 709 (r11u709repro): relayed_typeparam_dependent_default converts; six laws

Implementer pass on the base 9645176e3 (Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4). No independent verifier has run yet. Direction everywhere: LHS /
`<` / golden = Surelog; RHS / `>` = ours.

## Result

relayed_typeparam_dependent_default (uhdm2rtlil) reads STRICT_EQUAL in both
modes (594 objects default, 504 testflags), from CMP_NOTEQUAL on the base. No
other target row moved. The pass went back once (no row converted in round
one); round two removed the four causes that held the row at 32 objects.

## The chain of the converted row, removed step by step

Each line is the comparators' reading of the row (default mode; testflags
reads the same) after the step, on the final binary with the later laws
switched off.

| step | law | uhdm-cmp | strict comparator |
|---|---|---|---|
| base | none | NOT_EQUAL | 43:38 grandchild `IdxWidth = pk::idx_width(NoIndices)` INT:1 against ours UINT:1 |
| 1 | § callRetDecLitInt709 | EQUAL | STRICT_NOTEQUAL fullname=32 |
| 2 | § tpCaUnparentNeedsDefaultUse709 | EQUAL | fullname=32 (fires; the 611 OVERRIDE abstention takes the default next) |
| 3 | § tpOvrAnonDfltMemberRefName709 | EQUAL | fullname=26: grandchild's rule_t default member refs `work@grandchild.rule_t.idx`, `.start_addr` (6) gone |
| 4 | § tpOvrDfltStructMemberParent709 | EQUAL | fullname=20: grandchild's `idx_t` default re-parented at the member, `<in>rule_t.idx.IdxWidth` (6) |
| 5 | § tpRelayDfltReparents709 | EQUAL | fullname=6: child's `idx_t` default re-parented at child's relayed struct member (14) |
| 6 | § tpRelayAnonDfltStructParent709 | EQUAL | **STRICT_EQUAL 594 objects** (the relayed struct at `work@dut.u.u.rule_t`, its 6 member refs named through it) |

## Table by cause (all nine targets)

Distances: object keys golden and ours do not share, `all=` with the parent
in the key, `vis=` without; (d) default mode, (t) the row's own flags.

| row | base all/vis (d; t) | 709 all/vis (d; t) | chain | taken |
|---|---|---|---|---|
| relayed_typeparam_dependent_default (u) | 17/7; 17/7 | 9/7; 9/7 (the 9 keys are objects the strict walk does not reach) | above | **converted, both modes** |
| StructParamFuncBodyFieldCompare (s) | 44/28; 44/28 | unchanged | strict only, 14 objects: (1) the copies of Base's `64` under `cfg_pkg::cfg_t.XLEN` store `cfg_pkg` and hang under `$unsigned`, golden unnamed under an operation; (2) the param_assign `INT = '{...}` own struct copy, golden members `work@X.INT.S_SW`; (3) the folded `Cfg.XLEN` constant lacks golden's ref_typespec to int_typespec 15:5. Read off the walk, not removed in a build. | not taken (the relayed row converted first) |
| TypeParamMemberAccess (s) | 43/27; 49/33 | unchanged | `'0` fill size 8 against 56 (grid Z z04 against z01), law D, the queue element, tlb's range constants | not taken |
| ClassAliasScopeType (s) | 33/27; 35/29 | unchanged | nettype struct alias copy at 9:32 and four more (pass 703's reading) | not taken |
| StructParamPatternChildOverride (s) | 105/87; 105/87 | 103/87; 103/87 | law D, the instance struct span, member refs | not taken (two keys closer by this pass's laws; verdict unchanged) |
| LocalParamShadowsImport (s) / local_param_shadows_import (u) | 456/428; 481/455 / 456/428; 456/428 | unchanged | law D with unpacked dimensions and more | not taken |
| foreach_typeparam_packed_array_elems (u) | 66/58; 66/58 | unchanged | top port `p::data_t [0:0] d1` and more | not taken |
| typeparam_cast_in_genblock (u) | 113/109; 113/109 | unchanged | casts to a type parameter in a generate block and more | not taken |

## Laws

### § callRetDecLitInt709 (R11U709_RETDECINT_OFF; ParamEmit.cpp)

A parameter folded from a call of a user function (not a class method)
whose return type is a predefined integer or a two-state packed vector, and
whose replayed executed `return` (or `<f> = ...`) is a decimal-based literal
(`32'd1`, `'d1`, `32'sd1`), is an INT constant (vpiConstType 7). Surelog
compiles `32'd1` as a DEC constant and get_value reads it as INT.
Grid A: 23 cells CMP_FAIL to STRICT_EQUAL in both modes; pairs and
abstentions in CLAUSES.

### § tpCaUnparentNeedsDefaultUse709 (R11U709_CADFLTUSE_OFF; TypeEmit.cpp)

The continuous-assignment abstention of § tpMemberReparentsDefault611 holds
only where an instance takes the parameter at its default; when every
instance overrides it, golden keeps the member as the default's parent.
Pairs q11/q12, q09/q10, q08/q01, h2/h5, q11/h7 (grid P).

### § tpOvrAnonDfltMemberRefName709 (R11U709_ANONDFLTREFS_OFF; TypeEmit.cpp, struct and union builders)

The member refs of an anonymous struct / union written as a module type
parameter's default are named `work@<module>.<parameter>.<member>` also when
every instance overrides the parameter (golden M m01 `work@gc.rule_t.idx`;
ours the bare `idx` of the definition's build), the name golden writes when
an instance takes the default (m06, equal on the base). Abstains where a
continuous assignment writes a whole variable of the parameter or a net of
it is declared (golden's struct has no parent there: m03, n01), and in an
interface.

### § tpOvrDfltStructMemberParent709 (R11U709_OVRDFLTPARENT_OFF; TypeEmit.cpp)

The OVERRIDE abstention of § tpMemberReparentsDefault611 holds only where
golden leaves the overridden default struct with no parent (a whole
assignment of the parameter, v11u611 o2 = N n01). Otherwise golden re-parents
the member's default at the member: m02 `<in>rule_t.idx.W` (ours
`<in>idx_t.W`), m07, m13; m03 is the abstention's side.

### § tpRelayDfltReparents709 (R11U709_RELAYREPARENT_OFF; TypeEmit.cpp, in tpStructRelayed611)

The RELAY abstention of § tpMemberReparentsDefault611 is not a boundary of
golden: a relayed default struct re-parents its member's default like one
not relayed (R r03 against r09: `<in>rule_t.idx.W` in both). On the cell the
abstention was written for (v11u611 t03, CMP_FAIL for other causes) ours now
writes `work@dut.u.y.a.W`, one of golden's three names, where it wrote
`work@sub.d_t.W`, none of them (dump-diff lines 184 to 178).

### § tpRelayAnonDfltStructParent709 (R11U709_RELAYSTRUCT_OFF; ParamEmit.cpp, the relay branch and relayCopyParent691)

The anonymous default struct / union a relay `.T(T)` hands on, its source at
the default, ends at the relaying instance's type_parameter with its member
refs named through it (golden r03 `struct_typespec ^type_parameter 'rule_t'`,
`work@dut.u.u.rule_t.idx`; ours no parent, bare `idx`): § tpRelayFirstParent698's
rule for a struct. Against r09 (no relay). Abstains on an object relayed by
two instances (r10: golden copies per instance), a whole assignment of the
receiving parameter (r04), a positional relay; a named typedef is not touched
(r11).

### Held-out cells (each STRICT_EQUAL in default mode; listed per law)

- callRetDecLitInt709: a01 plain; b07, a14 under an override; b05 generate
  for, b06 generate if; b03, b04 two and three instances.
- tpCaUnparentNeedsDefaultUse709: q11 plain; h1 two; h2, h3 generate; h6, q08.
- tpOvrAnonDfltMemberRefName709: m01 plain; m04 two instances; m05 generate
  for, m12 generate if; m08 package struct override.
- tpOvrDfltStructMemberParent709: m02 plain; m13 both overridden; m07 vector.
- tpRelayDfltReparents709: r02 plain; r05 two relaying parents; r06 generate
  for; r07 a value override relayed too.
- tpRelayAnonDfltStructParent709: r03 plain; q06; r05, r06 (two parents, a
  loop).

In -elabuhdm mode the R cells read STRICT_NOTEQUAL actual: golden binds a
`W` inside ch's relayed `idx_t` default to the grandchild instance's
parameter (`work@dut.u.u.W`), ours ch's; the base reads the same binding
difference behind 18 full names (now 2 objects). Not taken. The relayed row
has no such reference and reads equal in both of its modes.

### Checks

- Switch-off identity: `R11U709_OFF=1` gives the pristine bytes on 188 runs
  (every case and residue of this pass, the relayed row, v11u611 t03; both
  modes).
- lcobjects over grids M, N, R, P in both modes: no FLAG (no new unreached
  object, no key above golden's and the base's count, nothing more beyond
  golden). Grid A as in round one: no FLAG.
- Every case under tests/probe/r11u709repro (72) reads STRICT_EQUAL on the
  final binary.

## Predicted movers (written before the round-two gate)

- uhdm2rtlil: relayed_typeparam_dependent_default default and testflags,
  CMP_NOTEQUAL to STRICT_EQUAL (conversions 2).
- surelog: none.
- probe: no regression; the new cases only-fresh. A committed v11u611 case
  could change toward golden (t03 is a residue under tools/, not in the gate).

## Round two gate (probe, surelog, uhdm2rtlil; frozen final2 binary)

Exit status 0.

- probe: `regressions=0 conversions=0 changes=0 only-fresh=72 only-committed=0`
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`:
  relayed_typeparam_dependent_default default and testflags, CMP_NOTEQUAL
  to CMP_EQUAL (strictly equal), as predicted.

Content scan against the control of 9645176e3: 124 pairs not STRICT_EQUAL:
72 only-sweep (the new cases), 3 RAW_STRICT_EQUAL (one probe case, Tnoc in
both modes), 49 NOT_EQUAL / STRICT_NOTEQUAL. Of the 49, the base binary run
on the row's own command line in this worktree reads STRICT_EQUAL to the
gate's database under `--canon-fullname 2` for 45 (the checkout-path noise:
ibex, prim, the UVM rows, ApbSlave and the rest). The other four moved:

- relayed_typeparam_dependent_default, both modes: converted.
- StructParamPatternChildOverride (surelog), both modes: still NOT_EQUAL,
  keys 105 to 103 against golden (base binary in this worktree against the
  gate): one `struct_typespec 11:26`, unparented in the base, is now
  `^type_parameter 'it_t'` as in golden; no key beyond golden added. Not
  predicted.

## Round one gate and content scan (for the record)

Gate (probe, surelog, uhdm2rtlil; laws 1 and 2 only): exit 0;
`regressions=0` in every stage; uhdm2rtlil changes=2 (the relayed row,
CMP_NOTEQUAL to STRICT_NOTEQUAL fullname 32).

Content scan against the control of 9645176e3: 97 pairs not STRICT_EQUAL:
50 only-sweep (new cases), 3 RAW_STRICT_EQUAL, 44 NOT_EQUAL /
STRICT_NOTEQUAL. The 44 are the checkout-path noise: the base binary run on
each row's own command line in this worktree reads STRICT_EQUAL to this
gate's database under `--canon-fullname 2` for 45 of 47 rows (the 44 and the
two Tnoc rows, which the scan read RAW_STRICT_EQUAL); the remaining two are
the relayed row in both modes, the only row whose content moved. (Round one's
README had read the noise as movement toward golden; that reading was wrong.)
