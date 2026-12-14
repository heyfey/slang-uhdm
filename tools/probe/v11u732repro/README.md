# Pass 732 (verifier)

Adversarial verification of r11u732 (laws § aliasDimParamTsListing732,
§ aliasDimKeptPatShape732, § portParamKeptPatCopy732,
§ tpOvrAliasSeeThrough732, § dottedHeadBoundAtHead732,
§ tpArrBoundScopedHead732) on the base of the pass, with the implementer's
patch applied and the master's cells n01 to n04 read.

Verdict:

- § aliasDimParamTsListing732: VERIFIED. The listing (the alias's
  struct_typespec, dimensions dropped) is golden's on every form of the F
  grid, read or not.
- § aliasDimKeptPatShape732: VERIFIED WITH A FIX. The readers predicate
  (lift 723's abstention only for body-level port readers) is an abstention
  narrower than golden, not a boundary: golden keeps the pattern whoever
  reads it (F grid, every form equal with and without a reader). The lift
  wrote a wrong copy when a pattern leaf is an expression (fix below).
- § portParamKeptPatCopy732: VERIFIED WITH FIXES (positional and
  parenthesized connections, expression leaves, flat ports; below).
- § tpOvrAliasSeeThrough732: VERIFIED WITH FIXES (a typedef over the type
  parameter; the copy's parent under a whole continuous assignment; a
  vector typedef's own copy; below).
- § dottedHeadBoundAtHead732: VERIFIED. One more one-property pair
  (`Cfg.N-0` against `Cfg.N+0`); the raw-text parse abstains on sums,
  products, parentheses (A clauses, residues).
- § tpArrBoundScopedHead732: VERIFIED. Spaces, hex and a package-qualified
  dotted head move the wrap span toward golden, nothing else (residues).

uhdm2rtlil struct_alias_array_pattern reads STRICT_EQUAL in both modes on
the verified binary (587 / 584 objects).

## Fixes (each under its own switch, `fixOn(732, ...)`)

- § portCopyNamedOnly732v (`R11V732_POSCONN_OFF`, ModuleEmit.cpp): the copy
  of the kept operation is taken only for a NAMED port connection. A
  positional connection `ch c1 (P, o)` is golden's ref_obj with the
  parameter as actual (Q q02; the master's n02 `cdirect u6 (A, o[6])`, the
  one copy above golden). Pair Q q01_named / Q q02_positional.
- § portCopyParenName732v (`R11V732_PARENCONN_OFF`): `.i((P))` takes the
  copy as `.i(P)` and the copy is located at the inner name (golden 10:14);
  ours wrote a ref_obj. Pair Q q10_paren / Q q01_named, both equal.
- § portCopyPlainLeaves732v (`R11V732_EXPRLEAF_OFF`, ParamEmit.cpp and
  keptPatCopy732): 723's readers abstention is lifted only when every leaf
  of the pattern is a literal or an enum constant; keptPatCopy732 copies
  only an assignment-pattern operation. A `+` leaf (F f15, Q2 q22): golden
  folds the leaf in its copy; ours wrote the unfolded operation (idnew 9 on
  f15). Back to the base's bytes. Pair Q2 q23_plain / Q2 q22_binop_leaf.
- § portCopyScalarStructPort732v (`R11V732_FLATPORT_OFF`): a scalar struct
  parameter connected to a port whose type is not a struct or union
  (`input logic [15:0] i`): golden a sized constant (16'd258), ours wrote
  the copy (idnew 4). Pair P p06_struct_port / P p01_struct_named.
- § tpAliasCaUnparented732v (`R11V732_TPALIASCA_OFF`, ParamEmit.cpp): when a
  continuous assignment writes WHOLE a module variable of a packed array of
  the type parameter (`T [1:0] tv; assign tv = ...`), golden's struct copy
  at the parameter is unparented and its member references are named
  through the copy (pass 637's shape, aggUnparent637). The master's n04
  item: the `struct_typespec ^type_parameter` golden lacks. Pairs V2 w01 /
  w05 (read only), w01 / w04 (scalar), w01 / w06 (always_comb).
- § tpAliasVecCopyAtTp732v (`R11V732_TPVECCOPY_OFF`): a package logic vector
  typedef through the module's alias is golden's own copy at the type
  parameter, its own range and constants, instanced at the package; ours
  shared pass 620's parentless bare clone (implementer's t04/t22 flags).
  Pair t04_alias_vec_tp / t10_direct_vec_tp; t31 / t35 (bit abstains).
- § tpTypedefAbstains732v (`R11V732_TPTYPEDEF_OFF`): a typedef of the module
  built over the type parameter (`typedef T [1:0] arr_t`) makes the
  see-through add member typespecs to the definition's typedef that neither
  golden nor the base writes (V v06, idnew 4). The law abstains there.
  Pair V v06 / V v01.

## The master's items

Numbers: objects golden / base / patched (default; elaborated), and the
order-free dump distance golden-base -> golden-patched.

1. n01 (1819/1178/1115; 1853/1215/1152; 5021 -> 4993, 5025 -> 4997). Each
   form alone (F grid, 15 forms, with and without a port reader) converts
   except f06 (two dimensions: inner level kept reversed), f10 (alias of a
   package alias: no fire) and f15 (expression leaf: fixed back to base).
   The reader predicate is an abstention narrower than golden. The
   `ref_typespec ^packed_array_typespec` golden 3 / base 12 / ours 2: golden's
   3 are K's (`pk::pkg_alias_t [1:0]`: one at the parameter, two at
   ref_typespec); ours keeps K's 2 as the base does; the base's other 10,
   under A..J's packed_array_typespecs, were wrong objects matching one key
   by chance, removed by the law. The remaining 716 missing keys are
   golden's per-reference typespec copies, other ground.
2. n02 (1157/712/806; 1246/799/906; 3111 -> 2361, 3260 -> 2380). The copy
   above golden is the positional connection of u6: fixed (golden's ref_obj
   `work@dut.A`). Default distance 2296 (implementer) -> 2361: the copy's
   constants matched lines of golden's other copies by chance; the object
   at u6 is golden's now.
3. n04 (1163/1047/1053; 1251/1159/1165; 927 -> 832, 857 -> 764). The struct
   under T that golden lacks: a whole cont_assign to `T [..]` (fixed above).
   Bounds: B grid; dot, dotplus, nested, asc, pkgint, twodim, minus2,
   minus0 convert; sum, prod, paren abstain (golden INT at the whole left
   operand); space, hex, pkgq move the wrap span only.
4. n03 (979/837/951; 1082/943/1057; 1076 -> 195, 1086 -> 205). The
   STRICT_NOTEQUAL on fullname is the module typedefs' vpiTypedefAlias ref
   (golden `ua_t`, ours `work@dut.ua_t`), written the same by the base: not
   this pass. Copies per instance: golden's enum `pr::e_t` and logic `v_t`
   at T; the vector copy is fixed above (one per instance, t22, t37).
5. Overlap. 731: ParamEmit emitParameters head (base 16230-16290; 732 adds
   tpOvrAliasSeeThrough732 before emitParameters at 16171), mintParamOpClones
   (52168), drainShareDefParamTs (56098-56201; 732 appends at its end,
   56340). 728: ParamEmit 958, 33602; ModuleEmit emitContAssigns; ExprEmit;
   UhdmExporter. 730: ParamEmit 28304-29545, 33290, 34661 (732's hunk at
   34959), emitPackage; ExprEmit; ModuleEmit 63123; UhdmExporter. All three
   and 732 append at the end of LawState.h (textual). Grid W (type
   parameter typed value parameters, 731's ground) moves toward golden, no
   object golden lacks.
6. Tnoc: t24 is an abstention where golden does the same as for a module
   alias; the content scan of the gate below checks the row unchanged.
7. Neighbours (passes 167 to 727, tests and tools, 2991 cases, both
   modes), base against the verified binary: moved only v11u196repro TB b02
   (STRICT_NOTEQUAL endcol -> EQUAL, the implementer's mover), four residues
   of v11u620repro H (h09d, h09s, h14s, h15s: CMP_FAIL -> STRICT_EQUAL in
   both modes, § tpOvrAliasSeeThrough732; copied here as cases H/) and two
   of r11u721repro R (r01 CMP_FAIL -> STRICT_EQUAL default, STRICT_NOTEQUAL
   fullname elaborated; r03 nearer, no object golden lacks). No neighbour
   case reads a new object golden lacks.
8. B pairs: the implementer's pairs a09/a10, a11/a14, a18/a19, p04/p09,
   p02/p03, p10/p16, p17/p15, p18/p12, t04/t10, t16/t22, t01/p15, b09/b12,
   b07/b05, b06/b08 differ in more than one property (coverage lists). The
   one-property pairs of this pass are in CLAUSES.
9. Switch-off identity: with R11U732_OFF and R11V732_OFF the binary writes
   the base's bytes on 3335 cases in both modes (pass cases, grids, master
   cells, neighbours, 114 uhdm2rtlil rows found by grep through fence.py);
   with R11V732_OFF alone, the implementer's bytes (3335 cases, both
   modes). Each switch alone, over the 182 cases that moved: every case it
   changes is one where its own law traces; R11V732_FLATPORT_OFF and
   R11V732_TPTYPEDEF_OFF change only their abstention cells (P p01, p05;
   V v06, which then reads the implementer's bytes).

## Surelog bug (record checked)

A positional type override `child #(r_t)` (also `#(pkg::s_t)` with no
alias) keeps the definition's `work@child.T` default and the port variable
gets logic_var elements; the named form gives struct_var. IEEE 1800-2017
23.10.2.1 (positional parameter value assignment). Both modes.

## Gate prediction (before it ran)

uhdm2rtlil struct_alias_array_pattern default and testflags convert to
EQUAL; probe v11u196repro TB b02 converts (§ tpArrBoundScopedHead732); the
new probe cases (the implementer's 55 and these 106) read EQUAL; no other
row of probe, surelog, uhdm2rtlil or svtests moves; regressions=0.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 728, 731,
730 and 733 (one conflict, in src/law/LawState.h: both sides
appended a block; both kept). The landing binary against the head's
binary, default mode and elaborated mode, on the four held-out cells
(`landing/`), the first B pair of every law (26 cells) and the suite
row's source: every run exits 0, both tools accept every cell in both
modes, no cell is further from golden, no key stands above golden
and the base.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/n01_alias_array_param_forms | 5021 to 4993 | 5025 to 4997 |
| landing/n02_port_readers | 3111 to 2361 | 3260 to 2380 |
| landing/n03_type_param_override_by_alias | 1076 to 195, STRICT_NOTEQUAL fullname (was CMP_FAIL) | 1086 to 205, the same |
| landing/n04_dotted_head_bounds | 927 to 832 | 857 to 764 |
| the row (struct_alias_array_pattern) | STRICT_EQUAL, 587 objects (was CMP_FAIL) | STRICT_EQUAL, 584 objects (was CMP_FAIL) |

n01 (eleven forms of the parameter with no child that takes it)
hardly moves: the kept-pattern law fires only where a body-level
port reads the parameter, and golden keeps the pattern whoever
reads it (grid F above): a law narrower than golden, named. Its one
named count: the reference under a packed_array_typespec reads 2
where golden reads 3 and the base 12 (item 1 above: golden's three
belong to the package-alias parameter, of which we keep two as the
base does; the base's other ten were other objects under the same
key). Of the 26 pair cells 16 convert in default mode and 17 in the
elaborated mode, five are equal before and after.

The pass's own 241 cells (tests/ and tools/, both pass directories)
on the landing binary against the verified binary, both modes: all
241 give the verified binary's bytes.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Conversions: uhdm2rtlil
struct_alias_array_pattern in the default mode and with the test's
flags (CMP_NOTEQUAL to CMP_EQUAL); its downstream row goes from
DIVERGENT to IDENTICAL; probe v11u196repro TB/b02 (STRICT_NOTEQUAL
endcol to EQUAL). The 161 new probe cases read EQUAL. Content scan
against the control sweep of the head: content moved in the
converted row (both modes) and in b02, and nowhere else.
