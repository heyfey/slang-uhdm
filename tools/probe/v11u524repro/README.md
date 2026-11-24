# v11u524 — verifier of pass 524 (§ ordTypeParamBinds524, § tpMemberBindsDefDefault524)

Verdict: **ACCEPT-WITH-FIX**. Base 05e128883 (pass 523 landed); the implementer's patch was measured at
020eec0c1 first, then rebased cleanly. LHS / golden = Surelog v1.88 (51a0770979).

## The break and the fix

§ ordTypeParamBinds524 read the positional actual at index i as binding the i-th header declarator.
Surelog binds `moduleParams[i]` (third_party/Surelog/src/DesignCompile/DesignElaboration.cpp:2085-2093):
every `paParam_assignment` of the definition in source order. A header item written `type T = ...`
with no `parameter` / `localparam` keyword is a `list_of_type_assignments`
(third_party/Surelog/grammar/SV3_1aParser.g4:323), not a param_assignment, so it is missing from that
list; the body's parameter and localparam declarators follow the header ones.

- B/b19 `module inner #(type T = logic [3:0])`, `inner #(logic [3:0])`: pristine EQUAL, law
  STRICT_NOTEQUAL (pristine-right, patched-wrong). Golden binds nothing.
- B/b06 (the same with a body `localparam int X`): golden marks `X` overridden (param_assign
  vpiOverriden:1); B/b01, b02, b03, b20, b22: the law added objects that golden does not have.
- B/b07, b21 (no header list, body `parameter type T`): golden binds `work@dut.u_in.T`; the law abstained.

Fix (`fixOn(524, "R11V524_MODPARAMS_OFF")`, src/UhdmExporter.cpp in the `ovr110` census): build
Surelog's `moduleParams` (keyworded header items, plus the body's ParameterDeclarationStatements) and
slang's positional list (the non-local header declarators, or the body `parameter`s when there is no
header list). Register position i only when both name the same parameter. Results: b19 EQUAL again;
b01, b02, b03, b06 back to the pristine bytes; b07, b21 STRICT_NOTEQUAL -> EQUAL; b20 binds T and not U.

## Attack grid (55 cases, tests/probe/v11u524repro/cases = EQUAL, tools/probe/v11u524repro/cases = rest)

pristine 05e128883 -> verified binary; probe status (uhdm-cmp + uhdm-strictcmp); downstream verdict.

| group | axis | W->R | W->W | R->R | R->W |
|---|---|---|---|---|---|
| A | positional actual kinds: signed, packed 2-D, int unsigned, scalar, reg, shortint, parameter-sized dims; typedef with dims, type(expr), package struct, anonymous struct/enum | 7 | 5 (a04 a05 SLANG_REJECT; a06 a07 a08 abstain) | 0 | 0 |
| B | header forms: keywordless `type`, value/type order, defaults on earlier parameters, `$bits(T)` default, relay `#(logic [$bits(T)-1:0])`, generate if/for, instance arrays, two declarators, body parameters, interfaces, a class | 12 | 9 | 1 (b09 class) | 0 (b19 with the law alone) |
| C | members over T: unpacked struct, nested struct, interface typedef, enum default, int default, two type parameters, body type parameter, packed union, packed array of struct, always_ff, member read as a child port actual; struct overrides, unpacked dims, localparam type, generate scope, class, function scope, scoped default, dependent default | 11 | 11 | 0 | 0 |

Downstream over all 86 grid cells (the implementer's 31 and these 55): DIVERGENT -> IDENTICAL 16,
EQUIVALENT -> IDENTICAL 9, STATUS_DIFF -> IDENTICAL 1, DIVERGENT -> EQUIVALENT 1, unchanged 59;
0 leave IDENTICAL.

The implementer's grid: 19 of 19 EQUAL; residues P/p02 p03 p09 p14, M/m03 m05 m10, T/t01-t05 reproduce as written.

## Residues (wrong on both binaries)

- C/c20, c21 (`parameter type T = logic [W-1:0]`, `.W(8)` override, member `T a`): STRICT fullname
  (6 / 9 objects). Downstream DIVERGENT -> IDENTICAL.
- C/c18 (default `p::w_t`): STRICT name. Downstream DIVERGENT -> IDENTICAL.
- C/c01, c17 (struct override with a `$unit` typedef port): NOT_EQUAL, our `logic_net work@dut.s_t`
  (an existing face, not this law). Downstream DIVERGENT -> IDENTICAL / EQUIVALENT.
- C/c07 (`T a [2]`), c08 (localparam type), c09 (generate scope), c10 (class), c19 (function scope):
  the law abstains or takes the member without converting the case.
- B/b08, b18 (interface `#(logic [7:0])`): NOT_EQUAL at the same object as pristine.
- B/b01-b03, b06, b20, b22 (keywordless `type` header items): Surelog's misaligned binding; not taken.
- positional_type_param / P/p09: the elaborated `assign w = $bits(T)` is the definition's cont_assign
  object in golden (`work@inner.T`, `work@inner.w`), for named overrides too; not cheap, not taken.

## Switch-off identity

146 runs (the implementer's 31 cases, the 55 attack cases, 20 random probe cases, 20 random
uhdm2rtlil tests x {testflags, default}). Every run used the same output path, deleted first.
- `R11U524_OFF=1` and `R11U524_ORDTP_OFF=1 R11U524_TPMEMBER_OFF=1` against pristine: 0 of 146 differ,
  at 020eec0c1 and at 05e128883.
- `R11V524_MODPARAMS_OFF=1` against the implementer's binary (020eec0c1): 0 of 146 differ.

## Gate (verified binary at 05e128883 against the master's control /tmp/int523)

| stage | rows | moves | breaks |
|---|---|---|---|
| probe | 34538 (49 new: 19 r11u524repro + 30 v11u524repro, all EQUAL) | 14 -> EQUAL (r11u281 TR/r07, r11v120 D/d06 T/t07, v11u111 y62, v11u160 TV/w06, v11u487 VB/vb01 vb09 vb13 vb14 vb15, VD/vd01 vd23 vd24 vd27) | 0 |
| uhdm2rtlil, both modes | 3066 | 6 STRICT_NOTEQUAL -> CMP_EQUAL strict-equal (dyn_elem_field_ff_override, typeparam_nested_member_port_actual, typeparam_struct_sibling_member_offset x2); 2 CMP_NOTEQUAL -> STRICT_NOTEQUAL (typeparam_relay_name_capture x2) | 0 |
| Surelog suite, both modes, minus the fenced tests | 1588 baseline rows + 170 rows of 85 suite tests the baseline does not list | 2 CMP_NOTEQUAL -> STRICT_NOTEQUAL (TypeParamRelayNameCapture x2, not in the baseline) | 0 |
| sv-tests | 2346 | 0 (generated/rsd/rsd.sv TIMEOUT -> SURELOG_CRASH: the Surelog lane, not our binary) | 0 |
| downstream | 1533 | 8 -> IDENTICAL (dyn_elem_field_ff_override, positional_type_param, typeparam_bits_ancestor_member, typeparam_default_twin_inst, typeparam_genscope_struct, typeparam_nested_member_port_actual, typeparam_relay_name_capture, typeparam_struct_sibling_member_offset) | 0 |

Scripts: drive.py (probe status + downstream verdict of every dut.sv under a root, one binary per run),
join.py, sd.py (strict first differences against the cached golden).
