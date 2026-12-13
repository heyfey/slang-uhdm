# r11u714repro — type-parameter and struct-parameter rows: the leftover of an unreduced builder body

Base 8c2768d60 (pass 709 landed; pass 708 landed). Implementer pass; the
verifier is v11u714.

## Table by cause

| Cause | Rows | Law | Status |
|---|---|---|---|
| A. builder body leaves a member unreduced; the leftover copy of the caller's element is parented at an unparented clone of the last declaration range's bound operation that reads the member, so its reference computes no full name | StructParamFuncBodyFieldCompare (s, both modes) | § leftoverRefBareOnBail714 | landed here |
| B. law 195's straight-copy evaluator gate does not hold on Surelog v1.96: the elaborated pattern op reference is bare for every builder body | StructParamFuncBodyFieldCompare (s) | § funcCfgPatAnyBody714 | landed here |
| C. the case-B rebuild's member read inside the elaborated pattern (`Cfg.XLEN` operand) is the leftover copy the drain made, typed by the source member | StructParamFuncBodyFieldCompare (s, default mode) | § caseBReadSharesLeftover714 | landed here |
| D. `'0` fill size of a module-body packed struct with a type-parameter member: golden sizes it by the definition's default type, not the override (contradicts LRM 5.7.1 / 11.3.3) | TypeParamMemberAccess (s) | none: abstained, Surelog bug record below | open |
| E. type-alias / nettype copies of a struct (pass 703's ground): nettype `narrowTsum` a struct alias copy in golden, `alias_t` needs a Typedef_alias, `net1` struct_var against struct_net | ClassAliasScopeType (s) | none | open, read only |
| F. a packed array of a package typedef as a top port (`p::data_t [0:0]`): golden packed_array_var, ours logic_net; range constants under clones; port widths | foreach_typeparam_packed_array_elems (u) | none | open, read only |
| G. a cast to a type parameter inside a generate block (`narrow_chan_t'()`): golden ref_typespec to the struct, ours unsupported_typespec; `pk::narrow_t'()` a struct listing in golden | typeparam_cast_in_genblock (u) | none | open, read only |
| H. a struct parameter pattern with a child override: golden's hier_path `Cfg.XLEN` operands of the per-instance `S_SW`/`M_SW` member patterns (11:49, 11:76) are three times ours | StructParamPatternChildOverride (s) | none | open, read only |
| I. a local parameter that shadows an import (pass 708's ground): 20 tagged_pattern / typespec_member `instr` objects of 0:0 in golden, the `p::copro_t` / `p::resp_t` members | LocalParamShadowsImport (s), local_param_shadows_import (u) | none | open, read only |

Converted: StructParamFuncBodyFieldCompare in both modes (STRICT_NOTEQUAL
fullname(14) to STRICT_EQUAL 869 objects). No other target row moves; every
other target row's bytes are identical to the base's.

## Distances (idlist195 g-only / ours-only), base and final

| Row | d base | d final | t base | t final |
|---|---|---|---|---|
| StructParamFuncBodyFieldCompare | 15/29 STRICT_NOTEQUAL | 11/27 STRICT_EQUAL | 15/29 STRICT_NOTEQUAL | 11/27 STRICT_EQUAL |
| TypeParamMemberAccess | 12/31 | same | 18/31 | same |
| ClassAliasScopeType | 23/10 | same | 24/11 | same |
| foreach_typeparam_packed_array_elems | 47/19 | same | 47/19 | same |
| StructParamPatternChildOverride | 32/71 | same | 32/71 | same |
| typeparam_cast_in_genblock | 108/5 | same | 108/5 | same |
| LocalParamShadowsImport | 436/20 | same | 457/24 | same |
| local_param_shadows_import | 436/20 | same | 436/20 | same |

## Chain of StructParamFuncBodyFieldCompare

The builder `build_config` sets `r.Flag = (c.NrRules > 0) && (c.Length > 0)`
over a 1024-bit member: the body is not reducible, the builder bails
(§ r10fsv3's S2 arm) and `Cfg` stays a struct_var. With `r.Flag = 1` the
base is already equal (B/d02), so every cause below depends on the bail.

1. (fullname, 13) the leftover clone of the caller's `XLEN` element (30:23)
   stamped on `cfg_t.XLEN`: golden parents it at an unparented clone of the
   range bound operation `Cfg.XLEN-1` of port `b_o` (39:19), whose other
   operand is a clone of the constant `1`; its ref_typespec computes no
   name. Ours parented it at the tagged_pattern (name `cfg_pkg`). Removed by
   § leftoverRefBareOnBail714 (it2.bin): 13 to 1.
2. (fullname, 1) the elaborated INT pattern's op reference: law 195 keeps
   it named when its evaluator says the body is not a straight copy; golden
   v1.96 makes it bare for every body (grid E: e01 to e09 all bare). Removed
   by § funcCfgPatAnyBody714 (it1.bin): E/e09 converts.
3. (depth) the `Cfg.XLEN` operand of the elaborated pattern is the leftover
   copy (ref to the source member's int 15:5), not the listed element.
   Removed by § caseBReadSharesLeftover714 (it2.bin, read in the deferred
   case-B rebuild of § spVoidCastCaseB109 since that rebuild runs after the
   leftover drain).

After the three: STRICT_EQUAL in both modes.

## Chains of the other rows (read, not removed)

- TypeParamMemberAccess: (1) `'0` fill size 56 in ours, 8 in golden (cause
  D, abstained); (2) the queue element: struct_var in golden, ref_var in
  ours; (3) `dec`'s struct_typespec named `it` in golden, `ex_s` in ours;
  (4) tlb range constants; a logic_typespec 37:43 doubled in ours.
- ClassAliasScopeType: (1) nettype `narrowTsum` a struct alias copy in
  golden, logic in ours; (2) `T`'s span 9:32; (3) `alias_t` needs a
  Typedef_alias; `net1` struct_var against struct_net; `p-1` stays an
  operation.
- foreach_typeparam_packed_array_elems: (1) the top port
  `p::data_t [0:0]` packed_array_var in golden, logic_net in ours; (2) range
  constants under clones; (3) port widths.
- typeparam_cast_in_genblock: (1) first uhdm-cmp divergence at the
  ref_typespec `gen_prep[0].narrow_chan_t` (602) and the `gen_prep[0]`
  reference (436): golden binds the struct, ours an unsupported_typespec;
  (2) `pk::narrow_t'()` a struct listing in golden, a logic stand-in in
  ours; (3) 108 golden-only objects follow from the two.
- StructParamPatternChildOverride: (1) first uhdm-cmp divergence at
  logic_typespec 7:38 and struct_typespec 11:26; (2) golden holds three
  copies each of the hier_path `Cfg.XLEN` operands (11:49, 11:76) and their
  `S_SW`/`M_SW` members (11:63, 11:90), ours fewer; (3) 71 ours-only objects.
- LocalParamShadowsImport / local_param_shadows_import: (1) first uhdm-cmp
  divergence at struct_typespec `p::copro_t` (10:11) and logic_typespec
  30:13; (2) 20 tagged_pattern / typespec_member `instr` of 0:0 in golden;
  (3) the `p::resp_t` members (`accept` 9:33, `instr` 9:54) and the
  `p::copro_t` members (`instr` 10:40, `mask` 10:60, `resp` 10:73), ten each.
  Pass 708's ground; not started.

## Laws

### § leftoverRefBareOnBail714 (src/ParamEmit.cpp, the leftover drain)

Switch R11U714_LEFTBAREBAIL_OFF. When the S2 arm stamps an unreduced body
RHS (the bail), each leftover copy law 570 typed is parented at a fresh,
unparented operation cloned from the LAST (source order) operation parented
at a range, outside any typespec_member, whose operands are the hier_path
`<owner>.<member>` and constants; the constants are cloned under it and the
hier_path is replaced by the copy. No such range: abstain (trace
`abstain no-range`).

| Cell | Shape | Golden | Base | Final (d / t) |
|---|---|---|---|---|
| B/c02 | bail, port range read | bare, op parent | fullname | EQUAL / EQUAL |
| B/b04 | no bail (`r.Flag = 1`), port range read | named, pattern parent | EQUAL | EQUAL / EQUAL |
| B/b02, B/b03 | the row's body, with and without a `Flag` read | bare | fullname | EQUAL / EQUAL |
| P/v1 | port range | bare | fullname | EQUAL / EQUAL |
| P/v2 | net range | bare | fullname | EQUAL / EQUAL |
| P/v4 | no read | named | EQUAL | EQUAL / EQUAL |
| P/v5, P/v6 | two net ranges, both orders: the last one parents | bare | fullname | EQUAL / EQUAL |
| P/v7, P/v9 | 2 and 3 instances | bare | fullname | EQUAL / EQUAL |
| P/v8 | generate-for, range in the block | bare | fullname | EQUAL / EQUAL |
| P/v3 | read only in a continuous assignment | named | CMP_FAIL | same as base |
| P/v10 | override with the same call | - | CMP_FAIL | same as base |
| P/v11 | relay through an instance | - | CMP_FAIL | CMP_FAIL, 7 fewer differing objects |
| P/v12 | bare member bound `[Cfg.XLEN:0]` | not modelled | fullname | same as base (abstains) |

### § funcCfgPatAnyBody714 (src/ParamEmit.cpp, law 195's `reach`)

Switch R11U714_FCPANYBODY_OFF. Law 195's evaluator gate
(`straightCopyBody195`) is lifted: golden v1.96 makes the elaborated
pattern op reference bare for every builder body (grid E e01 to e10: an `&&`,
a select, a comparison, an if, a for loop). E/e09 (a for loop) converts in
default mode (STRICT_NOTEQUAL fullname to STRICT_EQUAL); its testflags mode
keeps another cause (actual), as the base's B/d02 does. E/e14 (the same
parameter valued by a pattern literal, no call) keeps the name in golden
and is untouched. Pass 195's cases rerun on the final binary: every gate
case of r11u195repro and v11u195repro is byte-identical to the base; the
evidence cells tools/probe/r11u195repro S/s29 and tools/probe/v11u195repro
F/f08 move closer (CMP_FAIL both, one fewer differing object each, no new
key). The gate cases tests/probe/r11u109repro/grid/f1 b01 to b04 move from
STRICT_NOTEQUAL fullname to STRICT_EQUAL in default mode (testflags:
actual remains, as on B/d02).

### § caseBReadSharesLeftover714 (src/ParamEmit.cpp records, src/ModuleEmit.cpp reads)

Switch R11U714_CASEBLEFT_OFF. The drain records the copy it made of each
caller pattern element (`leftCopy714()` in src/law/LawState.h); the
deferred case-B rebuild of § spVoidCastCaseB109 returns that copy for a
member read inside the elaborated pattern, except when the read is the
pattern's own operand (resized below; keeps the element: E/e15 abstains).
B/d01 (bail) converts in default mode; B/d02 (no bail, no copy) keeps the
element and is untouched. E/e11, E/e12, E/e13 (2 and 3 instances, a
generate-for) move from CMP_FAIL to STRICT_NOTEQUAL line (another cause).

## Object check

lcobjects.sh on the grids (B, E, P, T, A) in both modes and on the moved
cells of passes 109 and 195: idnew=0 and unr_new=0 on every cell; every
moved cell has fewer objects beyond golden and fewer of golden's missing.
No crash; no `error` in the slang logs of the rows; no `SNT:` or `ERR:` in
Surelog's logs of the cells.

## Switch-off identity

With R11U714_OFF=1, and with the three switches set together, the bytes
of all 96 grid cells (both modes) and all 16 target rows equal the base
binary's. Each switch alone moves only the cells listed under its law.

## Abstention: Surelog bug record (cause D, not filed)

Minimal source (tools/probe/r11u714repro/cases/T/t01):

    module is #(parameter type entry_t = logic) (output logic [7:0] o);
      typedef struct packed { logic [3:0] st; entry_t [3:0] sbe; } fwd_t;
      fwd_t fwd;
      assign fwd = '0;
      assign o = fwd.st;
    endmodule
    module top(output logic [7:0] p);
      is #(.entry_t(logic [12:0])) u_is(.o(p));
    endmodule

Golden writes the `'0` fill with size 8 (4 + 4 x 1, the default `logic`),
where the override makes `fwd_t` 56 bits wide (4 + 4 x 13); with the default
`logic [1:0]` (t04) golden writes 12. An unsized fill takes the width of its
assignment context (LRM 5.7.1, 11.3.3), which is the overridden type's.
`entry_t [3:0] fwd` directly (t03) is sized 13 per element in golden and
ours alike. Not reproduced; TypeParamMemberAccess cannot convert while
the size is the only accepted value.

## Predicted movers of the gate

- surelog: StructParamFuncBodyFieldCompare default and testflags,
  STRICT_NOTEQUAL to EQUAL (strict equal).
- probe: r11u109repro/grid/f1/b01_casts, b02_shl, b03_x32, b04_dec,
  STRICT_NOTEQUAL to EQUAL; the 12 new cases of r11u714repro EQUAL.
- uhdm2rtlil: none.
- No regression expected.

## Cases

- tests/probe/r11u714repro/cases: B/b02 B/b03 B/b04 B/c02 P/v1 P/v2 P/v4
  P/v5 P/v6 P/v7 P/v8 P/v9 (strictly equal in both modes).
- tools/probe/r11u714repro/cases: the evidence and residue cells named
  above (B/c01 B/d01 B/d02, E/e01 to E/e15, P/v3 P/v10 P/v11 P/v12, T/t01 to
  T/t04).

## Gate (final binary, stages probe surelog uhdm2rtlil; exit 0)

- probe: regressions=0 conversions=5 changes=0 only-fresh=12. The four
  predicted r11u109repro/grid/f1 cases, and one not predicted:
  r11u151struct/cases/D/e07_mod_qual_opmember (STRICT_NOTEQUAL fullname(10)
  to EQUAL; § leftoverRefBareOnBail714 alone moves it). The 12 new cases
  read EQUAL.
- surelog: regressions=0 conversions=2: StructParamFuncBodyFieldCompare
  default and testflags, as predicted.
- uhdm2rtlil: regressions=0 conversions=0, as predicted.
- svtests and downstream: not run (no target there; the verifier's and the
  master's gates run them).

## Content scan against the base's control sweep

53938 STRICT_EQUAL, 1 RAW_STRICT_EQUAL (an equal probe row of r11u123canon),
12 ONLY_SWEEP (the new cases), 7 STRICT_NOTEQUAL: the seven gate
conversions above. No open row moved.
