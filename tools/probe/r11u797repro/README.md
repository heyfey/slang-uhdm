# r11u797repro: pass 797, probe census heads 11 and 9

Implementer pass on the v1.96 matrix (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Base: the pushed head 9427fc5a8d plus pass 793 as
verified. "Base" below means the master's landing build of that base. No
independent verifier has run on these laws yet; the master assigns one.

Goldens: Surelog v1.96 `-parse -nobuiltin` (parse view) and `-elabuhdm`
(elaborated view). Every Surelog log of every cell named here is free of
`ERR:` and `SNT:`, and every slang log is free of `error`.

## Step 0: what heads 11 and 9 are

**Head 11** (a `package` golden lists under the design and ours does not).
That label is only the top object uhdm-cmp prints. In all ten cases ours
lists the package in both allPackages and topPackages. The real first
divergences are deeper and split into four causes:

| Shape | Cases | What golden writes that ours does not |
|---|---|---|
| S1 | r10v157repro/v157_p3_fn, r11u304repro TD/t09_tfitems | a typedef inside a package function written WITHOUT a port list is also listed on the package (`p::m_t`, instance the package); locals are typed through it |
| S2 | v11u304repro VT/vt21, vt22; r11u459repro FT/ft05 | an `import q::*` inside a package function body: `import_typespec (q)` on the package, plus copies of the imported items as the importing package's own (`int_var p::z`, `task x::run`) |
| S3 | r11u214dec E/k01_unitclass, v11u403repro VI/vi06, v11u465repro VL/vl24 | a package associative array of class handles: the class_typespec span and parents, and where the index typespec is placed |
| S4 | v11u195repro E/e08, v11u236repro E/e08 | no package divergence any more: a ref_typespec under a folded constant (pass 795's heads 1/4) |

**Head 9** (golden a constant where ours keeps a hier_path). One shape: a
struct localparam whose setters are size casts with a struct-member width
(`'{x: Cfg.XLEN'(1), y: Cfg.XLEN'(2)}`), read whole (`assign b_o = I.y`).
Surelog v1.96 reduces the cast and writes an elaborated cont_assign with
`UINT:2` at the setter's span, typed by the member `y`'s typespec. v1.95 kept
`hier_path I.y`, which is what caStructSetterCastMemberWidthNoFold301
encodes.

## Laws

### § setCastMemberWidthFolds797 (`R11U797_SETCASTWFOLD_OFF`, src/ModuleEmit.cpp, inside caStructParamSetter55)

Golden v1.96 folds the member-width setter cast in every cell of pass 301's
grid. That covers r11u301repro SC and v11u301repro VC, both views: 12 cells
move, every one toward golden, and none still keeps the hier_path. So the
older law's abstention is gone, and this law takes its cell over. With the
law on, caStructSetterCastMemberWidthNoFold301 no longer returns early.
`R11U301_SETCASTW_OFF` keeps its meaning: it gives the bytes it gave before
(the fold), and with this pass's switch set the old law stands as it was.
Pass 301 and its verifier wrote no CLAUSES file, so no older clause line has
to be rewritten. The setCastWidthParenQualFolds301v arm (paren and
package-qualified widths) is unchanged: those widths folded already.

The constant's ref_typespec comes from patMemberReadTs498. With two
instances (c12, vc05), that stamp abstained before this pass; see the next
law. Never is the fold written without golden's ref_typespec: every converted
cell is STRICT_EQUAL.

### § patMemberReadSameDecl797 (`R11U797_SAMEDECLREAD_OFF`, src/ModuleEmit.cpp, stampPatMemberReadTs498)

patMemberReadTs498 types the folded constant of a cont_assign that reads a
struct parameter's member. It keys the reads by the cont_assign's span, and it
drops the key when two reads disagree. For a struct typedef declared in a
module, slang mints one FieldSymbol per instance body. That covers two
instances of a module, an interface instanced twice, and the untaken arm of a
generate-if, which is elaborated in each instance. So one text read twice
"disagreed" with itself, and no instance's constant was typed. Golden types
every instance's constant with the member's typespec. Two reads now agree
when the members are declared at the same place under the same name. A
member of another declaration still disagrees (abstention: t13, where golden
types both with the definition's member).

## Clauses

See `CLAUSES`. Pairs:
- c01_member_width / c02_param_width_ctl: golden folds the member width as it
  folds the parameter width.
- TI t01 / t02: two instances against one.
- TI t05 / t12: a three-iteration generate loop, two instances against one.
- TI t04 / t01: a package typedef, where nothing moves, against a
  module-local one.

Abstentions:
- SC/c06_select_lhs: a select Lhs. Golden's constant has no vpiDecompile;
  the module home declines a select Lhs.
- SW/s05_net_decl_assign: a net declaration assignment. Ours keeps the
  hier_path for a literal setter too (s07), so it is a gap older than this
  pass.
- TI/t13_typeparam_cast: a type parameter.

## Grid and coverage

Cells: pass 301's grid (309 cells), r11u109repro f1/p03_ready, and this
pass's TI, SW and TD cells, in both views. Measured on the frozen binary
against the base:
- Moved: 21 cells in the parse view and 21 in the elaborated view, all toward
  golden. 18 parse cells end STRICT_EQUAL.
- Byte-identical: every other cell, in both views.
- Pass switch off (`R11U797_OFF=1`): identical to the base on all 339 cells
  in both views.
- Objects neither golden nor the base has, by key (kind, name, parent kind):
  0, read by hand. The scorer flags SC/c05 and SW/s03, but the extra key
  there is the cont_assign constant's ref_typespec at golden's own place. The
  other ref_typespec under that key is older than this pass: it sits on the
  overridden parameter, which ours folds and golden keeps as an operation.

Coverage of the fold (the cells where golden folds a member-width setter
cast read whole by a cont_assign): reproduced in every one.

Coverage of the same-declaration agreement (the cells where golden types
several instances' constants): 7 of 8. t09_iface reads STRICT_EQUAL in the
elaborated view only; its parse view keeps an older interface var binding
difference.

Cells left not equal, each with its first other difference (older than this
pass, unchanged by it):

| Cell | Older difference |
|---|---|
| SC/c05 | the overridden struct parameter is an operation in golden |
| SC/c08 | interface home, vpiDecompile |
| VC/vc02 | a nested member's tagged_pattern |
| VC/vc07 | the imported localparam's pattern |
| TI/t06 | INT against UINT on the override value |
| TI/t09 | parse view: the interface var's vpiActual |

## S1, S2, S3 (named, not implemented)

**S1** is more than one rule. The grid is tools/probe/r11u797repro/cases/TD,
d01-d16. Golden lists a subroutine-body typedef on its container in these
cells:
- only for a FUNCTION written without a port list (d01, d05, d13, d14, d15:
  package; d06: module, named `m_t`; d09: interface);
- not for a task (d03), an empty port list (d02, d07), an ANSI list (d16), a
  class method (d10) or a nested named block (d11);
- with two such functions, the last writer is listed (d12);
- a program lists the typedef of any subroutine, ports or not (d08, and
  r11u304repro TD/t38). This is a second producer arm.

In the paren-less cells, ours also types the local `m_t v` as a `ref_var`
with an `unsupported_typespec`, where golden has a `bit_var` typed through an
alias copy of the hoisted typedef. That is a third difference.

Open probe cases in this shape: v157_p3_fn and t09_tfitems, plus TD/t38 for
the program arm.

**S2** (an import inside a package function body) stands beside
blockImportOnModule670 and the import listings of passes 783 and 787. It is
left to that ground. Cases: vt21, vt22, ft05.

**S3** (associative arrays of class handles: class_typespec span and
parents) is left. Cases: k01_unitclass, vi06, vl24.

## Probe and suite stages

One gate on the final binary, with the stages probe, surelog, uhdm2rtlil and
svtests. It exited 0.

| Stage | Result |
|---|---|
| probe | `regressions=0 conversions=24 changes=0 only-fresh=110 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

The 24 probe conversions are the 15 of the base (pass 793's movers) and this
pass's 9: r11u109repro f1/p03_ready; r11u301repro SC c01, c04, c07, c09, c10,
c12; v11u301repro VC vc04, vc05. They are exactly as predicted. The 110
fresh rows are pass 793's 96 and this pass's 14, all EQUAL.

Content scan against the landing sweep of the base: 23 rows moved. They are
the 9 conversions and the 14 fresh cases. No suite row and no open probe row
moved.
