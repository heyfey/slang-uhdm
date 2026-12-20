# Pass 748 (implementer, round five): wide size casts in package concatenations, element overrides of struct-array parameters, the importer's copies of such arrays, overrides by kept concatenations, the importer's member reads in indexed part selects

Base 5212f4a54.  Target row (uhdm2rtlil suite):
`genvar_param_slice_by_struct_array_member`.  Round one took cause 1 of the
brief; the master sent the pass back because no row converted and, on the
master's cells w01, w02, w03 (here cases/W), the laws left reached keys above
golden's count and took some of golden's objects away.  Round two states
golden's rule for the shared member constants on one-property pairs, makes
the element laws abstain where no law writes that rule, and takes the next
two causes of the row.  No independent verifier has run yet (the campaign's
verify-pass follows).

## Row

Key distance = golden's reached objects ours lacks / ours beyond golden
(idlist keys, collection on).

| mode | base | round one | round two | key distance go/oo (base, round one, round two) | converts |
|---|---|---|---|---|---|
| default (`-parse`, `--single-unit`) | CMP_NOTEQUAL | CMP_NOTEQUAL | CMP_NOTEQUAL | 541/26, 393/20, 441/13 | no |
| test flags (`-nobuiltin`, cell) | CMP_FAIL | CMP_FAIL | CMP_FAIL | 541/26, 393/20, 441/13 | no |
| elaborated (`-elabuhdm`, cell) | CMP_FAIL | CMP_FAIL | CMP_FAIL | 562/25, 400/21, 445/11 | no |

Round three: the row reads as round two in every mode (CMP_NOTEQUAL /
CMP_FAIL, 441/13 and 445/11).  The row's child `_part` reads `Info.size`
in its port ranges, which § sharedMemberAbstain748 still abstains on; with
the abstention switched off the row reaches 383/17 (383/15 elaborated) but
four member constants (24:36, 24:49, 25:36, 25:49 under tagged_pattern)
stand above golden's count and the range constants of 19:20/19:24 are lost,
so the round stays at round two's numbers.  The next cause is named:
the member read in a port range (minimal M/m02_portrange; golden moves the
member constant to the range operation with an unnamed reference) and the
reader's port high-conn `data_o[PartInfo[k].offset*8 +: ...]`, whose
operands golden evaluates into operations holding the moved constants
(refs named `<inst>.data_o.data_o`; the ips width constant 64:48-64:64
INT:32 size 64, ours 64:48-64:66 UINT:32 size 32).

## Round five: the row's chain (base bac43872a)

Round four applied on the head bac43872a (passes 740, 744, 745, 746, 747,
749 landed since 5212f4a54) by the master's three-way merge.  On the head,
R11U748_OFF=1 gives the head's bytes on all cells in both modes and every
cell of round four reads as it did on 5212f4a54 (no merge finding).  The
row on the head reads as on the old base: pristine CMP_FAIL 541/26
(elaborated 562/25), round four CMP_FAIL 441/13 (445/11), first divergence
of uhdm-cmp the package's wide concatenation (pristine) and the reader
`u_otp`'s kept pattern operation 23:50 (round four), held back by
§ sharedMemberAbstain748 (the reader reads the array in its port
connections' part selects).

Chain, cause by cause (strict walk order, default and elaborated alike):

| # | object | golden | before | law |
|---|---|---|---|---|
| 4b | the reader's port connection `data_o[PartInfo[k].offset*8 +: PartInfo[k].size*8]` (63, 64) | base and width reduced to 64-bit INT constants at the leftmost operand's span, no parent; the reader's member constants moved into copies of the two operations parented at the second select of the connection, references named `<u_part>.data_o.data_o` | the operations (non-generate) or UINT/32 width (generate); constants under their tagged_patterns | § readerIpsMemberMove748 |
| 4c | the width constant 64:48 | INT:32 size 64, 64:48-64:64 | UINT:32 size 32, 64:48-64:66 | § readerIpsMemberMove748 (the same reduction) |
| 4d | the reader's own `assign data_o[...] = data_i[...]` in gen_unbuffered (56) | the base's bytes: no constant moves, nothing reduced | equal | none (the abstention counts the read, § sharedMemberAbstain748) |
| 4e | the child copy's member constants 24:36, 24:49, 25:36, 25:49 under `u_part`'s Info (read in `.DataDefault(RndCnstPartInvDefault[PartInfo[k].offset*8 +: ...])`) | typed by references named by the instance onto copies of the member typespecs | untyped | § overrideMemberCopy748 |
| X | hier_paths of `PartInfo[k].m` in the generate condition (55, 57), the assignment's left side and the widths (56, 63, 64) | span of `PartInfo` only | the whole path | § constExprHierPathSpan748 |
| X2 | the references inside those hier_paths in the definition listing (56, 55, 57) | `<gen_unbuffered>.data_i.k`, `.data_i.offset`, `.data_o.size`, `<gen_partitions>.variant` | the block's name without the select, or none | § genDefSelRefName748 |

Row after round five (final5.bin): STRICT_EQUAL in the default view (2135
objects) and the elaborated view (2102), uhdm-cmp equal in both; key
distance 347/13 (elaborated 347/11).  At `--parent 1` and `--parent 3` the
row shows 19 differing parents, all the enum base `logic_typespec` copies
(8:16) and import_typespecs golden parents and ours leaves without parent
(base residue; the default level does not read parents).  The key
`logic_typespec 19:13 ^ref_typespec` (golden 7, head 7, ours 5) is lost by
§ pkgCatCastWideKeeps748 (round one): two copies of the package
concatenation's typespec golden writes; no comparator reads them on the
row (the row is strict equal) and switching that law off sends the row to
NOT_EQUAL stage one.

The master's cells: y02 (generate loop, member reads in each instance's
connection) STRICT_EQUAL in the default view and STRICT_NOTEQUAL endcol
before the span law, equal after; y01 (four instances, member reads in
port, variable and parameter ranges) stays CMP_FAIL (its first divergence
is the range laws' parentless copies, not this chain).  The lost key of
y01 and y02, `ref_typespec ^operation` (golden 8/5, head 5/3, round four
4/2): § defStructArrPatNoFlip748 drops the head's reference named
`work@part` on the definition `part`'s copy of the array pattern, an
object golden does not write; the count falls because golden's own
references (named by the importer `work@top` on its pattern and elements)
stand elsewhere.  The comparators read references; neither cell
diverges on it.

### Laws of round five

- § readerIpsMemberMove748 (R11U748_READERIPS_OFF; ParamEmit.cpp,
  readerIpsMemberMove748, run after § memberConstMove748's drain): for an
  importer with a child overridden by an element of a packed descending
  package struct array, a member read in the base or width of an indexed
  part select of a port connection.  Golden pairs: H h01 against h02
  (literal), h04 (literal width), h08 (width alone), h05 (bare member: the
  importer's constant itself, reference named by the importer), h07
  (genvar), h09 against B b02 (the importer-level condition).  Of the two
  selects an instance holds for one connection, the second takes the
  constants (row: `u_part.data_o.data_o`, not `u_otp.data_o`).
- § overrideMemberCopy748 (R11U748_OVSLICE_OFF; recorded from the
  instantiation's syntax in readerResidue748, written in
  memberRangeMove748): a member read in the indexed part select of another
  override types the child's own member constant by a reference named by
  the instance onto a copy of the member's typespec (Z z04, z05 against z06,
  z03).  Residue: without a later port connection read (Z z01, z02) golden
  moves the importer's constants into a parentless select named by the
  override's array (`W`); no law writes it.
- § constExprHierPathSpan748 (R11U748_HPSPAN_OFF): a hier_path `a[i].m` in
  a constant-expression context of Surelog's grammar ends at `a`: a
  continuous assignment's left side (V v07 against v06), an indexed part
  select's width (H h08 against h04), a part select's bounds (V v13, v14), a
  generate condition (S s04, the row).  V v12 and v08 read equal in the
  default view; their elaborated view keeps a base residue (the member's
  reference typespec named `work@dut.p::t.o`, golden `work@dut.P.p::t.o`).
- § genDefSelRefName748 (R11U748_GENSELNAME_OFF): in a generate block's
  definition listing, the references of such hier_paths in an indexed part
  select of a continuous assignment are named `<block>.<select>.<name>`,
  and a member reference in a generate condition `<block>.<name>` (B b01,
  S s04 against V v06).
- § sharedMemberAbstain748: the reader's member reads in indexed part
  selects (port connections, override actuals, its own continuous
  assignments) no longer hold the substitution back when both laws above
  are on; a simple part select still abstains (H h03).

Grid (206 cells, both modes, final5.bin): R11U748_OFF=1 gives the head's
bytes on all 206 in both modes.  Against round four on the head, 10 cells
change verdict in both modes, all to STRICT_EQUAL (B b01, b02; H h01, h04,
h05, h07, h08; S s04, s13; T t0, the row's source as a cell); none moves
back.  New cells: H h09, Z z03-z06, V v04, v06, v07, v13, v14 STRICT_EQUAL
in the default view (the probe stage's); V v01, v03, v08, v12, v13, v14
keep in the elaborated view the base's fullname residue of the member's
reference typespec.  Each new switch alone breaks its own cases
(READERIPS and OVSLICE re-engage the abstention: H, Z z04-z06, B b01;
HPSPAN: the V cases, H h01, h07-h09, Z z04-z06, B, S s04 to endcol;
GENSELNAME: B b01, b02, S s04 to fullname).
Residues named: Z z01, z02 (the override's parentless select), H h03 (a
simple part select), V v10 (a module's own plain read `assign r = P[1].o`
without a child: golden reads the pattern's constant; base and ours
alike), V v11 (an unrelated struct typespec end line).

### Round five: expected movers of the gate (written before it)

Probe: this pass's cases are fresh rows (round four's and 21 new: H 7,
B b01, b02, S s04, Z 4, V 5; the gate counted 108 in all), all EQUAL; the span and name laws are
general and may move another pass's probe case whose hier_path `a[i].m`
stands on a left side, in a width or bound, or in a generate condition:
any such move must be to EQUAL.  Surelog and uhdm2rtlil: the target row
genvar_param_slice_by_struct_array_member converts (CMP_NOTEQUAL to
EQUAL) in the uhdm2rtlil stage; other rows only where the span or name
law meets a struct-array member select in those contexts, toward golden.

### Round five: the gate (final5.bin; probe, surelog, uhdm2rtlil), exit 0

- probe: regressions 0, conversions 0, 108 fresh rows of this pass all
  EQUAL; 6 open rows of other passes change from `differ:endcol` to
  `differ:fullname` with fewer differences (r11u144 grid hg/d,
  r11u173verify sb/s01, v11u164 SB/s04, v11u225 FA/f04, v11u257 G/vg04,
  v11u523 VI/vi04): the span law brings their hier_path ends to golden's;
  their remaining difference is the base's names.
- surelog: no change.
- uhdm2rtlil: genvar_param_slice_by_struct_array_member converts in both
  modes (CMP_NOTEQUAL to CMP_EQUAL); no other change.
- Content scan against the head's control sweep: those 6 probe rows
  (endcol), the target row in both modes, one pair equal by the raw walk
  (r11u123canon arms/t07; run alone, the head's binary, final5.bin and
  final5.bin with R11U748_OFF=1 write the same bytes and no law of this
  pass traces on it: the pair's difference is not this pass's), the 108 fresh rows, and one surelog
  testflags row present only in this sweep (the control holds no database
  of it; its status is unchanged).  No other database moved.

The row reads as rounds two and three in every mode (441/13; elaborated
445/11): its reader `_otp` reads `PartInfo` in its port connections and in
its own continuous assignment, so § sharedMemberAbstain748 still abstains
there (readerExtra).  With the abstention switched off the row reaches
377/19 (377/17 elaborated) and its first strict divergence is chain row 4b.

1. The master's w04 (four keys losing one of golden's objects): an UNPACKED
   array parameter.  On pairs N n01-n09 (unpacked) against n12-n16 (the same
   modules over a packed array) every unpacked cell lost one constant per
   member read, whatever the instance shape (one module over two elements
   n02, two modules n06, an instance without override n05/n07, two modules
   over one element n09), and every packed cell kept golden's count.
   Golden reads a parentless copy of the importer's pattern for an unpacked
   array (one copy per importer; every read binds the same copy's
   constant) and leaves the importer's pattern whole.  § memberConstMove748
   now reads a copy of the constant for an unpacked array (switch
   R11U748_MEMBERMOVEUNP_OFF), and also for a module's own array and a
   packed array over an ascending range (Q cells against M m01; switch
   R11U748_MEMBERMOVEPLAIN_OFF).  w04 and all N cells read STRICT_EQUAL in
   both modes.
2. § memberRangeMove748 (switch R11U748_MEMBERRANGE_OFF; the parameter range
   R11U748_MEMBERPARAMRANGE_OFF): a member read in a declared range of the
   child (P p01-p10, M m02) moves the importer's constant into a parentless
   copy of the expression holding the read, typed by a reference with no
   name; a parameter's range types the importer's constant by the
   importer's name and the child copy's by the instance's; a second instance
   over the same element types its own copy's.  § sharedMemberAbstain748 is
   lifted for such reads: M m02, S s01, s02, s03, s06, s07, B b03, b05, b07
   and I b03/s01 x2/x3 go from CMP_FAIL to STRICT_EQUAL in both modes (s04
   to STRICT_NOTEQUAL).  On the row with the abstention off the four member
   constants above golden's count are gone except 24:36/25:36 (the offset,
   which only the reader's port connection reads: 4b) and the 19:20/19:24
   range constants are no longer lost.
3. The reader's port connection (4b) and the width constant (4c) are named,
   not taken: they need the kept pattern to reduce in the reader, which is
   the reason the abstention holds (H cells: h02 a literal and h06 `.q`
   read STRICT_EQUAL; h01, h03, h04, h05, h07, h08 keep the base's
   residues under the abstention).

Grid: 181 cells, both modes.  Against round three, 14 cells change verdict,
all toward golden (13 to STRICT_EQUAL, s04 to STRICT_NOTEQUAL); 37 new
cells (N, P, Q, H) of which 30 read STRICT_EQUAL.  R11U748_OFF=1 gives the
base's bytes on all 181 cells in both modes; the four round-four switches
together give round three's bytes on the 144 earlier cells in both modes;
each switch alone breaks its own cells.  `--parent 3` counts are those of
round three on the 150 cell-modes equal in both rounds.  The neighbouring
probes (371 cases, both modes) read byte-identical to the base.  On the
master's cells: w04 and w05 STRICT_EQUAL in both modes; w01-w03 unchanged
from round three (w01's lost keys, the range constants and logic_typespecs
of lines 2 and 10, are round one's, byte-identical; w03's and w02
elaborated's `ref_typespec ^operation` are round two's).  Aggregate keys
above golden's count on the new equal cells (`ref_typespec ^operation`)
are golden's objects plus the base's own ones (the `PartInfoDefault`
references at 4:43), no object new to both; the unpacked cells' lost
`ref_typespec ^constant` is the base's `work@dut.u` reference under the
folded `Info` constant, which golden does not write.

## Round three: type copies of package struct typespecs

Surelog's import copies (clone_tree with uniquifyTypespec) give every
ref_typespec of an imported struct parameter its own deep copy of the
struct typespec, and the elaborated param_assign of an instance holds a
hidden parameter clone whose reference owns one more.  Cases Y y01-y18
(package struct with an enum member and a struct-array parameter: import
with and without ports, scoped, element read, port default, override,
localparam, two and three instances, no read, generate, body import, two
importers, element override) measure it.  A scratch law writing the copies
took ibex_top's golden-only `struct_typespec ^ref_typespec` keys from 588
to 96 and our-only `struct_typespec ^parameter` keys from 246 to 0 (key
distance 10071/1417 to 6811/999) and the row from 441/13 to 173/11, but
uhdm-cmp's output and the strict comparator's verdict were the same with it
and without it on the Y cells, M m01, m11 and the row: no comparator reads
the copies.  By the order of the campaign (write a copy only where a
comparator reads it) the law is not delivered; its text stays in the
pass's scratch record.  On ibex_top the delivered binary is byte-identical
to the base (588/246; uhdm-cmp's first divergence `package: ibex_pkg
(ibex_pkg::), id:1` against `<null>`, base and ours alike).

Against round one the row gives back 48 of golden's objects (45 elaborated)
and drops 7 (10) objects beyond golden: the abstention of § sharedMemberAbstain748
takes away round one's kept pattern in `u_otp` (whose member constants stood
above golden's count), and § ovCatClone748 and § ovIpsKeptWide748 add the
override clone and the kept part select.  No key of the row stands above
golden's and the base's count.

## Chain of divergences (first divergence in strict walk order, build by build)

| # | where | golden | base | removed by |
|---|---|---|---|---|
| C | the package's `RndCnstPartInvDefaultTop = {96'({80'h.., 16'h..}), 104'({72'h.., 32'h..})}`, all four listings | the concatenation kept: cast operations, inner concatenations folded at their spans | one 200-bit constant | § pkgCatCastWideKeeps748 (round one) |
| C2 | the elaborated importer's copy of it | cast integer_typespecs and own constants bare; the copy's own reference only beside a whole read | parented, instanced, typed | § pkgCatCastWideKeeps748 |
| R | the definition listing of `_part`: its copy of `PartInfo` | the definition shape | flipped | § defStructArrPatNoFlip748 (round one) |
| 2 | `u_otp.RndCnstPartInvDefault` (`.RndCnstPartInvDefault(pkg::RndCnstPartInvDefaultTop)`) | a clone of the package's kept concatenation at its own span, references named by the package, parented at the package's param_assign | a 200-bit constant at the formal's span | § ovCatClone748 |
| 3 | `u_part.DataDefault` (`RndCnstPartInvDefault[PartInfo[k].offset*8 +: PartInfo[k].size*8]`) | an indexed_part_select `RndCnstPartInvDefault` (`<u_part>.RndCnstPartInvDefault`), 60:44-86, base INT 16 at 60:44-62, width INT 32 at 60:68-84 | folded | § ovIpsKeptWide748 |
| next | `u_otp`'s copy of `PartInfo` (op75 23:50) | the pattern kept, its selected elements typed, the member constants the children read moved to the reading operations | folded (the base's 723v abstention; round one kept it, round two abstains: § sharedMemberAbstain748) | the abstention stays (round four): see the rows below, measured with R11U748_SHAREDMEMBER_OFF |
| 4a | `u_part`'s port ranges `[Info.size*8-1:0]` (39, 40) and `DataDefault`'s range (36): the reader constants 24:49, 25:49 | moved into a parentless copy of `Info.size*8` with a reference with no name; the child copy's constant typed `<u_part>` | under the tagged_pattern, untyped (four member constants above golden's count, 19:20/19:24 range constants lost) | § memberRangeMove748 (round four; P p01-p10, m02) |
| 4b | `u_part`'s port `data_o` high conn `data_o[PartInfo[k].offset*8 +: PartInfo[k].size*8]` (64): `indexed_part_select > operation > constant > ref_typespec` | the reader constants 24:36/24:49 (25:36/25:49) moved into the reduction operations 64:24 and 64:48 (parent the ips, not its children), references named `<u_part>.data_o.data_o`; the reader's own read of the array is why the abstention holds (readerExtra) | the kept pattern does not reduce in the reader: the base operation stays (H h01) | NOT TAKEN: minimal H/h01_ips_member (h04, h05, h08 its variants; h03 a plain part select) |
| 4c | the same ips's width constant | 64:48-64:64, INT:16 (32), size 64, constType 7 (the leftmost operand's span, as the base expression's) | 64:48-64:66, UINT, size 32, constType 9, base and ours alike | NOT TAKEN: minimal H/h07_gen_ips (a base residue: the width of an elaborated high-conn indexed part select) |
| 4d | the reader's own `assign data_o[PartInfo[k].offset*8 +: ...] = ...` in `gen_unbuffered` (56) | the constants of element 0 moved into its reduced operations | abstains (M m09 shape) | NOT TAKEN |
| then | `hier_path (PartInfo[k].variant)` 55:9 in the definition listing's generate block | span of `PartInfo` only (55:9-17), the member ref_obj named under the generate scope | the whole path, the member bare | residue of the base (minimal X/x04_hier_gencond, base and ours alike) |

## Item 1: golden's rule for a member read of an element pattern

Pairs in cases/M (package `parameter part_info_t [2:0] PartInfo`, element
[1] selected by `.Info(PartInfo[1])`, counts of the keys of element 1's
member constants `constant 8:16/8:36/8:49` by parent in golden):

| cell | one property | moved out of the reader copy's tagged_pattern |
|---|---|---|
| m11 | control: nothing reads | none (4 under tagged_pattern, 1 under operation) |
| m01 | child `assign q = Info.size` | `size`: one, parented at the child's cont_assign |
| m02 | child port range `[Info.size-1:0]` | `size`: one, parented at the range operation |
| m03 | child reads `size` and `offset` | one of each |
| m04 | child reads `size` twice | one |
| m05 | two instances of the child | one (the second instance adds a copy, none moves) |
| m06 | child reads the whole element `assign q = Info` | none |
| m07 | genvar index | one, as m01 |
| m08 | reader's generate condition `PartInfo[1].variant == Buffered` | none |
| m09, m10 | reader's `assign r = PartInfo[1].size` after, before the override | one, at the reader's cont_assign |

The rule over the source: each MEMBER of a selected element that a
continuous assignment or a port range reduces (the child through the
substituted parameter or the reader through `P[i].m`, a constant or genvar
index, the read before or after the override) takes ONE copy of that
member's constant out of the reader copy's tagged_pattern and parents it at
the reading cont_assign or operation; the constant is the read's value
object.  A generate condition and a whole-element read move none; more reads
of the member and more instances move no more.  The constant keeps its
fields (comparators see no change); only its parent moves, and with it the
reached key.

No law here writes the move (it needs the reading site's value to BE the
reader copy's constant).  § sharedMemberAbstain748 makes the three laws that
write the element's pattern, the reader's kept copy and its references
(§ ovElemPatSubst748, § elemOvReaderKeepsPat748, § elemOvSelRef748) abstain,
on a packed descending array, where the child reads its parameter at all
(member or whole: m06's substitution leaves struct typespec copies above
golden's) or the reader reads the array beyond the override actuals outside
generate conditions; and, on any array, where two children whose child reads
take one element.  That gives back, on the row, 48 of golden's objects in
the default mode (393 to 441) and 45 elaborated (400 to 445), and removes
every key above golden's and the base's count there (round one: 5 keys).

## Item 2: the master's cells and the grid

Per cell: golden's reached objects; key distance go/oo of the base, round
one, round two; keys above golden's and the base's count / keys with fewer
of golden's objects than the base (round one, round two).

| cell | mode | golden | base | round one | round two | above/lost r1 | above/lost r2 |
|---|---|---|---|---|---|---|---|
| w01 | test flags | 717 | 166/74 | 60/42 | 56/40 | 0/8 | 0/8 |
| w01 | elaborated | 739 | 166/68 | 60/36 | 56/34 | 0/8 | 0/8 |
| w02 | test flags | 3656 | 1127/67 | 898/73 | 1127/66 | 4/1 | 0/0 |
| w02 | elaborated | 3874 | 1134/54 | 894/61 | 1135/54 | 4/1 | 0/1 |
| w03 | test flags | 1353 | 440/13 | 442/13 | 442/13 | 0/1 | 0/1 |
| w03 | elaborated | 1355 | 440/8 | 442/8 | 442/8 | 0/1 | 0/1 |
| T (row) | test flags | 1771 | 541/26 | 393/20 | 441/13 | 5/5 | 0/5 |
| T (row) | elaborated | 1843 | 562/25 | 400/21 | 445/11 | 5/5 | 0/5 |

Grid: 126 cells (round one's 94, cases/W, L, M, X, the new C and I cells),
both modes.  STRICT_EQUAL: base 8, round one 55, round two 65 in each mode;
no cell equal in round one is not equal in round two.  Summed key distance
(test flags) base 24585/1959, round one 21203/1445, round two 22773/1337;
elaborated 24739/1478, 21275/1045, 22860/911.  No cell has more objects
beyond golden than the base.  Keys above golden's and the base's count:
round one 36 cells, round two 7 (m08, m11, s14, s16, s17, s19, s21: all
the key `ref_typespec ^operation`, five of them STRICT_EQUAL; per object
ours holds golden's references and the base's two references on the
default pattern's copies, op 4:43, which golden does not write).  Keys
with fewer of golden's objects than the base: 9 cells test flags, 17
elaborated, each named:

- w01, T (`logic_typespec 2:13/19:13 ^ref_typespec` and its range and
  bound constants): § pkgCatCastWideKeeps748 removes the base's copies on the
  references of its folded constants (`(work@leaf)`, `(work@top)`; T
  `(..._otp)`, `(..._part)`), which golden does not write; golden's second
  copy under a definition listing's param_assign side
  (`(work@leaf.WideA)`, T `(..._otp.RndCnstPartInvDefaultTop)`) is missing
  in the base and ours alike.  Same for C cw05, cw15 and their I variants
  (STRICT_EQUAL).
- T `ref_typespec ^constant` 18/21/12: per object ours lacks golden's 8
  references on the moved member constants (24/25:36/49), as the base does;
  the base's references on its folded constants are gone.
- w03, w02 elaborated, B b01, b05, M m06, m07, S s02, s03, s04, s13, s10
  (`ref_typespec ^operation`, one or two): § defStructArrPatNoFlip748
  removes the base's reference on the definition copy's array operation
  (`(work@c)`, w03 `(work@with_ports)`), which golden does not write;
  golden's references on the reader's kept copy are missing in the base and
  ours alike (abstained cells).  Under the key multiset this reads as one
  more of golden's objects missing (go +1, w03 +2).

The two w01 questions: (1) the range constants `2:20/2:24/10:20/10:24
^range` are those of the copies of the WideA and WideC logic_typespecs;
§ pkgCatCastWideKeeps748 (R11U748_CATCASTWIDE_OFF restores 10) drops the
base's two copies hanging at the references of its folded constants, which
golden lacks, and golden's one copy that both the base and ours lack is the
param_assign side's (above).  (2) Yes: WideC (65+65) is golden's kept side,
an operation in every listing, as ours.  Golden keeps WideB (64'(..) casts
of 64-bit operands, the concatenation over 64-bit UINT constants) and
OneCast (a lone 144-bit cast) too; ours folds both, as the base does
(residues, not this law's operand-width clause).

## Laws

- § pkgCatCastWideKeeps748 (R11U748_CATCASTWIDE_OFF; src/EmitHelpers.h
  pkgCatCastWide748, src/ParamEmit.cpp catInnerFold748,
  catCastOperandParent748, catCastTsBare748, catDirectRead748).  UHDM's
  ExprEval folds a vpiConcatOp only if every operand reduces, and a cast
  reduces through get_value, which is invalid for a constant wider than 64
  bits; the cast stays and so does the concatenation above it.  The inner
  concatenations of constants still fold to a binary constant at the
  concatenation's span.  The law: a package parameter whose concatenation
  holds a size cast of an operand wider than 64 bits (every leaf a literal,
  a concatenation or such a cast) is not folded whole; the reduced listings
  fold the inner concatenations; a cast's constant operand hangs at the
  cast; the elaborated importer's copy leaves its cast integer_typespecs and
  its own constant operands bare.  Round two: the importing module's copy
  is typed by a reference named by the module only when a continuous
  assignment or a net declaration's initializer of that module has the
  parameter, or a select of it, as its whole right side (C cw01, cw23,
  cw25, cw17 against cw16 unread, cw18 an override actual, cw24 inside an
  expression, w01's leaf); the reference is dropped in the design-level
  drain (UhdmExporter.cpp, LawState catBareCopy748), where it is attached.
- § defStructArrPatNoFlip748 (R11U748_DEFSTRUCTARR_OFF): the definition
  listing of an importer with a parameter port list keeps the definition
  shape for a package packed array of structured struct patterns.
- § ovElemPatSubst748 (R11U748_OVELEMPAT_OFF, unpacked arrays
  R11U748_OVELEMUNP_OFF): an override by a constant element select of an
  array parameter whose element is a structured pattern substitutes the
  element's pattern; its typespec reference is unnamed and unparented.
- § ovElemFirstSize748 (R11U748_OVELEMSIZE_OFF): the substituted
  source-first element of a descending packed array carries the struct
  width.
- § elemOvReaderKeepsPat748 (R11U748_ELEMREADER_OFF): element selects and
  member reads of selected elements in overrides are not readers of
  § structArrReadersAbstain723v.
- § elemOvSelRef748 (R11U748_ELEMSELREF_OFF): in the elaborated importer's
  reversed copy, every element an override selects by the bare name carries
  a reference named by the importer onto a struct copy.
- § sharedMemberAbstain748 (R11U748_SHAREDMEMBER_OFF; readerResidue748):
  the abstention of item 1 for § ovElemPatSubst748,
  § elemOvReaderKeepsPat748 and § elemOvSelRef748.  Round three lifts it
  for a child whose every read of the parameter is a continuous assignment
  of one member (caMemberReadCount748): § memberConstMove748 writes that
  read, and M m01, m03, m04, m05, m07 and S s15 read STRICT_EQUAL in both
  modes (CMP_FAIL on round two).  A port-range read (m02, and the row's
  `u_part` ports) and a whole read (m06) still abstain.
- § memberConstMove748 (R11U748_MEMBERMOVE_OFF; memberMoveConst748 in
  src/ParamEmit.cpp, applied in the drain of § caConstStructMemberSlice706
  in src/UhdmExporter.cpp).  A child cont_assign `q = Info.m` with `Info`
  overridden by `P[i]` of the importer's kept pattern reads golden's
  constant of member `m` of that element in the importer's copy (the same
  object, its span the pattern's): re-parented at the cont_assign, typed by
  a ref_typespec named by the child's scope and bound to the member's
  typespec.  Two members move two constants (m03); one member read twice
  binds one (m04); a second instance binds the same constant and the
  reference takes the last reader's name (m05 `work@dut.u2`); a genvar
  index as a constant one (m07).  Where the base's Rhs is an operation the
  706 fold declined and the child's cont_assign vanished; the law gives it
  the moved constant.  With the switch the bytes are round two's (36 M and
  S cells md5-identical).
- § ovCatClone748 (R11U748_OVCATCLONE_OFF; catOvClone748): an override
  actual naming a package parameter kept by § pkgCatCastWideKeeps748 is a
  clone of the package's reduced operation: for a qualified name at the
  initializer's span with references named by the package (C cw07, cw20,
  I cw07_x3; in a generate block too, cw22), for a bare name at the actual's
  span with references named by the overriding module (cw18, cw21: their
  other residues are the base's header import_typespec and the child's
  continuous assignment); each cast's reference binds its own copy of the
  cast's integer_typespec, the top one the parameter's logic_typespec; the
  clone hangs at the package's param_assign, as golden's, so that UHDM's
  elaborator renames its references by a generate instance in the
  `-elabuhdm` view (cw22).  A bare name in a generate block abstains.
- § ovIpsKeptWide748 (R11U748_OVIPSKEPT_OFF): an override actual that is an
  indexed part select of a parameter whose own value is such a kept
  concatenation (the parameter overridden by it) stays an
  indexed_part_select (cases X x01, x03, x05, x06 against x02, the
  parameter overridden by a literal, which folds): named by the parameter
  under the child, the base's start to the width's end, base and width the
  reduced 64-bit constants (a literal UINT, any other expression INT) at the
  span of the expression's leftmost operand, without parent.

Clauses, pairs and abstentions: CLAUSES.  Every switch carries equal cases:
each switch set alone breaks the equal cases of its own clauses (round two:
OVCATCLONE on cw07, cw20, cw22, I cw07_x2/x3; OVIPSKEPT on x01, x03, x05,
x06; SHAREDMEMBER restores round one's substitution on M, s01, s15, s23, T).

## Grid checks

126 cells, both modes: every exit status of ours, uhdm-dump, uhdm-cmp and
the strict comparator consistent with the verdicts (ec10).  With
R11U748_OFF=1 the binary gives the base's bytes on all 126 cells in both
modes.  Every cell with an instance has 2- and 3-instance variants
(cases/I, C cw20, cw21, X x05, x06, M m05).  The neighbouring passes' probe
cases (723, 723v, 740, 740v, 496, 517, 649, 694, 732, 268, 743: 371 cases)
read byte-identical to the base in both modes.  idnew prints nothing on the
row's cell.

## Residues

- The member-constant move into a port range (minimal tools/probe/
  r11u748repro/cases/M/m02_portrange) and into the reader's port high-conn
  expressions: the target row's next divergence (round three; the
  continuous-assignment read is § memberConstMove748).  A whole read
  (M/m06) and the reader's own member read (M/m09, m10) abstain as in round
  two; two readers in a generate condition (M/m08) keep round two's
  fullname residue.
- A localparam element select in a body import (`localparam pair_t First =
  Pairs[0]`, cases L l00-l05): golden types the element operation at the
  source position equal to the index (index 0 of `[2:0]` is the
  source-first element) with a reference named by the instance and the
  struct width; the base and this pass write neither (W w03's two missing
  references); the cells are 90 keys from golden on the base and here alike.
- The definition listing's hier_path of a member of an element select in a
  generate block (cases X/x04_hier_gencond): golden's span is the array
  name's, its member ref_obj named under the generate scope; base and ours
  alike.
- WideB (64-bit casts of 64-bit operands) and OneCast (a lone wide cast) of
  W w01: golden keeps both; ours folds as the base does.
- A qualified select (`p::PartInfo[1]`, cases/S/s05_qualified), positional
  element patterns (S/s11_positional, R/r08), a parameter operand inside the
  concatenation (C/cw08), a qualified read in a continuous assignment
  (C/cw06): as in round one.

No Surelog bug found (golden's values are the LRM's in every cell read).

Round three grid: 144 cells (cases Y added), both modes.  R11U748_OFF=1
gives the base's bytes on all 144 in both modes; R11U748_MEMBERMOVE_OFF=1
gives round two's bytes on the 36 M and S cells.  Against round two six
cells change verdict, all CMP_FAIL to STRICT_EQUAL in both modes (M m01,
m03, m04, m05, m07, S s15); none moves back.  On the cells both binaries
bring to the strict comparator's field phase, `--parent 3` counts the same
differing parents for round two and round three (140 cell-modes); the six
new STRICT_EQUAL cells show 57 differing parents at `--parent 3` (m05 73),
all ref_typespec parents of the struct typespec copies of the section
above, which the default level does not read.  The 371
neighbouring probe cases read byte-identical to the base in both modes;
idnew prints nothing on the row.  The master's cells w01-w03 read as in
round two (1127/66, 442/13; elaborated 1135/54, 442/8), no key above
golden's and the base's count; the LOST keys are round two's
(`ref_typespec ^operation`, the localparam element residue).

## Expected movers of the gate (written before it)

Probe: this pass's cases are fresh rows (57: round two's 51 and the 6
memberConstMove748 cases), all EQUAL, no regression.  Surelog and
uhdm2rtlil: no status change; the target row stays CMP_NOTEQUAL (key
distance 541/26 to 441/13, as round two).  The content scan: the target
row in both modes and round two's other movers; no further row (the move
needs a kept element pattern read by a child's continuous assignment).

## Gate (probe, surelog, uhdm2rtlil; the delivered binary)

Exit 0.  probe `regressions=0 conversions=0 changes=0 only-fresh=51`
(this pass's 51 cases, all EQUAL); surelog and uhdm2rtlil
`regressions=0 conversions=0 changes=0` each, as predicted.  The row's
database in the gate (default mode) reads key distance 441/13 against the
cached golden (round one's gate 393/20).

Content scan against the base's control sweep: 53 rows moved, the 51 fresh
probe cases and the target row in both modes (NOT_EQUAL against the
control; nearer golden, 541/26 to 441/13, no key above golden's and the
base's count); one RAW_STRICT_EQUAL probe canon row, as in round one.

Round three, the delivered binary: exit 0.  probe `regressions=0
conversions=0 changes=0 only-fresh=57` (this pass's 57 cases, all EQUAL);
surelog and uhdm2rtlil `regressions=0 conversions=0 changes=0` each, as
predicted.  The row's databases are byte-identical to round two's.  Content
scan against the base's control sweep: 59 rows moved, the 57 fresh probe
cases and the target row in both modes; the same RAW_STRICT_EQUAL probe
canon row as rounds one and two.

## Round four: expected movers of the gate (written before it)

Probe: this pass's cases are fresh rows (89: round three's 57 and 32 new:
N 11, Q 3, P 12, M m02, S s01, s02, s03, s06, s07), all EQUAL.  Surelog and
uhdm2rtlil: no status change; the target row's databases byte-identical to
round three's (the abstention holds on it).  The content scan: the fresh
probe cases and the target row in both modes; any other row the range law
or the copy reaches (a child reading a member of an element-overridden
struct parameter in a declared range) is read against golden.

## Round four: gate (probe, surelog, uhdm2rtlil; the delivered binary)

Exit 0.  probe `regressions=0 conversions=0 changes=0 only-fresh=89` (this
pass's 89 cases, all EQUAL); surelog and uhdm2rtlil `regressions=0
conversions=0 changes=0` each, as predicted.  The row's databases are
byte-identical to round three's.  Content scan against the base's control
sweep: 91 rows moved, the 89 fresh probe cases and the target row in both
modes; the same RAW_STRICT_EQUAL probe canon row as rounds one to three.
No other suite row reaches the round-four laws.
