# v11u617repro — verifier of pass 617

Verifier of r11u617repro (§ tpOvrTdCloneKeepsDefRange617,
§ foreachLoopVarDeclVecTs617). Base 7a73379b6 (the implementer's patch, written
on 8f175a815, applied with `git apply -3`; pass 615 landed in between).
Direction everywhere: `-` / LHS = golden (Surelog v1.95), `+` / RHS = ours.

## Verdict

| law | verdict |
|---|---|
| § tpOvrTdCloneKeepsDefRange617 | ACCEPT-WITH-FIX (abstains on a type in a typedef's bound, § copyAbstainsTypeArg617v) |
| § foreachLoopVarDeclVecTs617 | ACCEPT-WITH-FIX (abstains on a type keyword in a bound, § copyAbstainsTypeArg617v; extended to implicit-type declarations, § foreachImplicitVecDecl617v) |

Round two (landing check lc617, section 7) added: § replacedRangesErased617v,
§ copyKeepsUnparentedOperand617v, § adjusterMintsOfCopyCollected617v,
§ foreachCopyAbstainsEnumRef617v, § tpCloneAbstainsIfaceHolder617v,
§ tpCloneAbstainsOrdered617v, § tpCloneAbstainsAliasCa617v,
§ tpRelayKeepsCopyRefNames617v.  Judged by the ALL-objects list
(`idlist195`, reachable or not), both modes.

## 1. Reproduction

The implementer's 64 cells (45 under tests/probe/r11u617repro, 19 residues
under tools/probe/r11u617repro), both modes, golden / pristine / patched,
reproduced cell for cell: TP 19 EQUAL (15 converted, 4 equal at the base), FE
26 EQUAL (24 converted, 2 equal at the base); every abstention cell
byte-identical to the base; t27, f19, f32 moved toward golden. The pristine
binary is the base: with `R11U617_OFF=1` (and with both law switches) the
patched binary writes the pristine binary's bytes on every cell, both modes.

Judged by object identity on the strict comparator's walk (the reachable
objects, every field but the full name; golden / base / ours multiset): no
object added by either law that golden lacks at the same place, except the
cells below (section 2).

## 2. Attack grid (held out: written from the construct's axes, not from the target tests)

`cases/FE/a*` (foreach) and `cases/TP/b*` (type parameter), each run in both
modes on golden, the base, the implementer's binary and the verified binary.
Cells that read strictly EQUAL on the verified binary and were not equal at
the base are under tests/probe/v11u617repro/cases (a `LAW` file each); the rest
are residues here. Two cells slang rejects (an interface-port member at the
top, a typedef through an interface instance) are not kept.

Axes varied for § foreachLoopVarDeclVecTs617: what is iterated (an input,
output and inout port, a body variable, a `var logic`, a `wire logic` net, an
implicit net with and without initializer, two nets in one declaration, an
implicit port ANSI and non-ANSI, a parameter vector, a struct member, an
element of an unpacked array of vectors, a hierarchical name into a child and
into an interface instance, a class property, a `$unit` variable, a package
variable); the written type (`logic`, `bit signed`, `reg`, implicit, signed
implicit, one, two and three packed dimensions, packed plus unpacked); the
bound's form (a literal, a parameter, two parameters `A+B-1`, a localparam
`W*2`, a ternary, `$clog2`, `$bits(W)`, `$bits(<typedef>)`, `$bits(int)`, a
constant function call, an explicitly imported package parameter); several
declarators with and without initializers; two foreach in two blocks over one
port, nested foreach over two ports, a skipped loop variable `foreach
(a[,k])`; where the statement stands (always_comb, always_ff, always @*,
final, a named block, a function and a task of the module, an interface, a
program); the instance (top, one child instantiated three times with
different overrides and the default, a child instantiated from a generate-for
and from a generate-if).

Axes varied for § tpOvrTdCloneKeepsDefRange617: the typedef's home (`$unit`,
the module body, a module instantiated three times with different overrides);
its written type (`logic`, `bit signed`, `reg`, three packed dimensions);
the bound (two parameters `A*B-1`, `N:M` with a localparam, `$clog2(A)+B-1`,
a ternary, a constant function, `$bits(int)`, `$bits(<typedef>)`); the
holder (an instance array, a generate-for, two instances with two typedefs,
one child with two type parameters, two relays carrying two typedefs, a relay
mixing an overridden and a defaulted type parameter, a relay whose child sits
in a generate block); the uses in the child (a port, a variable, `$bits(T)`,
a cast `T'(..)`, a localparam of type T, a child typedef of the same name as
the parent's).

What every cell shares: one source file; `always_comb`-style read-only loops
except a01/a19 (writes); no `default_nettype` change; no macro. The registry
`tpTdClone617` is keyed on the clone typespec object (identity), not on a name:
b07 (two relays carrying two typedefs through a type parameter named `T` in
both) and b05 read EQUAL, where a first-come key by name would hand r2's leaf
r1's clone.

### Breaks found (pristine-right or pristine-other, patched writing an object golden lacks)

| cell | law | what the patched binary added | fix |
|---|---|---|---|
| FE a29 `[$bits(int)-W:0]`, a47 `[$bits(int)-1:0]`, a54 | foreach | the loop variable's copy holds `$bits(ref_obj int)` (the base's declaration object) where golden's loop variable holds `$bits(int_var)` | § copyAbstainsTypeArg617v: abstain on a type keyword in a written dimension |
| TP b19 `typedef logic [$bits(int)-M:0]` | type param | the clone's operand is the base's folded `constant 32` with the call's whole span (col 28) where golden's ends at col 23 | the same law: abstain on a type in a typedef's bound |
| TP b20 `typedef logic [$bits(a_t)-1:0]` | type param | the clone's operand is the base's folded `constant 9` where golden keeps `$bits(a_t)` | the same (a name the typedef's scope declares as a type) |

After the fix these five cells are byte-identical to the base (both modes);
`$bits(W)` (a53, the minimal pair of a54) and `$bits(<typedef>)` in a
declaration (a42) still convert.

### Gap closed (golden does the same just outside the implementer's clause)

`input [W-1:0] a` (implicit type, a04), `input signed [W-1:0]` (a44), `input
wire [W-1:0]` (a46), non-ANSI `input [W-1:0] a;` (a48), a child with an
implicit port instantiated twice (a49): golden's loop variable is the
unreduced copy exactly as for `input logic [W-1:0]` (pair a04 / a04b). The
same code covers it: § foreachImplicitVecDecl617v (R11V617_IMPLICIT_OFF)
admits an implicit-type declaration with packed ranges. All five convert, both
modes. An implicit NET (a43, a50, the implementer's f15) and a `wire logic`
net (a03, which the implementer's law already reached) move toward golden:
the loop variable becomes golden's, the iterated reference keeps the base's
unreduced typespec where golden folds it (no line of ours that the base did
not have; under `--elabuhdm` the only new lines are golden's parameter binding
under the loop variable's reference).

### Residues (named, not taken)

| cell | first difference (golden vs ours) | cause |
|---|---|---|
| FE a07, a16, a37 (unpacked array of vectors) | the element vector's loop variable range: golden `W-1` unreduced, ours folded | the law's clause "packed vector" — golden does the same for the packed element of an unpacked array: a gap, not taken |
| FE a35 (constant function call bound) | golden `f(W)-1` kept, ours folded; the copy helper does not model a func_call | gap |
| FE a39 (interface body foreach) | golden `W-1` unreduced; the law abstains in an interface | gap (the implementer's f11 shows another difference there) |
| FE a11 (package variable), a05 (parameter vector), a06 (struct member), a08, a31 (hierarchical names) | other objects (the loop variable's kind or the iterated reference's form) | not this law |
| FE a03, a23, a36, a43, a50 | the iterated reference's typespec (golden folded, ours unreduced) | moved toward golden; another cause |
| FE a29, a47, a52, a54; TP b19, b20 | `$bits(<type>)` in a bound: the base's declaration object is not golden's | § copyAbstainsTypeArg617v abstains |
| TP b06, b09, b12 | the child's `$bits(T)+$bits(U)` folded; `localparam T Z` typed int; the child's own typedef `M` | moved toward golden; other causes |
| TP b21 (constant function in a typedef bound) | golden keeps `f(M)-1`; the copy helper does not model it | gap |

Cause C1 (a package parameter substituted inside a kept operation) showed in
FE a11: golden writes the package variable's `W-1` as `operation(ref_obj W
-> constant 5 typed int, 1)`, ours the folded `constant 4`. Not taken (brief).

## 3. Span of the copy

"The whole written type" and "the span of the typespec minted at the
statement" are one statement in every cell: the minted typespec's span is the
declaration's whole written type (`logic [1:0][2:0][W-1:0]` in a15, two
declarators a12, a13 with initializers, packed plus unpacked f35). No cell
separates them; none was found that would.

## 4. Switch-off identity

On every cell of both grids (implementer's 64 + verifier's 75), both modes:
`R11U617_OFF=1` and both law switches with `R11V617_OFF=1` = the pristine
binary's bytes; `R11V617_OFF=1` = the implementer's binary's bytes.
Each fix switch alone, on the 8 cells where a fix acts (a04, a29, a43, a46,
a47, f15, b19, b20; both modes): `R11V617_TYPEARG_OFF=1` gives the
implementer's bytes on the type-argument cells and the verified bytes on the
implicit cells, `R11V617_IMPLICIT_OFF=1` the reverse; both together = the
implementer's bytes.

## 5. Predicted movers (written before the gate)

Conversions: surelog TypeParamRelayBitsScope (default, testflags);
uhdm2rtlil foreach_comb and typaram_bits_declaring_scope (both modes). Probe:
the 45 implementer cases and the verifier's new cases read EQUAL (no baseline:
only-fresh). sv-tests: no conversion and no regression expected (its foreach
tests iterate unpacked arrays or vectors with literal bounds, where the copy
equals the base's mint). The implicit-port extension may convert or move rows
with `input [N-1:0]` iterated by a foreach; none is known by name.

## 6. Gate and content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified
binary (frozen copy), after `scripts/law_index.py`: exit 0.

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=90 (the 45 implementer cases and 45 verifier cases, all EQUAL) |
| surelog | regressions=0 conversions=2: TypeParamRelayBitsScope default, testflags |
| uhdm2rtlil | regressions=0 conversions=4: foreach_comb, typaram_bits_declaring_scope, both modes |
| svtests | regressions=0 conversions=0 changes=0 |

Movers = the prediction; the implicit-port extension converted no suite row.

Where the laws fire (the gate ran with `R11U617_TRACE`): § foreachLoopVarDeclVecTs617
in one suite row (uhdm2rtlil foreach_comb, both modes) and in no sv-tests row
(sv-tests' foreach tests iterate unpacked arrays); § tpOvrTdCloneKeepsDefRange617
in 4 surelog rows and 11 uhdm2rtlil rows per mode (the relay branch in 2 and
4). Of those, the open rows TypeParamRelayNameCapture,
typeparam_relay_name_capture (STRICT_NOTEQUAL) and
typeparam_nested_member_port_actual (CMP_NOTEQUAL) are byte-identical to the
base: the clone the law writes there equals the base's object (literal or
already-matching bounds). The equal rows stay equal.

Content scan against the control sweep of 7a73379b6: 211 rows differ in
content (205 NOT_EQUAL, 2 STRICT_NOTEQUAL, 4 RAW_STRICT_EQUAL; the 90 new
probe cases ONLY_SWEEP). 6 are the conversions. The other 47 suite rows (17
ibex rows and prim_lfsr_perm in both modes; ApbSlave, MiniAmiq, SeqDriver,
SimpleUVM, Tnoc in both modes, Scoreboard default) were run again with the
PRISTINE binary in this worktree: all 47 databases are byte-identical to the
verified binary's (the difference from the control is the checkout path in a
`__FILE__` string). The probe row r11u123canon t07 reads RAW_STRICT_EQUAL. Of
the 157 sv-tests rows (UVM, constraint and tnoc rows, the known path noise)
a spread sample of 13 (chapter-16 x2, chapter-18 x3, uvm-examples x2,
uvm_classes x2, testbenches x2, uvm_files, tnoc) was run again with the
pristine binary: 12 STRICT_EQUAL under `--canon-fullname 2`, tnoc
RAW_STRICT_EQUAL in the scan (too large for the canonical walk); and neither
law fired in any sv-tests row. No open row moved.

Uhdm2rtlil rows whose database bytes moved while their verdict stayed not
equal (where a downstream verdict could move): none (the moved uhdm2rtlil
rows are the two conversions and the 18 path-noise rows, byte-identical to
the base binary in the same checkout).

## 7. Round two: the all-objects list (landing check lc617)

The landing check read every object of the file (`idlist195`: kind, name,
line:col, parent kind; reachable or not), where round one had judged the
strict comparator's walk (reachable objects only).  Both laws left the object
they replaced in the file, and four cells wrote a dump line neither golden nor
the base has.  Measures used here, per cell and mode (golden / base / ours):
`OBJ` the object counts; `IDNEW` the keys ours lists more often than both
golden and the base (must be 0); `GDIFF` the multiset distance of the base's
and of our list from golden's; `CTXNEW` the dump lines (keyed by their owning
object's header) ours has more often than both golden and the base.

### Fixes

| law (switch) | what was wrong | rule (cells) |
|---|---|---|
| § replacedRangesErased617v (R11V617_ERASE_OFF) | the folded ranges the copy replaced stayed in the file; an abstaining foreach minted an unparented `logic_typespec` shell first (lc617 e17, e18) | the copy is asked for before anything is minted; the loop variable's copy is written INTO the typespec minted at the statement and the replaced ranges (with their bound expressions) leave the serializer through `Serializer::Erase`, as § structPatFallback107 and § genClsNoDefRangeSyntax436 drop an object; the clone's replaced ranges too.  e07, e08, p07, p08: ours = golden = base. |
| § copyKeepsUnparentedOperand617v (R11V617_PARENTMIRROR_OFF) | e09 `[-1:-N]`: the copy's literal operand of the unary minus was parented, golden's (declaration and copy) is not | the foreach copy mirrors "no parent" from its source, operand by operand.  Pair: FE/u03 `[N:-1]` (foreach, golden unparented) vs TP/v01 `typedef logic [M:-1]` (clone, golden PARENTED): the type parameter clone does not mirror. |
| § adjusterMintsOfCopyCollected617v (R11V617_ADJGC_OFF) | elaborated: UhdmAdjuster reduces the operations of a copy's bound (reached through the loop variable's ref_typespec, in golden's run as in ours; checked under gdb on both binaries): an operation under the range mints a constant attached nowhere, an operation under an operation replaces the operand and leaves the old subtree unreferenced, `$clog2(N)-1` leaves the call's value constant.  Surelog saves with garbage collection on (`m_gc(true)`, Serializer::GarbageCollect), this exporter without it. | after the adjuster: the objects cut out of a copy's bound, and the new objects in a copy's span (plus the location-less constants minted just before them, by creation order) that no expression holder references, are erased; a referenced object or the parent of a kept one stays.  e01, e10, e12, u04 (`~(-N-1)`, the case that showed a reachability walk by UhdmListener is not enough: it crashed Save), f26, t13, a42, b14 elaborated: IDNEW 0. |
| § foreachCopyAbstainsEnumRef617v (R11V617_ENUMREF_OFF) | e16 `[EB-1:0]`, EB an enum constant: the adjuster's fold of the copy left location-less constants | the foreach copy abstains on a bound naming an enum constant (the base's bytes; e16 is NOT_EQUAL at the base for another cause) |
| § tpCloneAbstainsIfaceHolder617v (R11V617_IFACEHOLDER_OFF) | p21: the typedef lives in an interface that instantiates the holder; the base lists that interface as a module; two `vpiParent` lines neither golden nor the base has | the clone abstains (the base's bytes) |
| § tpCloneAbstainsOrdered617v (R11V617_ORDERED_OFF) | p01 `child #(tag_t)`: golden lists NO clone under the type parameter (77 objects), the base lists one with folded bounds (83), the copy added the bound's operation to it (85) | an ordered override abstains (83 = the base) |
| § tpCloneAbstainsAliasCa617v (R11V617_ALIASCA_OFF) | p19 `localparam type U = T; U r; assign r = d;`: golden keeps the clone parented at `work@dut.c.T`; the base unparents it (as golden does for a signal typed T itself); the copy's `TW` reference was then named `tag_t.TW` where golden reads `work@dut.c.T.tag_t.TW` | the clone abstains when a continuous assignment writes whole a signal typed through ANOTHER alias of T.  Grid (golden's clone parent): U r + assign (p19) parented; T r + assign (tp/v09) unparented; no alias + assign (v10) unparented; U r + always_comb (v08) parented; U only (v11), U r without assignment (v12) parented; `typedef T u_t; u_t r; assign` (v03) parented; the child twice (v05).  v08 to v12 read EQUAL with the copy; p19, v03, v05 = the base. |
| § tpRelayKeepsCopyRefNames617v (R11V617_RELAYNAME_OFF) | tp/v04 (U relayed to a grandchild): § tpRelayCopyRefChainName577 stamped the copy's reference `work@top.c.g.T.M` where golden reads `work@top.c.T.m_t.M` | 577 does not stamp a typespec whose ranges are a 617 copy |

The extra constant of p16 (two typedefs, the same bounds) is the FOLD, not the
clones: the location-less constant ours writes for the child's
`$bits(T)+$bits(U)` (the base's other cause, present in the base too); the
clones' constants equal golden's line for line (CTXNEW 0).

Tried and dropped: unbinding the loop variable's copy references after UHDM's
elaboration (to remove the elaborated `vpiActual` of `N` in f15, f19, a03,
a23, a43, a50): golden binds them in every reachable copy, 65 elaborated EQUAL
cells left EQUAL.  Those six cells keep 2 context lines (`ref_obj N ::
vpiActual` twice where golden and the base have it once; NOT_EQUAL at the base
and after, GDIFF closer to golden: e.g. f15 13 -> 8); the same lines as round
one.

### Object counts (golden / base / ours; `GDIFF` base / ours)

| cell | default | elaborated |
|---|---|---|
| e01_asc | 82/80/82, 4/0 | 95/102/104, 13/9 |
| e07_sized_literal | 78/78/78, 0/0 | 91/100/100, 9/9 |
| e08_hex_literal | 78/78/78, 0/0 | 91/100/100, 9/9 |
| e09_negative | 82/80/82, 6/0 | 95/102/104, 15/9 |
| e10_two_ops | 90/86/90, 8/0 | 101/108/110, 15/9 |
| e16_enum_const | 87/85/85, 4/4 | 100/107/107, 13/13 |
| e17_struct_param_member | 112/113/113, 33/33 | 125/135/135, 42/42 |
| e18_array_param_elem | 126/123/123, 5/5 | 139/148/148, 17/17 |
| p01_positional | 77/83/83, 6/6 | 82/96/96, 14/14 |
| p07_literal_only | 81/81/81, 0/0 | 86/93/93, 7/7 |
| p08_sized_literal | 81/81/81, 0/0 | 86/93/93, 7/7 |
| p16_two_typedefs_same_bounds | 111/103/107, 14/6 | 111/114/116, 25/15 |
| p19_child_localparam_type_alias | 138/138/138, 10/10 | 147/162/162, 25/25 |
| p21_iface_holder | 41/41/41, 22/22 | 41/42/42, 23/23 |

On every cell of the three grids (the 49 lc617 cells, the implementer's 64,
the verifier's 75 + 17 new), both modes: IDNEW = 0.  In the default mode every
STRICT_EQUAL cell lists golden's objects exactly (GDIFF 0), except where the
BASE's list already differs and ours keeps only the base's own differences:
p01 (83 vs 77, the base's clone), e24 (an unparented `logic_typespec` the base
has), FE a18, f28 (the import typespec), TP b03, b04, b08 (the base's relay
type parameter `U`), f04, t10.  The elaborated listing differs from golden at
the base in nearly every cell (the base's unreferenced objects; golden's are
garbage-collected); ours never adds a key there.

### Cases

New under tests/probe/v11u617repro/cases (EQUAL both modes): FE u03, u04, u07,
u08 (lc617 e10); TP v01, v02, v06, v08, v09, v10, v11, v12, v14 (lc617 p01).
Residues under tools/probe/v11u617repro/cases: FE u01, u02, u05, u09 (lc617
e09) (`[-1:-N]` and `-(..)`: the base's folded negative constant `INT:-3`
size 32 is `UINT:0` size 64 in ours, another cause), u06 (`+N`), u10 (lc617
e16), u11 (lc617 e17); TP v03, v05, v15 (lc617 p19) (the base's clone
unparenting through an alias), v04 (the base's grandchild relay), v13 (lc617
p21), v16 (lc617 p16, the base's fold).

### Switch identity (all 412 cell-modes)

`R11U617_OFF=1` = the pristine binary; `R11V617_OFF=1` = the implementer's
binary; the eight round-two switches together = the round-one verified
binary.  Byte-identical on every cell, both modes.

### Gate and content scan (round two, the final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` after
`scripts/law_index.py`: exit 0.

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=103 (the 45 implementer cases and 58 verifier cases, all EQUAL) |
| surelog | regressions=0 conversions=2: TypeParamRelayBitsScope default, testflags |
| uhdm2rtlil | regressions=0 conversions=4: foreach_comb, typaram_bits_declaring_scope, both modes |
| svtests | regressions=0 conversions=0 changes=0 |

Round-two laws in suite rows (traces): § adjusterMintsOfCopyCollected617v in
surelog TypeParamRelayBitsScope (testflags, a conversion); no abstention fired
in a suite row.  Content scan against the control sweep of 7a73379b6: the same
211 suite and probe rows as round one move (205 NOT_EQUAL, 2 STRICT_NOTEQUAL,
4 RAW_STRICT_EQUAL), plus the 103 new probe cases (ONLY_SWEEP); the
non-conversion rows are the checkout-path noise shown byte-identical to the
pristine binary in round one, and no 617 law fires in them.

## Landing check (master, land-change 1a)

Two checks. The first, on the first verified patch (49 held-out cells,
default mode), sent it back: by verdict the grid was good (30
conversions, none from equal to not equal), but both laws left the
object they replaced in the database (objects no walk reaches and
golden's file does not hold: e07_sized_literal 78 in golden, 78 at the
base, 82 patched), an abstention left an unparented typespec at line
0:0 (e17, e18), and four cells wrote a line neither golden nor the base
has (e09_negative, p16, p19, p21). Section 7 is the verifier's second
round on that.

The second, on the second-round patch applied on the head that holds
pass 611: 73 held-out cells in BOTH modes (sources under `landing/`;
goldens of Surelog v1.95), judged by the lines the patched dump adds to
or removes from the base's against golden's and by the list of all
objects of the database (kind, name, line, parent kind).

- The 49 of the first check: e01-e27 (a foreach over a port whose bound
  is ascending, one-based, parenthesized, of an untyped, ranged or
  `integer` parameter, a sized or hex literal, negative, two operators,
  a division, a shift, a macro, two parameters, a unary plus, an enum
  constant, a struct parameter's member, an array parameter's element,
  a `$unit` localparam, a body localparam, a write, a loop variable
  named like a parameter, two modules, two by two instances, a
  defparam, inside `if` and `for`, two processes) and p01-p22 (a type
  parameter overridden positionally, with each bound form, each default,
  a typedef also used locally, by two children, two typedefs of one
  text, the holder twice by defparam, in a generate-if, an alias in the
  child, the typedef after the instance, an interface holder, three
  relays twice).
- 24 new on the second round's fixes: r01-r09 (unary forms of a bound;
  an enum constant bare and declared in the body), s01-s05 (positional
  and named overrides of two type parameters), s06-s09 (an alias of the
  type parameter with and without a continuous assignment, the child
  twice, relayed), s10, s11 (an interface holder twice, interface
  children of a module), s12, s13 (a relay under a generate-for and a
  generate-if with the holder twice), s14, s15 (a foreach in a child
  that takes the type, a foreach over a variable of the type).

Both modes read the same: 41 from not equal to STRICT_EQUAL, 9 equal
before and after, 22 not equal before and after (15 of them with the
base's bytes: the abstentions), 1 from a structural difference to a
strict one (s15: the location of the loop variable's typespec, the
base's object). An object key the patched database has more often than
golden and the base both: 0 in the 146 cell-modes. In the default mode
42 of the 50 equal cells hold exactly golden's object list and the other
8 differ by no more than the base does (p01 and the three positional
cells by the base's own surplus; s05, s07, s12, e24 by less than the
base). In the elaborated mode no equal cell of the base or of the
patched binary holds golden's list (golden 95, the base 102, patched
104 in e01: Surelog saves with its garbage collection on and this
exporter does not; the patched binary adds golden's objects and none
of its own): that surplus is the base's, on every elaborated row, and
is not this pass's.

Lines still counted beyond golden, read: p16 (the base's location-less
constant of the child's folded `$bits(T) + $bits(U)`; the clones'
constants are golden's) and s11 (the base's typespec of the interface
variable, two parent lines; the clone's operands are golden's). e09 and
r03 hold golden's unreduced copy now; what is left is the base's
constant for `-N`.

Pairs rerun: a04 / a04b differ in the keyword `logic` alone. Two pairs
of the implementer's table vary more than their property (f02 / f08
also in the process and the ports; t01 / t21 in the whole child), so
they are measured again on cells that differ in the one thing
(`landing/q01`-`q04`): a body variable `logic [N-1:0] x;` against
`typedef logic [N-1:0] v_t; v_t x;` (golden holds the unreduced copy in
both, 9 and 12 operations; the law writes it in the first, STRICT_EQUAL,
and leaves the second at the base's bytes: a residue, as the clause
says), and `child #(.T(tag_t)) c` against `child c` with the typedef
declared in both (golden holds the clone's unreduced range only when
the parameter is overridden, 6 operations against 3; the law fires in
the first, STRICT_EQUAL, and the second keeps the base's bytes, equal
before and after).

### The landing gate

Exit 0, `regressions=0` in the five stages. Movers: TypeParamRelayBitsScope
(Surelog suite), foreach_comb and typaram_bits_declaring_scope
(uhdm2rtlil) to equal in both modes; 103 new probe cases, all EQUAL. No
sv-tests and no downstream verdict moves.

Bytes against the control sweep: 8 of 1242 Surelog-suite databases, 24
of 3132 uhdm2rtlil, 12 of 1570 downstream: the three conversions and
thirteen tests that read the same before and after (twelve equal, one
open: typeparam_nested_member_port_actual). Each read against golden by
the list of all objects and by the parent of every object, before and
after: in no row does either difference rise. In TypeParamCastBoundType,
typeparam_cast_bound_type and typeparam_cast_port_actual the object
list moves onto golden's but for one entry (13, 9 and 5 differing
entries before) and the parents that differ fall (15 to 9, 11 to 7); in
typeparam_nested_member_port_actual 54 differing entries become 50; in
the other nine the object list, the parents and the dump are what they
were (the file differs by a few bytes of object numbering).

Content against the control sweep (`scripts/content_scan.sh`): moved in
the six converted rows and in no other pair of the four stages.
