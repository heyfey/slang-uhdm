# Pass 806, verifier (v11u806repro)

Verdict: ACCEPT-WITH-FIX for the four laws, with seven fixes of the
verifier (one of them a crash):

| Law | Verdict | What the verifier changed |
|---|---|---|
| § packedCaPatternKeepsTags806 | ACCEPT-WITH-FIX | § patKeyFormAbstains806v: abstain on a key that is not an integer literal and on a nested pattern value |
| § keptTagCloneChainName806 | ACCEPT-WITH-FIX | § keptTagChainNameDeep806v (a cast's ref_typespec, a select inside a hier_path), § keptTagHierPathParent806v (the select's index parent) |
| § defparamIsOverride806 | ACCEPT-WITH-FIX | crash on `defparam u.W = 'd6` fixed; § dpValueFormAbstains806v (the size table replaced, the value abstains with the size), § dpChainSize806v, § dpWriterAbove806v, § dpTwiceAbstains806v |
| § explicitImportShadowsWildcard806 | ACCEPT | none |

Base: the pushed head cf6602bd5b (pins slang v12.3, Surelog and UHDM
v2.3), the implementer's patch moved onto it by the master. Both modes
are the cell runner's (Surelog `-parse` / `-parse -elabuhdm`, ours
without / with `--elabuhdm`). Judged by the strict comparator of the
v2.3 matrix and by the object list (idlist23: kind, name, line, parent
kind) of golden, the base and the patched database.

## 1. Reproduction (the rebased binary, the implementer's md5)

The moved patch's build has the implementer's md5 (the base adds no
exporter code). On it, both modes:

| | cells | equal before | equal after |
|---|---|---|---|
| tests/probe/r11u806repro (P, D, X) | 55 | 7 | 55 |
| tools/probe/r11u806repro residues | 11 | 0 | 0 |
| the three targets | 3 | 0 | 3 |

With `R11U806_OFF=1` every one of these cells, the verifier's 116 cells
and the master's y01 to y03 give the base's bytes in both modes; on the
311 cells of passes 451 and 487 and their verifiers (tests and tools)
too (310 byte-identical, v11u487 VN vn05 is rejected by slang in both
binaries). Each switch alone turns back its own target only:

| switch | PatternPackedNonConst | DefParamLocalparam | ExplicitImportPrecedence |
|---|---|---|---|
| R11U806_PACKEDPATTAGS_OFF | CMP_FAIL | equal | equal |
| R11U806_TAGCLONENAME_OFF | STRICT_NOTEQUAL fullname | equal | equal |
| R11U806_DPOVERRIDE_OFF | equal | CMP_FAIL | equal |
| R11U806_XIMPSHADOW_OFF | equal | equal | CMP_FAIL |

## 2. What broke on the rebased binary

| Cell (verifier's grid) | What the implementer's binary did | Golden |
|---|---|---|
| D e07 `defparam u.W = 'd6;` | **segmentation fault** in both modes (`size.intValue()` on the missing size token of an unsized based literal) | S an INT:6 of size 32 |
| D e16 defparam written in a sibling's module | S followed the defparam (UINT 6, size 64): right-to-wrong, the base wrote golden's 2 | the defparam is ignored, W and S stay 2 |
| v11u487 VD vd20 two defparams of one name | B = 7 (slang's first defparam 6 plus 1), neither golden's 8 nor the base's 5 | the last defparam wins, B = 8 |
| D e21 `Z = 8'd6`, e22 `Z = 'h6`, e26 `Z = 3 * 2`, e27 `Z = -(3)`, E f02 `Z = P * 2`, f07 `Z = -P`, f10, d15, d17 | the new value with the base's form (UINT, size 32 or 64, a param_assign of its own), an object neither golden nor the base has | INT or HEX shared with the cont_assign, or another size |
| D e09 `2 + 4`, E f12 `3 - 9`, d16 `i + 4` | the new value with the base's size 32 (f12: slang's 32-bit wrap) | UINT size 64 (f12: the 64-bit wrap) |
| D e04 `S = W; T = S;`, E f04, f05 | T kept 32 while S took the new size | T the same size as S |
| A a09 key `K:` | an integer_typespec under a ref_typespec on the tag, a key neither golden nor the base has | a nameless tag, string_typespec `K` |
| A a10 key `-1:` | a ref_typespec and an integer_typespec on the tag | a nameless tag with no typespec |
| A a17, B b11 a nested pattern value | the inner pattern flattened, its selects named `work@dut.1.a` | the inner tags kept, `work@dut.1.0.a` |
| A a16, B b06 a cast value | the cast's ref_typespec `work@dut` | `work@dut.7` (derived) |
| A a18, B b07 a hier_path value `s.f[2]` | the select `work@dut.s.f[2].f`; in the elaborated view its index constant without a parent (the base had it parented: a cell further from golden) | `work@dut.7.s.f[2].f`, index parented at the select |

## 3. The verifier's fixes (switched, `R11V806_OFF=1` drops them all)

- crash (no switch: the check comes before `intValue()`; on every
  other input the bytes are the implementer's): the size table reads a
  sized literal's width only when the size token is an integer literal.
- § patKeyFormAbstains806v (R11V806_KEYFORM_OFF, ModuleEmit): the law
  abstains (the base's bytes) unless every index key is an integer
  literal and no value is itself a pattern.
- § keptTagChainNameDeep806v (R11V806_TAGCHAINDEEP_OFF, ModuleEmit):
  the naming walk also renames the ref_typespec of an operation (a
  cast) and enters a hier_path's selects (not its head reference, which
  golden names nothing).
- § keptTagHierPathParent806v (R11V806_HPPARENT_OFF, ModuleEmit): on
  the tags this pass keeps, the index of a select inside a hier_path is
  parented at the select.
- § dpValueFormAbstains806v (R11V806_DPFORM_OFF, ParamEmit): the size
  of a bare copy comes from a table of measured forms, and where the
  table has no row NEITHER the value nor the size moves (the base's
  bytes). Rows: an unsized decimal 64; a sized literal its width; a
  direct `+` or `*` of unsized decimals and names 64; `-6` the base's
  size; a name of an untyped, not overridden parameter of the writing
  scope, by its initializer: an unsized decimal the base's 32, a `+` of
  unsized decimals and unsized-literal names 64, a name of the same
  kind recursively. Everything else abstains whole: `'d6`, a subtraction,
  sized operands, a negated name, a name initialised by `*`, by a sized
  or based literal, by a negation, an overridden parameter.
- § dpChainSize806v (R11V806_DPCHAIN_OFF, ParamEmit): a bare copy of a
  bare copy takes the same size.
- § dpWriterAbove806v (R11V806_DPWRITER_OFF, ParamEmit): the law
  applies only to a defparam written in the module of an ancestor of
  the instance.
- § dpTwiceAbstains806v (R11V806_DPTWICE_OFF, ParamEmit): the law
  abstains when the writing module holds another defparam assignment of
  the same name.

Switch identity on the verified binary (182 cells: the implementer's 69,
the verifier's 110, y01 to y03, both modes): `R11U806_OFF=1
R11V806_OFF=1` = the base's bytes on 182 of 182; `R11V806_OFF=1` = the
implementer's bytes on 181 of 182 (D e07, where the implementer's
binary crashes); each verifier switch alone moves only its own cells
(KEYFORM a09 a10 a17 b11; TAGCHAINDEEP a16 a18 b06 b07; HPPARENT a18
b07; DPCHAIN e04 f04 f05; DPFORM e07 e09 e21 e22 e26 e27 f02 f07 to f12
d15 d16 d17; DPWRITER e16; DPTWICE v11u487 vd20).

## 4. The attack grid (110 cells, both modes, verified binary)

Axes: the target (reg, wire, signed, a typedef'd 2-D array, packed 3-D,
an enum through a cast, a struct member as the left side, an internal
variable, an interface, a generate-if block), the key (literal, a
parameter, a negative key, a type key, `default` first with one and two
keys after it, two keys before a constant default), the value (x, z,
`'x`, unsized 3, a sized signed, a cast, a nested pattern, a hier_path
member select, a select with a reference index, a part select, an
indexed part select, depth-3 operations, a concatenation, a system
call, a two-argument function, a conditional, a parameter inside an
operation), instances (two instances with different actuals, a value
constant in one instance only); for defparams the dependent (localparam,
parameter, ranged, chain, a range use, a generate-if condition, a port
width, a grandchild's actual, a typed W), the value (unsized, `'d6`,
negative, `2 + 4`, `(6)`, `4'hA`, `3'b110`, a real, names of every
initializer form above), the path (two levels, generate-if, generate-for,
an instance array, a sibling, an absolute path), an actual for another
parameter, three instances; for imports two wildcards and one explicit,
an explicit import twice, import then export, `export *::*`, a chain of
three packages, a typedef, a function and an enum member as the name, a
package localparam, an interface, a program, `$unit`, a package body,
header against body, two instances.

| Group | cells | equal on the base | equal on verified | pn SAME (law abstains) |
|---|---|---|---|---|
| A patterns | 32 | 1 (a07) | 25 | 8 |
| B names | 14 | 0 | 12 | 2 |
| D defparams | 30 | 0 | 20 | 7 |
| E defparam forms | 16 | 0 | 8 | 8 |
| X imports | 18 | 1 (z08) | 9 | 3 |

(and d16, the implementer's residue, converts: copied to
tests/probe/v11u806repro/cases/D/d16_genvar_value.)

Every cell exits 0 in both binaries and both modes; uhdm-dump and both
comparators exit normally. Object list, verified against golden and the
base (every cell, both modes): no key above both golden's and the base's
count (idnew 0). Two cells read more golden keys missing than the base,
both by a shared key, not by a lost object: X z10 (elab: `ref_typespec
^constant` 14 / 14 / 12: the two the law removes belong to the dropped
pa::N clone's constants golden lacks; golden's other two belong to the
interface's unfolded `N + M`, which the base folds) and the master's y03
(below).

Residues of the grid (tools/probe/v11u806repro): a04 an enum target
through a cast (§ castPatternUnderCastOp639's), a13 a type key, a19 an
interface's cont_assign (the law does not fire there; the base's name
difference stays), a20 a generate-if block (like p12), b10 an unpacked
target with an operation value (680's ground, base-owned), a09 a10 a17
b11 (abstained, above); D e03 a ranged dependent (the base's typespec
difference stays, the value is golden's), e12 a real, e15 an instance
array, e19 a grandchild's actual (S is golden's, the grandchild's Q
keeps the base's pre-defparam 2 where golden has 6), e07 e16 e21 e22
e26 e27 and E f02 f07 f09 to f12 f15 f17 (abstained whole); X z03 z04
z05 z12 z13 z16 (a module that imports by wildcard a package whose own
explicit import shadowed a wildcard name: the package's listing is
golden's, the module still lists the shadowed clone, as the base does),
z06 z07 (a typedef and a function under the clashing name: the law
reads parameters only, the base's bytes), z10 an interface (toward
golden, the fold of `N + M` stays).

## 5. The master's items

1. The merge: section 1.
2. § packedCaPatternKeepsTags806. Target forms: logic, bit, reg, wire,
   signed, a typedef of a vector, packed 2-D (typedef too) and 3-D
   convert; a packed struct and union are flattened (p15); a struct
   member as the left side is flattened by golden (a07 equal on both);
   an output port and an internal variable convert; `wire [7:0] w =
   '{...}` stays p11. Keys: index literals convert (also `default`
   first, last, alone, absent, with two keys before or after it); a
   parameter key and an operation key abstain (golden's tag is nameless,
   a09, a10); a type key abstains (a13); a repeated or out-of-range key
   is rejected by slang. Values: constants, x, z, nets, selects,
   operations, calls, casts, concatenations, conditionals convert; a
   parameter or enum name abstains (p19, p22); a parameter inside an
   operation converts (a22: golden keeps the reference); a nested
   pattern abstains (a17). Place: a module, two instances with
   different actuals (a28) and a value constant in one instance only
   (a21: that instance folds, the other keeps the tags, as golden)
   convert; an interface (a19) and a generate block (a20, p12, p13) are
   other sites. The resize of a constant `default:` standing first to
   size 1: unsized `0` keeps 0, `'1` becomes UINT 1, `3` (a23) size 1
   value 3, `2'sb01` (a24) size 1 value and decompile kept, `1'bz`,
   `'x` (a15, a27) size 1; with two keys after it (a25) it still
   resizes; standing after two keys it keeps its written size (a11).
   On an unpacked target the resize is § unpackedCaPatternKeepsTags680's
   32 (the 806 resize reads only the tags 806 keeps).
3. § keptTagCloneChainName806. Under a named tag golden derives every
   name from the chain: a ref_obj and a bit_select (p01, p06), a
   select whose index is a part select of another net (b01, equal),
   a part select and an indexed part select (b02, b03: their bounds
   are constants, no name), an operation's operands at depth 3 (b04), a
   concatenation (b05), a system call and a two-argument function call
   (b08, b09), a conditional (b12), a cast's ref_typespec (b06, a16:
   golden `work@dut.7`, ours stored `work@dut`: fixed), a hier_path's
   select (b07, a18: golden `work@dut.7.s.f[2].f`, ours stored
   `work@dut.s.f[2].f`: fixed; the head reference `s` has no full name
   in golden and keeps none), a nested tag (b11: golden
   `work@dut.1.2.a`, abstained), a parameter reference inside an
   operation (a22: golden `work@dut.7.P`, equal).
   The tag's own name: an integer literal key names it (`7`); a
   parameter key and a negative key leave it nameless (golden); a type
   key is not this law's. Read under `--parent 1` the renamed objects
   match golden's on every equal cell.
4. § defparamIsOverride806, the size table row by row (golden's size of
   the bare copy; the implementer's binary; verified):

   | value form | golden | implementer | verified |
   |---|---|---|---|
   | `6` | UINT 64 | 64 | 64 |
   | `(6)` | UINT 64 | 64 | 64 |
   | `8'd6`, `4'hA`, `3'b110` | the width | the width | the width |
   | `'d6` | INT:6 32, shared with the cont_assign | crash | abstains whole |
   | `-6` | INT -6, the base's size | value only | value only (equal) |
   | `2 + 4`, `2 * 3` | UINT 64 | value, size 32 | 64 |
   | `9 - 3`, `3 - 9` | UINT 64, 64-bit wrap | value, size 32 | abstains whole |
   | `8'd2 + 8'd4` | UINT 8 | value, size 32 | abstains whole |
   | `-P` | another form | value, size 32 | abstains whole |
   | name, init `6` | UINT 32 | 32 | 32 |
   | name, init `P + 1`, `3 + 2`, `P + 2` | UINT 64 | 64 | 64 |
   | name, init `3 * 2`, `P * 2` | INT:6 32, shared | 64 (wrong) | abstains whole |
   | name, init `8'd6`, `'h6`, `-(3)`, `-P`, `Q + 1` (Q sized) | INT / HEX, another size | value only | abstains whole |
   | name of a name, init `6` | UINT 32 | value only (32) | 32 |
   | overridden parameter (d15) | UINT 64 | value only | abstains whole |
   | genvar `i + 4` (d16) | UINT 64 | value only | 64 (converts) |
   | sized parameter (d17) | INT:3 size 8, shared | value only | abstains whole |

   The dependent: a localparam, a parameter, a typed one, an operation,
   a chain (fixed), a range use, a generate-if condition, a port width
   convert; a ranged dependent keeps the base's typespec difference;
   a grandchild's actual keeps the base's value (e19, a residue). The
   path: one level, two levels, absolute, generate-if, generate-for
   convert; an instance array (e15) moves toward; a sibling (e16) and
   upward are not applied by golden (fixed: abstains). An actual for the
   same parameter (d04, y02 u2) keeps the old order; an actual for
   another parameter (e17) converts. Two defparams on one parameter
   (vd20): fixed (abstains). A defparam on the child's localparam is
   rejected by slang. A top module's own parameter (vd09) keeps the old
   value. The abstentions d15 to d17 now keep the base's bytes whole
   (master's question: yes, the implementer's pair new value / old size
   is an object golden lacks).
5. § explicitImportShadowsWildcard806: the law reads parameters only
   (a typedef z06 and a function z07 under the clashing name are the
   base's bytes and stay open; an enum member z08 equal on both; a
   package localparam z09 converts). Places: module header and body,
   a package body, a program (z11), `$unit` (x11, x12), an interface
   (z10, toward), two instances (z18). Items: wildcard then explicit,
   explicit then wildcard, two wildcards and one explicit (z01), the
   same explicit import twice (z02), header wildcard with a body
   explicit (z17), two explicit names (z15): all equal. `export pkg::N`
   after or before the import (x14, z16, z03), `export *::*` (z04) and a
   chain of three (z05): the exporting package's listing is golden's;
   the module importing it by wildcard keeps the base's shadowed clone
   (open, the base's). "Only the last explicit occurrence stays": the
   kept clone stands at the last explicit item (x13: pc lists M, N, R;
   z02 two explicit items of one name; z16 an export before the import),
   and the strict comparator reads the parameter and param_assign order
   equal on every equal cell. The pairs: x02 against x01 (order), z02
   (two explicit), x14 and z16 (export item against import item).
6. Neighbours: tools/probe of passes 487, 489, 499, 538, 755, 680, 512,
   639, 92, 451, 471, 261, 581 and their verifiers, and every
   tools/probe case whose source holds a `defparam`, a keyed pattern in
   an `assign`, or an explicit import beside a wildcard import (grep
   `^\s*defparam\b`; `assign\s+[^;]*'\{[^;}]*(default|\w+)\s*:`;
   `import \w+::\*` with `import \w+::\w+`): 1105 cells, both modes,
   one out directory per case directory (the tests/probe cells are the
   gate's and the content scan's). No equal cell leaves equal. Moved
   cells: see the neighbour table below.
7. Rows: the gate's surelog, uhdm2rtlil and sv-tests stages and the
   content scan read every row (section 7).
8. The master's cells, both modes, golden / base / verified:
   - y01: STRICT_NOTEQUAL on verified (CMP_FAIL on the base; dump lines
     against golden 847 to 231 default, 1421 to 589 elaborated). The one
     remaining field is the net declaration assignment `wire [7:0] w =
     '{default: a[0]}` (p11's residue: golden no full name on the
     select, ours `work@y01.a`, the base the same). No key above golden's
     and the base's count.
   - y02: CMP_FAIL (46 to 8 dump lines). u1 (`defparam u1.W = 4`): S 4
     size 64, T 7, U 4, R 8 = golden; u3 (`#(.V(1))` and `defparam u3.W
     = X`): S 9, T 10, U 9, R 18 = golden; t1 (`defparam t1.V = 8'd11`):
     T 13 = golden's value. Left, all the base's: T = W + V is size 64
     in ours where golden writes 32, also in u0 with no defparam at all;
     u2 (`#(.W(7))` and `defparam u2.W = 5`): golden's W is 5 and its
     dependents follow the actual 7, its cont_assign 38, ours 28 in both.
   - y03: CMP_FAIL (906 to 386 dump lines). Packages pc and the modules
     s1, s2, s3 list golden's parameters; s4 (wildcard import of pc)
     keeps the base's extra pa::N clone. No key above golden's and the
     base's count; one key reads fewer than both (int_typespec of pb::N
     under a ref_typespec 22 / 22 / 18): the four copies belong to the
     s3 clone of pb::N golden drops (s3 has no pb::N in golden); golden's
     22 include copies at places the base fills with the wrong clone.

## 6. Neighbour table (1105 tools/probe cells, both modes, base / verified)

No cell equal on the base leaves equal (104 default, 120 elaborated);
1063 cells give the base's bytes; 14 cells are rejected by slang in
both binaries (multi-file and rejection cells), 2 read SURELOG_FAIL
(r11u92 grid n9_strnonansi_prog, v11u512 VE ve19_param_bound: not
evidence).
28 cells move, every one with fewer dump lines against golden than the
base (gn < gp) and no key above both golden's and the base's count:

| cell | default (base -> verified, dump lines golden/verified, golden/base) | elaborated |
|---|---|---|
| r11u19 grid p10_mod_packedvec_defnonconst | CMP_FAIL -> EQUAL 10/38 | CMP_FAIL -> EQUAL 48/88 |
| r11u487 DD dd28 | open 32/40 (B golden's 7) | open 54/62 |
| v11u114 grid set1 h02 | CMP_FAIL -> EQUAL | CMP_FAIL -> EQUAL |
| v11u186 W x05 | open 30/131 | open 30/131 |
| v11u219 U u02_two_pkgs_same_name | open 70/167 | open 70/167 |
| v11u243 B b08_twopkgs | open 91/146 | open 117/172 |
| v11u252 VU vu04_wild_and_explicit | open 227/508 | open 227/508 |
| v11u302 VG vg05_export_chain | open 641/864 | open 752/971 |
| v11u423 VC vc11 | open 707/945 | open 682/908 |
| v11u453 VX vx09, vx11 | open 40/120, 104/208 | the same |
| v11u467 VU vu07 | open 690/1672 | open 690/1672 |
| v11u487 VD vd03, vd11, vd13, vd21 | CMP_FAIL -> EQUAL | CMP_FAIL -> EQUAL |
| v11u487 VD vd04 | CMP_FAIL -> STRICT_NOTEQUAL file | the same |
| v11u487 VD vd08 | open 12/16 | open 16/20 |
| v11u521 PA p01_defparam, p19_defparam_and_inst | open 13/17 (L golden's) | open 39/43, 65/69 |
| v11u670 landing b05_block_import_beside_module_import | CMP_FAIL -> EQUAL | CMP_FAIL -> EQUAL |
| v11u680 X3 f27_idx_expr | STRICT_NOTEQUAL fullname -> EQUAL | the same |
| v11u736 I i07 | CMP_FAIL -> EQUAL | CMP_FAIL -> EQUAL |
| v11u736 I i10 | open 603/776 | open 629/798 |
| v11u739 ui export, landing y03 | open 205/456, 5726/5826 | open 251/512, 5858/5970 |
| v11u744 H hb05_q_param | open 161/271 | open 245/331 |
| v11u796 I i14_export_one | open 734/1002 | open 734/1002 |

Per object (reached keys of golden the verified binary lacks and the
base has, and keys above golden's and the base's count): 0 above in
every cell. Keys below both on the import cells come from a key shared
by the dropped clone and by an object golden has elsewhere (v11u736 I
i10: `parameter C ^param_assign` 4 / 5 / 3, the base's duplicated
module listing of C stays); on v11u114 set1 h02 and v11u736 I i07,
which read EQUAL under both comparators, the key list differs from
golden's in weak references the comparators ignore, so this count is
not evidence on these cells; their dump lines and verdicts are. v11u487
VD vd20 (two defparams of one name) moved on the implementer's binary
to a value neither golden nor the base has and gives the base's bytes
on the verified one (§ dpTwiceAbstains806v).

## 7. Gate and content scan

Prediction (written before the gate): probe regressions=0; conversions
the implementer's 60 (58 of them re-read here on the verified binary in
both modes, all EQUAL; the two dec cases are import cases no fix of the
verifier touches) and possibly more open probe rows with a defparam, a
keyed pattern or an explicit import; changes 2 (v11u261 VC
vc18_export_qual, v11u581 S s36impW, re-read STRICT_NOTEQUAL); fresh
130 (the implementer's 55 and the verifier's 75), all EQUAL. surelog:
regressions=0, conversions 6 (the three targets in both modes).
uhdm2rtlil and svtests: regressions=0, no conversion expected; the
content scan shows lrm_package_export moving toward golden.

Gate (probe surelog uhdm2rtlil svtests, the frozen verified binary;
exit 0):

    probe:      regressions=0 conversions=60 changes=2 only-fresh=130 only-committed=0
    surelog:    regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

As predicted: the 60 conversions and 2 changes are the implementer's
gate's, row for row; the 130 fresh cases (55 of the implementer, 75 of
the verifier) read EQUAL; the surelog conversions are the three targets
in both modes.

Content scan (against the control sweep of the base): 233 rows moved,
the implementer's 158 row for row plus the verifier's 75 fresh cases.
Of the 103 rows that move outside the fresh cases, 95 probe rows read
STRICT_EQUAL against the implementer's gate's databases and 8 (the
three targets in both modes, lrm_package_export in both modes) are
byte-identical to them. So the verifier's fixes move no gated row away
from the implementer's content; the 35 open probe rows the implementer
measured toward golden stand as measured. Two RAW_STRICT_EQUAL rows
(r11u123canon t07_nested_struct_dag16, sv-tests tnoc) read the same in
the implementer's scan: the base's, not this pass's.

lrm_package_export (uhdm2rtlil, open, both modes), object keys
golden / base / verified: 505 / 575 / 520 objects, key distance to
golden 100 on the base and 53 on verified, no key above golden's and
the base's count. The moves: top_pkg's parameter K and its param_assign
2 / 4 / 2 (golden's), the ranges and constants of nib_t's copies 57 /
66 / 57 and 52 / 61 / 52 (golden's), the rest toward golden. One key
reads fewer than both: `logic_typespec nib_t ^ref_typespec` 40 / 29 /
25. These are the copies under the dropped second K's ref_typespecs.
Golden's 40 stand at places the base fills with `^parameter K` copies
(2 / 16 / 11): a shared key, not a lost object.

## Residues ranked

1. Defparam values outside the measured forms abstain whole (the base's
   pre-defparam dependents): a based unsized literal, a subtraction,
   sized operands, a negated name, names initialised by `*`, sized,
   based or negated literals, an overridden parameter, a sized
   parameter. Golden writes INT or HEX constants shared with the
   cont_assign there; a law of its own.
2. A module importing by wildcard a package whose explicit import
   shadowed a wildcard name (z03 to z05, z16, y03 s4) keeps the shadowed
   clone (the base's).
3. Keyed patterns with a name or operation key, a nested pattern, an
   interface or generate scope, a type key (abstained or other sites).
4. A grandchild's actual of a defparam'd dependent (e19), an instance
   array (e15), the size of `W + V` (y02, the base's).

No Surelog bug found: every golden reading above is LRM-consistent
(23.10 for defparams, 26.3 for import shadowing) or a representation
choice. A note on vd20: with two defparams of one parameter in one
module golden takes the last one's value and slang the first one's;
the verifier did not settle which the LRM requires; not a target, not
filed.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 804 and 805 (four
more commits than the head it was verified on; src/ParamEmit.cpp merged
without conflict, the applied change equal to the verifier's line for
line); the tree's build is the landing binary. Base binary: that head's
build.

- The pass's own 177 cells (the 130 gate cases of both directories and the
  47 residue cells), each in four views (parse and elaborated, with and
  without `--single-unit`): the 130 gate cases and one residue cell
  STRICT_EQUAL in every view (121 from not equal). 132 or 133 cells per
  view stand nearer to golden by dump lines and the others keep the
  base's bytes. One gate case, P p08_dflt_ref, reads STRICT_EQUAL in the
  elaborated view with 46 differing dump lines where the base, not equal,
  had 45: the lines are those both comparators excuse.
- 148 held-out cells of earlier landings and of this one, parse and
  elaborated view: 145 keep the base's bytes. `landing/z01` (keyed
  patterns onto packed vectors and a packed array in a child instanced
  twice, an all-constant pattern, a net declaration) moves from not equal
  to STRICT_NOTEQUAL (the net declaration's name is left), 847 to 231
  differing dump lines in the parse view. `landing/z02` (defparams from
  the parent and the top beside instantiation actuals) moves from 46 to 8.
  `landing/z03` (wildcard and explicit imports in both orders, a package
  that imports both and exports the name) moves from 906 to 386. Two
  older held-out cells have no golden in the elaborated view (Surelog v2.3
  dies of a segmentation fault on them).
- By object keys (kind, name, line, parent kind), over all cells and
  views: no key above golden's and the base's count, no reached object
  beyond golden that the base lacks. Two cells hold a key less often than
  golden where the base's count equalled golden's:
  - `landing/z03`: `int_typespec` at 6:13 under a ref_typespec (the type of
    `pb::N`), 22 / 22 / 18 (golden / base / landing). The base reached 22
    with the copies of clones golden does not list. By scope in the dump:
    module instances 18 / 26 / 21, packages 11 / 17 / 11, the design's
    list 24 / 30 / 23. The objects beyond golden fall from 131 to 53.
  - X z10_interface, elaborated view: `ref_typespec` under a constant,
    14 / 14 / 12, as the verifier names it above.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=60 changes=2 only-fresh=130 only-committed=0
    surelog     regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: DefParamLocalparam, ExplicitImportPrecedence and
PatternPackedNonConst, default and testflags, and 60 probe cases of
earlier passes. The two changes are probe cases that pass the structural
comparison now and keep a strict difference (v11u261repro VC
vc18_export_qual, v11u581repro S s36impW). The 130 fresh probe cases read
EQUAL.

Content scan against the head's control sweep: content moved in 233 pairs.
130 are the fresh cases, 6 the converted suite rows, 2 the open row
uhdm2rtlil lrm_package_export (toward golden, as measured above), 62 the
gate's probe movers, and 37 open probe cases whose verdict stays. Those 37,
measured against golden in the parse and the elaborated view:

- 33 stand nearer to golden by dump lines and 4 keep their distance (the
  bytes moved in fields the dump does not print). None stands further.
- The landing adds no dump line and no object key to any of them: it only
  removes clones.
- Four hold a key of golden's less often than the base. In each the
  removed objects are those of a clone golden does not list, and the
  distance to golden by object keys falls:
  - v11u423repro VC vc07 and v11u408repro VU vu08: the base wrote the
    imported parameter twice per scope (golden once). The second clone's
    typespec copies carried 6 of the 19 ranges of `f_t` (golden 27, on
    copies ours writes without a range). Key distance 62 to 59 and 58 to
    55.
  - v11u469repro VT vt06: `logic_typespec t` under a ref_typespec, 4
    fewer. Key distance 174 to 72.
  - v11u467repro VU vu10: `int_typespec` under a ref_typespec, 1 fewer.
    Key distance 133 to 87.
