# v11u548repro — verification of pass 548 (r11u548)

Verifier of r11u548 (six laws: § sysCallKwVecTypeArg548,
§ bareTypePortParamFirst548, § pkgTdStretchFirstDim548,
§ tfArgUnpackedFormalWrites548, § dimDottedBaseResolves548,
§ dimTypeNameFullySpec548). Implementer base 63dd0f712; verified patch
rebased onto 66be64101 (pass 545) and then 9fe8049a6 (pass 547).

Direction in every note: golden = Surelog, ours = slang-uhdm.

## Verdict

ACCEPT-WITH-FIX. Four fixes, each under its own `fixOn(548, ...)` switch:

| switch | site | what broke (pristine right, r11u548 wrong) | fix |
|---|---|---|---|
| R11V548_IMPORTSTAY_OFF | src/ParamEmit.cpp (§ bareTypePortParamFirst548) | the partition moved the module's bare port entries ahead of the MATERIALIZED IMPORTS. 23 gate probe cases went EQUAL -> NOT_EQUAL: r11u459repro UD (14), v11u459repro VA (5), r11u419repro UO uo16 uo20-uo22, v11u419repro VP vp01 vp09 (`import p::*;` with `#(A=8)` or `#(parameter A, int B)`) | partition only the entries after the leading imported parameters (§ implicitPortParamListedFirst419's order: imports, keyword-less port entries, the rest) |
| R11V548_BARESRCORDER_OFF | src/ParamEmit.cpp (same block) | § implicitPortParamListedFirst419 has already pulled a bare VALUE entry ahead of a bare TYPE entry written before it; the stable partition kept that order (PP/p14 `#(parameter int W, type T, int Z)`, PP/p22) | sort the bare entries by source rank |
| R11V548_ELABVIEW_OFF | src/ExprEmit.cpp r9DimNamesResolved (both new arms), state src/law/LawState.h `bitsFoldElab548` set by srlgBitsFoldArg | the two bound laws also answered "unresolved" for the ELABORATED listing, so `$bits(<typedef>)` stayed a sys_func_call under uhdmtopModules where golden folds (no `$bits` sys_func_call in any golden elaborated listing: DB/d03 d10 d11 d14 d16, BF f02 f04 f07) | in the elaborated view (srlgBitsFoldArg's elabView) both arms keep the answer they replaced |
| R11V548_TASKFORMAL_OFF | src/EmitHelpers.h tfArgWriterCanon548 (now takes the formal) | a TASK formal `o_t arr [2]` relocated `o_t`; golden keeps the declaration span (UF/u01 `output`, u14 `input`: golden `o_t` 1:9, r11u548 2:26/2:25) | the dimension strip applies to function formals only |

## Reproduction (implementer's claim, base 63dd0f712, binaries pristine 95bb1563 / r11u548 3f05043b)

The 28 moved cases: 28 EQUAL on r11u548 (BK 8, PB 8, SD 6, UA 5, BF 1);
pristine 5 EQUAL, 6 SN:endcol, 4 SN:line, 13 NOT_EQUAL. The 14 residue
cases: as the README says (BF/f06 -> SN:file; the rest NOT_EQUAL both).
The 14 claimed rows reproduce on the gate harness (table under Gate).

NOT reproduced: "300 probe, 0 moved". The full probe stage on the r11u548
binary moved 23 EQUAL cases to NOT_EQUAL (the IMPORTSTAY break above).

## Attack grid (tools/probe/v11u548repro/cases, 88 cases)

Final binary at 9fe8049a6 against the pristine binary of the same base
(right = EQUAL; STRICT = cmp-equal, strict differs):

| group | axis | cases | wrong->right | wrong->STRICT | right->right | wrong->wrong | right->wrong |
|---|---|---|---|---|---|---|---|
| KV | $bits/$size/$high/$low/$left/$right/$dimensions of logic/bit/reg, signed/unsigned, 1-3 packed ranges; port, net, param, typedef, function, generate-if, multi-line | 23 | 10 | 0 | 0 | 13 | 0 |
| PP | parameter port lists: `parameter`/`localparam`/`type`/bare typed/bare untyped in every order, overridden by name and by position, several instances, interface, program, port-header and body imports | 21 | 8 | 2 (fullname) | 6 | 5 | 0 (after IMPORTSTAY, BARESRCORDER) |
| SD | package typedef vars/nets/ports with 1-3 unpacked dims, `[0:1]` ranges, wildcard import, enum, logic vector, two declarators, wire, two instances | 11 | 6 | 0 | 4 | 1 | 0 |
| UF | function/task formals of typedef type: fixed/dynamic/queue/assoc/2-D, input/output/ref, package/module/$unit, enum, logic vector | 15 | 5 | 0 | 1 | 9 (u05 STRICT line both) | 0 (after TASKFORMAL) |
| DB | bounds with dotted names (struct-parameter members, package constants, body localparams, interface params) and typedef names, fully and not fully specified, definition and elaborated view, one and two instances | 18 | 1 | 4 (file) | 3 | 10 | 0 (after ELABVIEW) |

Moved to tests/probe/v11u548repro/cases (50 cases, LAW files): every case
above that reads EQUAL or STRICT_NOTEQUAL on the final binary except UF/u05
(STRICT line on pristine too).

## Residues (first differing object, golden side)

| case | head |
|---|---|
| KV/k01 k21 `logic signed [7:0]` | sys_func_call shape (signed keyword node), as r11u548 b03 |
| KV/k04 k05 k06 k24 ($size/$high/$low/$left/$right/$dimensions) | golden names the call `$$high`, `$$low`, ... and keeps the unsupported_expr arguments in the elaborated view; ours `$high` with no arguments |
| KV/k15 typedef bound, KV/k18 generate-if condition | golden folds to a constant (span `$bits`), ours keeps the call |
| KV/k08 `logic unsigned`, k09 `$bits(byte)`/`$bits(int)` in port ranges, k16 package param, k17 `$clog2($bits(..))`, k23 param default | not this law (both binaries identical) |
| PP/p03 p13 (a `localparam` port item) | not this law |
| PP/p06 (interface `type T`), PP/p20 (program `int V`) | Surelog drops the bare item from an interface's type parameters and from a program entirely (CompileModule's port-list loop) |
| PP/p22 | order now golden's; next head the `pk::n_t` typespec parent |
| SD/s03 package logic-vector typedef | not this law |
| UF/u01 u12 u14 u15 (tasks) | golden's call is a func_call; a plain task formal (u12, u15) already relocates `o_t` in pristine (golden does not) |
| UF/u02 u03 u07 | dynamic/queue/vector formals: other heads |
| UF/u05 package function formal, UF/u08 assoc formal | STRICT line / NOT_EQUAL: `o_t` span head |
| DB/d13 plain module parameter in a struct-typedef bound | pre-existing: srlgFullySpecType ignores the elaborated view, golden folds |
| DB/d02 d04 d09 d10 d11 d12 d14 d15 d17 | elaborated `$bits` fixed; remaining heads are other objects (hier_path over `K`, interface `b.W`) |

## Switch-off identity (66be64101 base, final binary)

183 runs (the 130 r11u548/v11u548 cases, 33 gate movers, 20 random probe
cases, all under tests/probe or tools/probe): R11U548_OFF=1 byte-identical
to the pristine binary 183/183. With one law switch off, each run equals
either the pristine or the final bytes (never a third output). R11V548_OFF=1
equals the r11u548 binary on 149 of 150 runs at 63dd0f712 (the other is a
case slang rejects, no database on either side). 20 random CMP_EQUAL uhdm2rtlil rows,
both modes: all switches byte-identical to pristine (63dd0f712 base).

## Gate (final binary at 66be64101, the control rows of that base, fenced tests excluded)

| stage | rows | moved |
|---|---|---|
| probe | 36517 (36439 + 78 new) | 8 toward (7 SN:endcol -> EQUAL, r11u419 uo15 NOT_EQUAL -> EQUAL), 0 away; new: 72 EQUAL, 6 STRICT_NOTEQUAL (v11u548 DB d01 d03 d16 d18 file, PP p12 p16 fullname) |
| uhdm2rtlil both modes | 3066 | 10 toward: array2d_row_default_elem_write, bits_of_anonymous_packed_type, func_formal_elem_member_dyn_read, tf_formal_array_elem_select d/t -> CMP_EQUAL strict equal; param_port_bare_type d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(3) |
| Surelog suite both modes | 1758 | 4 toward: BitsOfPackedType d/t -> CMP_EQUAL; ParamPortBareType d/t -> STRICT_NOTEQUAL fullname(3) |
| sv-tests | 2346 | 0 |
| downstream | 1533 | 0 |

## Smoke at 9fe8049a6 (pass 547 landed; final binary)

280 probe cases (the 78 pass-548 cases in tests/probe, the 52 residues in
tools/probe, the 33 gate movers above, every r11u547/v11u547 case): 0 away
from the 9fe8049a6 pristine binary (157 EQUAL both, 59 toward, the rest
unchanged). The 14 claimed rows read as in the gate table. The full
stages were not re-run at 9fe8049a6; the landing chain runs them.
