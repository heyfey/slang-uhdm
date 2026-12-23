# r11u658repro: a constant golden writes as INT

Implementer of pass 658 on the matrix slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4 (base 67a1a7ff3). No independent verifier has run yet
(the campaign's verifier follows).

Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Table by cause (both modes read: d = default, t = the test's flags)

The five targets of the census head (a `constant` whose first differing
field is golden's `INT`), each row read on the base 67a1a7ff3 against
golden, whole database, both modes.

| test | first difference on the base | where / view | cause | taken |
|---|---|---|---|---|
| packed_array_enum_alias_width (u, d/t) | `constant` golden `INT:5` / vpiConstType 7, ours `UINT:5` / 9 | elab: `param_assign` of `work@dut.u` (`#(.NumCopies(NumAgentsIdx+2))`, `NumAgentsIdx` an enum constant of `part_pkg`) | an override actual's `+` over an enum constant reduces INT | yes: `§ ovActEnumConstInt658`; the rest of the dump diff is tail order (unreachable), the row reads STRICT_EQUAL after |
| packed_array_enum_alias_elem_read (u, d/t) | the same constant | the same instance | the same | yes (same law) |
| union_array_elem_member_write (u, d/t) | `union_var work@dut.evt` golden, ours `logic_var` | elab: the element reg of `ev_t evt [Ev_Count]`, ev_t a packed union typedef (pass 650 already moved the size constant) | the element var of an unpacked array of a packed union | yes: `§ unpArrUnionElemVar658`; the only difference of the row |
| param_dyn_elem_select (u, d/t) | `constant` golden `INT:4` at 9:19-9:23, ours `UINT:4` at 9:19-9:25 | top package view: the range of `typedef ut_e [0:NFMT-1] fmt_ut_t` (listing and alias twin) | a reduced binary bound of the package aggregate-array typedef listing | yes: `§ pkgAggArrBoundReduce658` |
| param_dyn_elem_select | after the law: `packed_array_typespec (pdes_pkg::fmt_ut_t)` golden, ours `logic_typespec` | elab: the typespec of the localparam `UT` typed by the typedef, its enum and range clones (5 pattern operands' parents) | a parameter typed by a package enum-array typedef (pkgEnumArrayTdAgg646's named abstention) | no: pass 646's abstention, a whole family of clones (enum_typespec copies, packed_array clones, the pattern's leaf parents) |
| PackedEnumArrayPattern (s, d/t) | `constant` golden `INT:2` at 13:24-13:31, ours `UINT:2` whole bound | top package view: `typedef unit_type_t [NUM_FMT-1:0]` (and the ascending one) | as param_dyn_elem_select's first | yes: `§ pkgAggArrBoundReduce658` |
| PackedEnumArrayPattern | after the law: the parameters `Def` `Idx` `Pos` `Desc` (typed by the enum-array typedefs) carry golden's packed_array_typespec clone, and their pattern values are golden `BIN:010101` (6'b...) with a ref to the typedef, ours `UINT:21` | elab and def parameters | the same pass-646 abstention plus the pattern value's encoding | no: the same family (about 1000 dump lines, both modes) |

Rows converted (measured on the final binary, by the row's own command
line, both comparators): packed_array_enum_alias_width d/t,
packed_array_enum_alias_elem_read d/t, union_array_elem_member_write d/t
(6 uhdm2rtlil rows). param_dyn_elem_select and PackedEnumArrayPattern
move toward golden (their first difference is now the pass-646 parameter
typespec) and stay open.

## Laws

### § pkgAggArrBoundReduce658 (R11U658_AGGARRBOUND_OFF)

Site: `src/ParamEmit.cpp`, the package typedef listing's aggregate-array
arm (`aggArray`: a package typedef of a packed array whose element is a
named struct, union or, since pass 646, enum typedef), both the typedef's
range (`mkB2`) and the alias twin's (`mkB9c`). The arm wrote every bound
`UINT:` over the whole bound text. Golden writes a bound written as a
BINARY operation as the constant reduceExpr minted for it (Surelog
CompileExpression.cpp compileRanges with Reduce::Yes; UHDM ExprEval
reduceExpr's per-operator arms): that operator's encoding (`-` `*` `/`
and an enum constant under `+`: INT; `+`, shifts, `|` over unsigned
operands: UINT), size 64, at the span of the root operation's LEFT operand
(one level: `N-1-1` spans `N-1`; `(N-1)` spans `N`; `-N+5` spans `-N`).
The integral listing (`typedef logic [1:0] e_t; typedef e_t [N-1:0] t`)
already reads this way (a04). The encoding is the shared table
`boundReduceEnc33`, the span `dimFoldSpan79`, the bounds are read with
`namedTypeDimBounds` (the dims of `e_t [..]` / `q::e_t [..]`).

Abstains: a literal bound (unchanged, golden agrees), a bare name (golden
size 32 with the parameter's typespec), an enum constant with an explicit
value read by a `+` (golden reduces it as its written literal: `C = 2`
UINT, `C = 2'd2` INT, which the shared table does not spell), an
unsized based decimal operand of `+` (the table abstains), an inline
struct body, and whatever the table refuses.

### § ovActEnumConstInt658 (R11U658_OVENUMINT_OFF)

Site: `src/ParamEmit.cpp`, `ovRedIsInt73` (the reduce-encoding walk of
an instantiation's parameter actual, ovActReduceIntOp73's model), its
NamedValue arm. An enum constant operand with an IMPLICIT value reduces to
INT whatever the enum's base type (its enum_const value is `INT:`), so a
`+` over it is INT: `.NumCopies(NumAgentsIdx+2)` golden `INT:5`. An
explicit value reduces as its literal (`N = 3` UINT, o49; `N = 4'd3` INT,
o52): the arm abstains there (the walk's previous answer). A constant
after an explicit member is implicit (o50, o51: INT). The bare enum
actual never reaches this walk (o18, unchanged).

### § unpArrUnionElemVar658 (R11U658_UNIONELEM_OFF)

Site: `src/TypeEmit.cpp`, `emitArrayVar`, beside unpStructArrElemVar412
and classArrElemVar414. The element reg of an unpacked array whose
element type is a packed union WRITTEN AS A NAMED TYPE (local, imported,
package-qualified typedef, an alias of one) is a union_var (Surelog
makeVar_ dispatches on the typespec kind); ours was a logic_var. The
typespec the reg refers to is unchanged. An inline anonymous union is
golden an array_net over a struct_net (u06, abstains); packed dims over
the union element (u08) are golden's packed_array_var wrapper, the shape
arrElemPackedAggWrap523 writes for enum and struct only (abstains).

## Grid and coverage

Cases: `tests/probe/r11u658repro/cases/{A,O,U}` (strictly EQUAL in the
default mode on the final binary) and `tools/probe/r11u658repro/cases/{A,O,U}`
(the rest). Each cell was run in BOTH modes (default and `-elabuhdm` /
`--elabuhdm`) with the pristine and the final binary against golden, and
every object of golden, base and patched was listed (idlist195): totals,
the sum beyond golden per key, and the keys standing above both golden's
and the base's count.

Axes. A (56 cells): element kind (enum, struct, union, logic control,
imported from another package, package-qualified, inline struct, module
typedef control); bound form (`N-1`, `N+1`, `N*2`, `N/1`, `(N-1)`,
`N-1-1`, `-N+5`, `C-1`, `C+1`, `3-1`, bare `N`, literal `3`, right bound
`[0:N-1]`, `N-'d1`, `N-32'd1`, `N-'h1`, `N-2'b01`, `N+'d1`, `N+32'h1`,
`N<<1`, `N|4`, explicit enum values `C = 2` / `C = 2'd2` under `+` and
`-`, `C+1-1`); the parameter's form (`int unsigned`, `int`, `32'h3`,
`'h3`, `'b11`, `1+2`, `4-1`, an enum constant); the use (unused, port,
import, parameter, two instances, generate-for with three iterations,
generate-if, a module instantiated in a generate-for, a 2-D typedef).
O (45 cells): the actual's form (`N+2`, `2+N`, `N+N`, `N+L`, a parameter
hop, `N+'d2`, `N+2'd2`, `N+'h2`, `N+32'h2`, `(N+2)`, `N|2`, `N-1`, bare
`N`, `N+1+1`, `-N+5`), the formal's type (int, int unsigned, untyped,
logic [7:0]), the enum (int, logic [3:0], explicit values in decimal,
sized decimal, hex, unsized hex, expression, a member after an explicit
one, a negative first member), the place (module body, generate-for with
three iterations and with the genvar in the actual, generate-if, two
instances, a nested instance, a module in a generate-for, an interface
instance, ordered override, package-qualified and imported constants,
a non-overridden localparam). U (24 cells): the element type (union,
struct and logic controls, signed union, union of a struct, alias of
alias, inline), where it is declared (module, package import, package
qualified, interface, function local, package variable, generate-for,
generate-if, a module in a generate-for, two instances), the dims (2-D,
`[0:2]`, an enum-constant size, packed dims), an initialiser, a write.

Coverage, by verdict (pristine P, final N, both against golden; default /
elab): A 56 cells, 53 not equal on the base, 40 / 43 STRICT_EQUAL on the
final binary (37 / 40 converted); O 45 cells, 33 not equal on the base,
43 / 43 STRICT_EQUAL (31 converted; o42, o52 stay); U 24 cells, 21 not
equal on the base, 18 / 18 STRICT_EQUAL (15 converted). At the law's own
objects (the bound constants of the typedef line, golden against final):
every A cell reads as golden except the named abstentions a14, a21, a33,
a34 (unchanged), a32 (span right, kind the base's), a50 and a56 (not
reached) and a49 (golden's extra parameter-typespec clones, pass 646);
every O cell where golden differs from the base is reproduced but o52
(abstains) and o42 (another cause: Surelog numbers the members after a
negative explicit one from 1); every U cell but u06, u08 (abstain) and
u21 (a function-local array, another site). The generate cells (A a44,
a45, a52; O o32, o33, o36, o38, o46-o48; U u12, u13, u14, u24) are in
both modes; the A generate cells are STRICT_EQUAL in elab and keep
another difference in the default mode.

Objects: in every cell of the three grids, both modes, the patched total
equals the base total (the laws change values, spans and one var kind,
they mint nothing), the sum beyond golden never rises over the base's,
and no key stands above both golden's and the base's count except in
u14, u15, u24 (both modes): `logic_typespec '' 3:3 ^union_var` 2 / 1 / 3,
which are the base's own `^logic_var` objects of the same count (the
second and later instances' element typespec, a pre-existing cause:
golden binds the definition's union_typespec) now under the union_var
golden writes; their excess beyond golden falls (u14 8 -> 2, u15 5 -> 1,
u24 11 -> 3 default).

Parents (`strictcmp.parent.bin --parent 3`, the open cells): the base's
walk stops at stage 1 (the bound constant, the union var) in every open
cell of A and U, so its parent tally reads nothing; the final binary's
walk goes further and reads parent records the laws do not write: a41
(1), a44 struct elab (5: the struct_typespec copies' package parent and
the import_typespec, the struct port shape), u14 / u15 / u24 (1 each: the
later instances' element typespec above). a34 reads parent=2 on both.

Switch identity: with `R11U658_OFF=1`, and with the three switches set
together, the final binary writes the pristine bytes on every case of
this pass (124 cases); over the whole probe set (48050 cases, the probe
stage's flags) `R11U658_OFF=1` gives the pristine bytes on all 48050.

## Residues

- a14 (bare bound): golden size 32 + the parameter's int typespec.
- a21 (`N+'d1`): golden INT:4 at size 32; the table abstains.
- a32 (`N = C`, `N+1`): golden INT, ours UINT at golden's span.
- a33 (`C = 2'd2`, `C+1`), a34 (`C = 2`, `C+1`, base STRICT_NOTEQUAL
  endcol): explicit enum values under `+`.
- a41, a42, a44 struct, a46, a49, a50, a54, a56: other causes of the
  package aggregate-array typedef (struct ports, the parameter typespec of
  pass 646, multi-dim listing, a qualified element's file, inline
  struct); the law's objects read as golden in all but a50 and a56.
- o42: Surelog's numbering after a negative member; o52: explicit sized
  decimal enum value.
- u06 inline union, u08 packed-dim union element, u14/u15/u24 the later
  instances' element typespec, u21 a function-local array (other site).
- Targets left: param_dyn_elem_select and PackedEnumArrayPattern (pass
  646's parameter-typespec abstention, see the table).

## Predicted movers

- uhdm2rtlil: packed_array_enum_alias_width d/t,
  packed_array_enum_alias_elem_read d/t, union_array_elem_member_write d/t:
  CONVERSION. param_dyn_elem_select d/t: content moves, stays CMP_NOTEQUAL.
- Surelog: PackedEnumArrayPattern d/t: content moves, stays CMP_NOTEQUAL.
- probe: the new cases of this pass (new rows, EQUAL); no earlier case.
- sv-tests (not run by the implementer): a package typedef of a packed
  array of a struct/union/enum with a binary bound, an override `+` over
  an enum constant, or an unpacked array of a union typedef would move;
  none predicted by name.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, once; exit status 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=101 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0

Conversions (CMP_NOTEQUAL -> CMP_EQUAL, strict equal, both modes):
packed_array_enum_alias_width, packed_array_enum_alias_elem_read,
union_array_elem_member_write (predicted) and
array_elem_union_member_read (not predicted by name; the element var of
`ComplexOpInfo ops[..]`, a packed union typedef, now golden's union_var by
§ unpArrUnionElemVar658; the union_typespec it refers to is the base's
same object). The 101 fresh probe rows are this pass's cases.

Content scan against the control sweep of 67a1a7ff3: 52475 pairs with
different bytes, 52314 STRICT_EQUAL, 3 RAW_STRICT_EQUAL (Tnoc d/t and
one probe case; no law of this pass fires in them, by its trace), 101
ONLY_SWEEP (this pass's cases), 57 moved. Of these, the 8 conversions,
param_dyn_elem_select d/t and PackedEnumArrayPattern d/t are the gate's
movers (the two open tests read against golden: the typedef listing's
bounds now as golden, the first difference is pass 646's parameter
typespec; object totals unchanged, no key above golden and the base).
The other 45 (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave, the
ibex rows, prim_lfsr_perm) read STRICT_EQUAL between the pristine binary
rerun on the row's own command line and the gate's database: checkout
path, not content. No open row moved otherwise.
