# Pass 732 (r11u732repro): struct_alias_array_pattern to equal: a parameter over a module's alias of a package struct, with packed dimensions, is typed by the alias's struct and keeps its pattern in source order; a port connected to it takes a copy of the pattern; a type parameter overridden by the alias is the package type's; a scoped or dotted head of a type-parameter array bound spans the whole name

Implementer pass. No independent verifier has run on this pass yet.
Base cfa3eaa0f (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause

Every row was read on the base and on the final binary in both modes
(default: `dut.sv --single-unit`; testflags: `--single-unit --nobuiltin`)
with `uhdm-cmp`, the strict comparator, the parent comparator and the
dumps. Distances are `all/vis`: the object keys golden and ours do not
share, with and without the parent in the key.

| Row | Divergences in order (object, both sides) | Cause | Taken |
|---|---|---|---|
| struct_alias_array_pattern (u) | 1. C1: `AddrMap` (`localparam rule_t [1:0]`, `typedef pkg::xbar_rule_32_t rule_t` in `dut`): golden types the parameter, in the definition and in the elaborated view, by the module's listing `struct_typespec (rule_t)`, the dimensions dropped; ours an `int_typespec` (definition) and a `packed_array_typespec` (elaborated). 2. C2: `AddrMap`'s elaborated value: golden the kept pattern operation in source order, the first element sized 32 (the struct's first member), the second 0; ours a 192-bit `UINT` constant (the 723 readers abstention folds it for the whole port connection) and an elaborated cont_assign golden does not write. 3. C3: `u`'s high conn `.addr_map_i(AddrMap)`: golden a copy of that operation at 30:55-30:62, every typespec reference named `work@dut.u.addr_map_i`; ours a `ref_obj` with no actual. 4. C5: `u`'s type parameter `rule_t` overridden by the alias: golden the elaborated listing of `.rule_t(pkg::xbar_rule_32_t)` (a struct copy parented at the type parameter, the port variable typed by it); ours `logic_typespec (rule_t)`. 5. C6: `addr_map_i`'s range bound `Cfg.NoAddrRules-1`: golden `INT:1` at the whole `Cfg.NoAddrRules` (20:19-20:34); ours `UINT:1` over the whole bound (variable) and the first token `Cfg` (the type-parameter wrap typespec). | 1: Surelog types the parameter by the typedef it names, which is the alias's struct. 2: the pattern is matched against that struct. 3: the high conn compiles the actual with reduction, its parameter arm clones the param_assign Rhs. 4: elabTypeParameter_ resolves the override past the module's alias. 5: the fold is located at the expression's first child, the whole left operand. | **Yes: § aliasDimParamTsListing732, § aliasDimKeptPatShape732, § portParamKeptPatCopy732, § tpOvrAliasSeeThrough732, § dottedHeadBoundAtHead732, § tpArrBoundScopedHead732.** STRICT_EQUAL in both modes (677 / 587 objects), the parent comparator equal. 196/194 -> 119/119 in both modes: every remaining key is golden's (clone_tree copies parented at ref_typespecs, collected), ours holds no key golden lacks. |
| struct_array_param_pattern (u) | 1. `key_sel: key_sel_e'('0)` in `PartInfo`'s pattern (32:63): golden the folded `UINT:0` size 64 (no decompile), ours the cast operation over `'0`, in the package listing and in `dut`'s copy. 2. `lc_phase: DecLcStDev` (33:116): golden the package parameter's own value constant (parented at its param_assign 11:41, a `logic_typespec` reference), ours a copy parented at the pattern with no typespec. 3. The same in the elaborated copy (`work@dut` reference). | Read on the dumps; not removed in a scratch build. | No. 398/378 unchanged (bytes identical to the base, both modes). |
| struct_param_indexed_member_read (u) | 1. Strict first: the member `PipeRegs` typed `grp_fmt_alias_t` (an alias of a packed-array typedef): golden `logic_typespec (p::grp_fmt_alias_t)` in the package with an element typespec and the range `[0:NUM_G-1]`; ours a typedef-alias copy under the typespec_member. 2. The pattern constants of `DEFAULT_IMPL` (19:19...): golden unparented shared constants, ours parented at their operations. 3. 266 more dump hunks of typespec copies. | Typespec copies per use. Not removed in a scratch build. | No. 750/434 unchanged (bytes identical). |
| genvar_param_slice_by_struct_array_member (u) | 1. `RndCnstPartInvDefaultTop` (`{96'(...), 104'(...)}`): golden the kept concatenation of two size casts, ours a 200-bit constant. 2. Its cast operands' typespecs (integer_typespec per cast). 3. The readers of the parameter through it. | A wide concatenation of casts kept by Surelog. Not taken (brief: only after one of the rows above converts; not started). | No. 599/581 unchanged (bytes identical). |

Only struct_alias_array_pattern got its chain removed in scratch builds
(six causes, eleven builds); the other three got their first divergences
read only.

## The laws

| Law | Switch | Site | Grid |
|---|---|---|---|
| § aliasDimParamTsListing732 | R11U732_ALIASDIMTS_OFF | ParamEmit.cpp, aliasDimParam732 (shape), the definition and elaborated parameter branches record, the end of drainShareDefParamTs binds the module's listing (aliasDimTs732, LawState.h) | cases/a |
| § aliasDimKeptPatShape732 | R11U732_ALIASPAT_OFF | ParamEmit.cpp, the 723 readers abstention (readByNonBodyPort732) and the elaborated normalisation after pass 723's elabStructArrPatKept723 | cases/a, p p04 p06 p08 p09 |
| § portParamKeptPatCopy732 | R11U732_PORTPATCOPY_OFF | ModuleEmit.cpp, keptPatCopy732 and the elaborated connection chain; references re-bound at the end of drainShareDefParamTs (portCopyRt732, LawState.h) | cases/p |
| § tpOvrAliasSeeThrough732 | R11U732_TPALIAS_OFF | ParamEmit.cpp, tpOvrAliasSeeThrough732 in the elaborated type_parameter TypeAlias branch | cases/t |
| § dottedHeadBoundAtHead732 | R11U732_DOTHEAD_OFF | TypeEmit.cpp emitPackedStructArrayVar, after pass 648's pavBinBoundFold648 when it declines | cases/b |
| § tpArrBoundScopedHead732 | R11U732_TPSCOPEDHEAD_OFF | TypeEmit.cpp emitTypeParamArrayVar and emitVectorTypedefArrayVar (after pass 196's tpArrBoundAtLeftOperand196), ModuleEmit.cpp tpDimVecWrap510 | cases/b |

The clauses, their pairs and abstentions are in `CLAUSES`. Instances: two
instances (a13, p06, p10, t08, t13, t22), three (p08), generate-for (a19,
p09, t17), generate-if (a17, p05, p13: abstentions), override (b01, b04,
p11), relay (t19), header parameter (a18), import (a15, t06).

Equal cases: `tests/probe/r11u732repro/cases/` (55 cases, STRICT_EQUAL, the parent comparator equal).
Residues: `tools/probe/r11u732repro/cases/` (a02 a06 a07 a12 a16 a17 a23,
b03 b11 b13 b14 b15, p01 p03 p05 p07 p11 p12 p13 p15, t18 t20 t23 t24); none is
worse than the base by the key distance and none holds an object golden
does not write beyond the base's (lcobjects: two flags, below).

## Residues and findings

- The bare-bound VECTOR clone (t04, t22): golden lists a copy `s_t` per
  instance parented at the type parameter, ours one shared unparented copy;
  this is pass 620's tpListBareBound620 existing shape (the base writes the same on
  tests/probe/r11u620repro-style `import pkg::*; .T(s_t)`, case t21 equal on
  the base). Neither comparator reads it; ours writes fewer objects, not
  more. lcobjects flags it (idnew 1).
- The array over the package typedef itself read by a port (p01, v11u723
  RD rd01) stays folded by the 723 readers abstention; a generate-block
  connection and a relay parameter (p05, p07) do too, where golden keeps the
  operation. Lifting the abstention for those readers needs its own pairs.
- The packed_array_net copy of a dotted bound and a module-body variable
  (b11, b13, b14, b15) keep UINT over the whole bound: another producer.
- t20: Surelog does not apply a positional type-parameter override
  `#(r_t)` (golden types the port by the default `logic`). An LRM-decidable
  Surelog bug (IEEE 1800-2017 23.10.2.1: positional parameter value
  assignment applies to type parameters too); not modelled, recorded here.
- Pass 730's shared ground (a packed-array member pattern) was not touched.
- Row Tnoc (surelog, open in both modes): a first gate on an earlier final
  binary moved its content. `typedef types.tnoc_flit tnoc_flit` (an
  interface's struct typedef through an interface port) overriding
  `DATA_TYPE` was seen through: the 203 `struct_typespec (tnoc_flit)`
  copies at the type parameters came to equal golden's, but each copy's
  member typespecs (`tnoc_flit_data`, `tail`, `head`), which golden shares
  (one object each), were copied per instance on top of the base's own 203
  duplicates (key distance oo 338953 -> 340376, go 758138 -> 755907). The
  law now abstains on an interface's typedef (t24, whose own cell the see
  through had brought from 278 to 152 keys); the row is the base's bytes
  again at the final binary.

## Measurements

- Switch-off identity: with the six switches off, the final binary's
  databases are byte-identical to the base's on 1724 inputs (every grid
  cell, rd01 and the 778 neighbouring probe cases in both flag sets, the
  four target rows in both modes).
- Neighbouring probe cases (passes 111, 196, 510, 617, 620, 627, 647, 648,
  694, 697, 721, 723, 725, 726 and their verifiers, 778 cases): all 778
  byte-unchanged at the final binary. An earlier build moved r11u620 P
  p15_alias_enum and S s22_alias_struct_net (a package alias seen
  through); the module-scope clause of § tpOvrAliasSeeThrough732 and its
  package-alias abstention (t23) came from them.
- Gate: see the end of this file.

## Gate

Predicted before it ran (stages probe, surelog, uhdm2rtlil on final.bin):
uhdm2rtlil `struct_alias_array_pattern` default and testflags convert to
EQUAL; every other row of the three suites keeps its status; the 55 new
probe cases read EQUAL; regressions=0 in every stage.

First gate (an earlier binary, before the interface abstention): exit 0;
probe regressions=0 conversions=1 (v11u196repro TB b02, `t_t [pk::N-1:0]`,
STRICT_NOTEQUAL endcol -> EQUAL: § tpArrBoundScopedHead732, not predicted)
only-fresh=55; surelog regressions=0 conversions=0; uhdm2rtlil
regressions=0 conversions=2 (struct_alias_array_pattern default and
testflags, as predicted). Content scan against the control: 55 new probe
databases, b02, the predicted row, an unchanged-verdict re-read of
r11u123canon t07 (RAW_STRICT_EQUAL), and Tnoc in both modes (NOT_EQUAL,
read above, removed by the interface abstention). The gate below ran on
the delivered binary.

Gate on the delivered binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil"`): exit 0.

    probe       regressions=0 conversions=1 changes=0 only-fresh=55 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

Movers: uhdm2rtlil struct_alias_array_pattern default and testflags
(CMP_NOTEQUAL -> EQUAL, predicted); probe v11u196repro TB b02
(STRICT_NOTEQUAL endcol -> EQUAL, not predicted: its `t_t [pk::N-1:0]`
is § tpArrBoundScopedHead732's clause); the 55 new cases EQUAL.
Content scan against the control sweep of the base: 58 databases moved,
exactly the 55 new probe databases, b02 and the row in both modes; the
re-read r11u123canon t07 (RAW_STRICT_EQUAL) is byte-identical to the base
binary's database (the control's bytes differ, no law of this pass fires
in it). No open row moved.
