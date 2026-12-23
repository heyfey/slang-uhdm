# Pass 715 (r11u715repro): the rows pass 708 left

Implementer pass on base 1122a348a (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). No independent verifier has run yet: this pass ships
as a patch for one.

## Table by cause

Distances: object keys golden and ours do not share (idlist, reached
objects; `all` with the parent in the key, `vis` without), default mode,
before -> after this pass. The testflags mode reads the same numbers on
every row but OverriddenTableSelect (386/352).

| Row | Distance | What differs (reached objects, read in order) | Cause | Taken |
|---|---|---|---|---|
| ff_nested_cfg_guard (u) | 323/307 -> 319/303; NOT_EQUAL -> STRICT_EQUAL both modes | (1) `child`'s definition listing: param_assign `CFG` (47:21) keeps the func_call `buildCfg(setUserCfg())`, golden the assembled 130-bit BIN constant at the qualifier span; the definition parameter lacks the BIN value; the elaborated `u_child.CFG` lacks it too | C1: the R1 record of asmEncFollowsRef13 abstains when the first instance overrides the parameter; golden's definition listing does not depend on the override | yes: § ovDefAsmRefFold715 |
| | | (2) strict, four records: the ref_typespec of the member-`u` leftover constant (41:44) in the struct typespec copies is named `cfgp`, golden the copy's chain `CFG.cfgp::cfg_t.u` (also `<in>` under the comparator) | C2: the clone of a member value made for a copy (structCopyNestedAnnotDeep232's cloneVal) copied the shared value's stored name | yes: § leftoverCloneRefChainName715 |
| | | (3) parent only: the package param_assign's rhs constant under the module listing (40:25) is not parented in ours; the 300 keys of the distance are golden's unreached struct typespec copies of evalFunc (the weaklyReferenced section), no comparator reads them | older, not read by either comparator | no |
| prim_lfsr_perm (u) | 314/188, unchanged | (1) elaborated `lfsr_i.StatePerm` (53:47): golden the BIN 160 constant at the DEFAULT's span (53:59) bound to the formal's logic_typespec, the same object as the elaborated continuous assignment's right side; ours the package parameter's concatenation `{160'h...}` at the actual's span; (2) `DefaultSeedLocal` (21:36) a ref_obj in golden, a constant in ours; (3) `gen_max_len_sva` `{(32-1){1'b1}, 1'b0}` (608:22) folded in golden to an unlocated BIN 32; plus parents | P1: an override actual that reads a package parameter whose packed concatenation Surelog folds (pkgPackedConcatFolds496) is that folded BIN constant, as a literal actual is (grid E: e01, e02, e05, e06 golden BIN at the default's span; e03 literal, e04 plain package parameter equal on the base); P2, P3 not decoded | no (P1 proven on grid E, not written: the row needs P2 and P3 too) |
| ibex_dummy_instr (u) | 621/529, unchanged | the same P1 (the 160-bit constant), P2 (`DefaultSeedLocal`), P3 (608:22), the range bound `LfsrWidth-1` (720:18) folded to INT 31 in golden, `cmp_val`/`cnt_q` references unbound in golden | P1-P3 as prim_lfsr_perm, P4 range fold, P5 unbound references | no |
| struct_array_param_pattern (u) | 398/378, unchanged | (1) `key_sel_e'('0)` in a pattern item (32:63): golden UINT 0 size 64 at the cast span, ours the cast operation (package and elaborated module); (2) a pattern item reading a package parameter (`lc_phase: DecLcStDev`, 33:116): golden's constant is parented at that parameter's param_assign with no typespec, ours at the pattern with a ref_typespec; (3) the elaborated module has no continuous assignments `pi = PartInfo[idx]`, `p0 = PartInfo[3]` in golden, ours has both; (4) the package's first param_assign constant (7:35) has no counterpart in golden's walk (uhdm-cmp's first report) | four causes, none decoded on pairs | no |
| OverriddenTableSelect (s) | 364/330 (386/352 testflags), unchanged | (1) the elaborated `m_default.mat_p` (19:79): golden the package parameter TB's concatenation tree with a bit_typespec copy, ours a folded constant; (2) generate-scope `mat_p[1][i]` (14:22): golden binds the very operand constant of the concatenation (8:58, `3'b000`), ours a var_select; sizes 32 against 1 | the element select of a parameter of several packed dimensions (the family the brief reserves: param_packed_3d_elem_override) | no |
| struct_param_indexed_member_read (u) | 750/434, unchanged | (1) the package member typespec of `PipeRegs` (28:21): golden an alias typedef chain named `p::grp_fmt_alias_t` at the package with an element ref, ours a logic_typespec named `grp_fmt_alias_t` aliased through the member; (2) package typespecs 6 in golden, 7 in ours; (3) hier_path names `PipeRegs[0]` against `[p::ADDMUL]` | not decoded | no |
| FuncStructVal (s) | 861/593, unchanged | (1) `$unsigned(...)` inside a function's struct value: golden parents the operand constants at the sys_func_call, ours at the param_assign (14 sites); (2) member leftover values UINT 2147483648 / 1073741824 in golden, 0 in ours; 241 hunks in the reached dump | not decoded (a CVA6 configuration; the longest tail) | no |

Shared causes: P1-P3 between prim_lfsr_perm and ibex_dummy_instr. C1 and
C2 are ff_nested_cfg_guard's only reached causes. None of the seven rows'
causes is one of passes 711 to 714 as far as read; OverriddenTableSelect
stands in the reserved multi-dimensional select family.

Chains read with a scratch build that removes each step: ff_nested_cfg_guard
(C1 removed by b1, C2 by b2: STRICT_EQUAL). The other six were read one
divergence deep on the comparators and on the reached dump (all their
reached divergences listed above); prim_lfsr_perm's first was decoded on
grid E (P1), not removed.

## Laws

- § ovDefAsmRefFold715 (`R11U715_OVDEFASMREF_OFF`, src/ParamEmit.cpp, at
  asmEncFollowsRef13's R1 record): the definition listing of a parameter
  the instance overrides records the R1 fold as the listing of a module
  nobody overrides does; the gate value is the declaration default's own
  (slang's value of an overridden parameter is the actual's), the bits are
  the base constant's (the R1 drain). The elaborated copies take the value
  through paramValueIsDefRhs124. Clauses: CLAUSES.
- § leftoverCloneRefChainName715 (`R11U715_CLONEVALNAME_OFF`,
  src/ParamEmit.cpp, structCopyNestedAnnotDeep232's cloneVal): the clone
  of a member value a struct typespec copy owns stores no full name, so its
  ref_typespec reads the copy's chain like the member's own ref. Clauses:
  CLAUSES.

With both switches set the binary writes the base's bytes (a01, c07, d01,
d05, b05 and the row, cmp).

## Grids

Cells under tools/probe/r11u715repro/cases and tests/probe/r11u715repro/cases
(A: override against none; B: the package value's form; C: the elaborated
value of an overridden parameter; D: a nested struct built from an
argument, 1 to 3 instances, generate-for, imports; E: P1; F: instances,
generate-for, generate-if, interface, sibling default, builders, widths).
Both modes (default and `-elabuhdm`/`--elabuhdm`), every cell legal for
both tools (slang logs without errors, Surelog 0 errors).

Coverage: cells where golden differs from the base on the law's objects:
A a01, a05; B b01, b06; C c03, c07, c08; D d01, d02, d05, d06, d11, d12;
F f01-f04, f08, f11, f12 (19). The patched binary writes golden's objects
there in all 19; 9 of them read STRICT_EQUAL (tests/probe), the other 10
still differ first in an older cause (listed in CLAUSES). Cells with an
object neither golden nor the base has: 0 (lcobjects flags b06 and c03
with idnew 2: the key `constant 11:52 ^param_assign` is now written twice,
once for golden's definition constant and once for the base's own elaborated
override constant that golden writes as an operation; no new object).

Older residues rerun (tools and tests cases of passes 13, 174, 232, 573,
708 and their verifiers, 185 cells, default mode; two cells slang rejects,
r11u708 D d03 and F f10, unchanged): 23 cells change bytes, the dump
distance to golden never rises; 10 convert to STRICT_EQUAL (708's F f07
f09 f13 f14 f15 f16 and P p00 p01 p02 p04: pass 708's abstention "the
instance overrides the parameter" is this pass's C1), one moves from
CMP_FAIL to STRICT_NOTEQUAL (ub u19); no lcobjects flag.

## Predicted movers (written before the gate)

- uhdm2rtlil ff_nested_cfg_guard: CONVERSION in default and testflags.
- probe: the new cases are new rows; older probe cases whose sources build
  function-built package structs read by an overridden parameter or carry
  nested leftover clones may CHANGE toward equal; no REGRESSION.
- surelog: no conversion; FuncStructVal and the other targets read
  byte-identical on hand runs.
- svtests not run (no target there; the law can reach it only through
  function-built package structs).
