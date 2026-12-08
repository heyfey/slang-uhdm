# v11u627repro — verifier of pass 627 (type parameter written with packed dimensions over an aggregate default)

Verifier of `tools/probe/r11u627repro` (implementer patch on base 5c1edd50a), applied with
`git apply -3` on the branch head ae1472f5f (passes 622 and 626 in) and verified there.

## Verdict

| law | verdict |
|---|---|
| `§ tpDimAggWraps627` | ACCEPT-WITH-FIX (the interface road over an anonymous bound: `§ tpDimIfcAnonLend627v`; the elaborated port binds its own wrapper: `§ tpDimPortWrapOnce627v`; the ports of one declaration share it: `§ tpDimPortDeclShare627v`) |
| `§ tpDimDeclIsVar627` | ACCEPT-WITH-FIX (no orphan wrapper: `§ tpDimWrapOnce627v`; a declaration initializer abstains: `§ tpDimInitAbstains627v`) |
| `§ tpDimFillElemWidth627` | ACCEPT-WITH-FIX (interface: `§ tpDimFillIfcRaw627v`; elements over 32 bits: `§ tpDimFillWideElem627v`) |

Pass verdict: ACCEPT-WITH-FIX.

## Reproduction (both binaries rebuilt; base = pristine of ae1472f5f)

- The implementer's 71 cells per mode reproduce its table: 44 STRICT_EQUAL in both modes,
  c16 c47 c51 in the default mode only, the 10 base-equal controls byte-identical, two cells
  without golden (Surelog dies on `wire T [3:0]`).
- Switch-off identity (final binary): `R11U627_OFF=1`, and all ten switches together, write
  the pristine binary's bytes; `R11V627_OFF=1` writes the implementer's binary's bytes; the four
  switches of the two landing-check reworks (`R11V627_WRAPONCE_OFF`, `R11V627_PORTWRAPONCE_OFF`,
  `R11V627_INITABST_OFF`, `R11V627_PORTSHARE_OFF`) together write the first verified binary's
  bytes; `R11V627_PORTSHARE_OFF` alone writes the second verified binary's bytes. 375 cells x 2
  modes (the implementer's 71, this pass's grids and cases, the landing checks' 56), 748 of 748
  identical on all five checks (one more cell, grid v38, slang rejects: no database).
- The 786 structurally open probe cases of the head (default mode): 751 byte-identical, 35
  move, every one to STRICT_EQUAL (the 35 targets). None moves away.

## Breaks found (pristine right or no worse, implementer's binary adds what neither has)

1. **Interface fill size.** `T [1:0] q; assign q = '0;` in an INTERFACE: golden keeps the
   definition's `'0` at vpiSize -1 (an interface's assignment is never sized by an instance;
   even a plain `logic [3:0]` reads -1 there, cases RS/i01). The base wrote -1; the
   implementer's § tpDimFillElemWidth627 wrote 5. Fixed: `§ tpDimFillIfcRaw627v`
   (R11V627_FILLIFC_OFF), the definition site abstains in an interface. Pair IF/if01 (interface,
   -1) against IF/if01m (the same text as a module, 5).
2. **Elaborated `'1` over an element wider than 32 bits.** § tpDimFillElemWidth627 truncated
   the fold to the element, then pass 27's Law B (`w27 > 64`) re-encoded it at the WHOLE
   declaration's width: 2 x 33 bits wrote `BIN:` 66 ones where golden writes `UINT:8589934591`
   size 33; 2 x 65 bits wrote 130 ones where golden writes 65; 2 x 64 wrote 128 ones where
   golden writes the 64-bit UINT mask. Fixed: `§ tpDimFillWideElem627v`
   (R11V627_FILLWIDE_OFF), Law B reads the element's width on the variable of § tpDimDeclIsVar627.
   Pairs FW/fw04 (64: UINT) against fw02 (65: BIN), fw01 (33) against fw03 (32).
3. **Interface body declaration over an ANONYMOUS struct bound** (`interface ifc #(parameter
   type T = struct packed {...}); T [1:0] q;`). § tpDimAggWraps627 gave the definition the
   wrapper; the interface road (pass 523's var builder) found no `typedefTs` entry and makeVar
   wrote a struct_var whose typespec became the logic stand-in (reached; neither golden nor the
   base binds it: base bound the struct). Fixed: `§ tpDimIfcAnonLend627v`
   (R11V627_IFCANON_OFF), the interface road lends the parameter's resolved struct for the one
   call, as the module road of § tpDimDeclIsVar627 does; the cell is now golden's
   packed_array_var of struct_var (IA/ia01, ia02 STRICT_EQUAL both modes). An interface HEADER
   port of that shape keeps the base's struct_var (residue RS/a16).

4. **Two wrappers where golden holds one** (the master's landing check, 38 held-out cells,
   `idnew.py g base ours` on every object, reached or not). WHAT MINTED THE FIRST: the
   elaborated signal loop's typespec lookup (`sharedTypespec(*it.sym, netTs)` -> makeTypespec in
   emitInstance) mints a packed_array_typespec of golden's span over a named default before any
   road has looked at the declaration. On the base nothing binds it (the base's packed_array_net
   element binds the struct); under § tpDimDeclIsVar627 nothing does either (golden's
   packed_array_var binds the struct), while § tpDimAggWraps627 mints the definition net's
   wrapper, the one golden holds. Plain cell u10: golden 1, base 1 (unreached), first verified
   binary 2. Fixed: `§ tpDimWrapOnce627v` (R11V627_WRAPONCE_OFF): a declaration of § tpDimDeclIsVar627's
   predicate takes no typespec from the lookup before the var roads (§ tpDimDeclIsVar627's and
   the packed array of struct / enum builder) have had it; if every one declines it takes the
   same lookup after them. The object is not minted, nothing is erased; over an anonymous
   default it is the logic stand-in the implementer's erase removed (that erase no longer runs
   there). A program instance (grid2 i07) and an enum default (c33) reach the builder after
   § tpDimDeclIsVar627 declines: the lookup was first moved to after that one road only, and
   both still held the orphan; it now waits for every var road.
5. **An ANSI port: four wrappers where golden holds two.** emitTopPorts looks the port's
   typespec up twice before its rules run (`pts`, makeTypespec in the definition's scope, and
   `elabPts` when the definition port's was deferred): packed_array_typespecs of golden's span.
   The base replaced them by the default (tpDimPortTsIsDefault41), § tpDimAggWraps627 by the
   wrappers it mints (the elaborated port's, folded) or binds (the definition road's); the
   lookups' objects stayed, referenced by nothing. Fixed: `§ tpDimPortWrapOnce627v`
   (R11V627_PORTWRAPONCE_OFF): where § tpDimAggWraps627 wraps the port (the type parameter's
   aggregate default found; the wrap's gates and shape, read without minting), the two lookups
   do not run. A first form of the fix bound `pts` as the elaborated port's wrapper instead:
   right on literal bounds, but `pts` is compiled in the definition's scope and keeps a
   parameter bound as the operation (uhdm2rtlil struct_member_typeparam_array: `[N-1:0]`, an
   operation golden has once, the definition's, the elaborated wrapper folded), and on two
   dimensions it ends at the first (c41 `endcol`); not minting the lookups is the form that
   holds (WO/wo12 two dimensions, wo13 a parameter bound).
6. **A declaration initializer** (`T [3:0] x = '0;`, u36 and the implementer's c23): the var
   road parents the initializer at the element struct_var (one constant neither golden nor the
   base holds). Golden parents it at the packed_array_var at the declaration's width (48), folds
   `'1` to its UINT value and sizes a concatenation's operands at 48 (RS/in01-in06), none of
   which the road reproduces. Fixed: `§ tpDimInitAbstains627v` (R11V627_INITABST_OFF): such a
   declaration abstains from every law of the pass (the var road, the wrap, the fills) and keeps
   the base's bytes (in01-in06, u36, c23: byte-identical to the base in both modes).

7. **Two ports of one declaration** (`input T [3:0] i, j`, the second landing check's w04):
   golden 3 wrappers, base 3, the second verified binary 4. Golden holds one wrapper per
   definition port and ONE for the elaborated ports of the declaration, `i` and `j` both bound
   to it; § tpDimAggWraps627's port branch minted the elaborated port's wrapper once per port.
   Fixed: `§ tpDimPortDeclShare627v` (R11V627_PORTSHARE_OFF): the elaborated port of a
   declaration already wrapped binds that declaration's wrapper (keyed on the declaration's
   type syntax). The same rule holds in a child (WO/wo18: the child's elaborated ports
   `i`, `j` share one; the base's emitInstance and emitPorts roads, tpDimVecWraps510's
   aggregate-override arm, minted one per port), for three output ports (wo15: 4), beside a
   body signal of the same type (wo16: 4) and non-ANSI (wo17: 3); two port declarations hold
   one each (wo20: 4, the boundary of the key); a child twice holds one
   shared wrapper per instance (RS/wo19: 4).

## The measure: every object, golden / base / ours

`packed_array_typespec` count per cell (default mode; the elaborated mode reads the same in
every cell), final binary: equal to golden in every cell counted (the landing checks' 56, WO, RS wo07
wo10 wo19 in01), on the span of the type parameter's declaration; wo18 and wo19 hold, on the
parent's own `d_t [3:0]` ports (no type parameter, untouched by this pass), the base's
unreached lookup copies (golden 2 per port span, base 3, ours 3):

| axis | cell | golden / base / ours |
|---|---|---|
| plain declaration | u10, WO/wo01 (30 cells in all) | 1 / 1 / 1 |
| two declarators `T [3:0] x, y` | WO/wo02 | 2 / 1 / 2 |
| two declarations | u06, WO/wo03 | 2 / 2 / 2 |
| two type parameters | u21 | 2 / 2 / 2 |
| ANSI output / input port, non-ANSI port, two dims or a parameter bound on a port | u34, u35, WO/wo04 wo05 wo11 wo12 wo13 | 2 / 2 / 2 |
| two ports of one declaration, ANSI or non-ANSI | w04, WO/wo14 wo17 | 3 / 3 / 3 |
| three output ports of one declaration; two ports beside a body signal | WO/wo15 wo16 | 4 / 4 / 4 |
| two port declarations of the same type (one shared wrapper per declaration) | WO/wo20 | 4 / 4 / 4 |
| a child's two ports of one declaration (child's span) | WO/wo18 | 3 / 1 / 3 |
| the same child twice (child's span) | RS/wo19 | 4 / 2 / 4 |
| a child's typed port and the parent's signal | u09, WO/wo06 | 3 / 2 / 3 |
| a child twice | u26, RS/wo07 | 1 / 2 / 1 |
| an enum default | u38 | 1 / 2 / 1 |
| two dimensions | u14, WO/wo08 | 1 / 1 / 1 |
| anonymous default, body localparam, interface | u31 u32 u37, WO/wo09 | 1 / 0 / 1 |
| `var` keyword (abstains from the var road) | RS/wo10 | 2 / 1 / 2 |
| initializer (abstains) | u36, RS/in01 | 1 / 1 / 1 |
| generate-for | u27 | 0 / 0 / 0 |

`idnew.py g base ours` over the landing checks' 56 cells, this pass's 248 (the 112 of the
first grid, grid7, grid8, the 82 gate cases, RS) and the implementer's 71, both modes (375
cells, every one byte-identical to the second verified binary's database except the port-axis
cells of break 7): 40 keys in 35 rows per mode (a cell kept in two grids counts twice), the
same in both modes. Each is argued against the base's count of the same key:

- `struct_typespec` of an anonymous default, a body localparam type or a module-local typedef
  default, `^-` (q06 q07 q09 q10 a01-a06, c17 c18 c30 c52, u31): the count of copies without
  the parent is the base's (golden 1, base 2, ours 2). The base's second copy was parented at
  its packed_array_net's struct_net element; the var road's struct_var element does not take
  it. Named by the landing check (u31) as a residue of the base.
- `struct_typespec 'alt_s'` (v10, positional override): 1 / 2 / 2 without the parent, as the
  base's scalar twin v10s (named residue).
- `constant` of a `var`-keyword declaration's bounds (c24, p04, q03, RS/wo10): golden 2,
  base 2, ours 3. The wrappers are golden's two (2 / 1 / 2); the third copy is the bound of
  the base's packed_array_net range (the `var` keyword abstains from the var road: the
  implementer's c24, residue), which golden's packed_array_var does not have.
- `ref_typespec ^packed_array_typespec` in c35 (a child's typed port driven by the parent's
  `d_t [3:0]` port): 4 / 4 / 5 under the one key that lumps every line; per line the child's
  5:43 wrappers are golden's two and the parent's 8:19 are the base's three (its unreached
  port lookup over a plain typedef, which this pass does not touch).
- the same key in WO/wo18 (7 / 7 / 9) and RS/wo19 (8 / 8 / 10): per line the child's 5:46
  wrappers are golden's (3 / 1 / 3, 4 / 2 / 4); the two extra are the base's unreached lookup
  copies at the parent's own `d_t [3:0]` ports (8:19, 8:38: golden 2 each, base 3, ours 3),
  the c35 residue.

No other key. The verdicts stay: the landing check's cells read as on the first verified
binary in both modes (34 / 32 STRICT_EQUAL; u36 now at the base's bytes, CMP_FAIL as before);
the implementer's 71 and the first grid's 112 read the same verdict as on the first verified
binary in both modes; the 76 gate cases here are STRICT_EQUAL in both modes except mp06's
elaborated view (package default: fullname, residue).

## Clause audit

The implementer's pairs p01/p03, p01/p02, p07/p08, p09/p10, p13/p15, p05/p06 and c49/c03
differ in the one property. These vary more than one and are replaced by minimal pairs in
CLAUSES here: c01/c29 and p12/p01 (default kind: also the typedef, the output, the read) by
MP/mp01-mp02 (only the default) and mp03-mp02 (enum); c33/c03 by mp03/mp02; c03/c04 (direction:
also the body) by mp04/mp05 (only the keyword; golden the same both sides); p01/p16 by
mp06/mp07 (type parameter against the package typedef it defaults to, nothing else); p14/p09
(order: also the output width and the statement order) by mp08/mp09 (order only, golden the
same). c01/c05 (struct member) and c01/c28 stay as written (the construct differs by nature).
Every clause of the three laws has a golden pair or a named residue; none is unmeasured.

The implementer's erase of the logic stand-in (§ tpDimDeclIsVar627) is no longer reached on
the module road (§ tpDimWrapOnce627v does not mint the object); it stays for the switch-off
road. Measured on every object, not on reached ones: the first report's "no reached object
neither golden nor the base has" and "unreached counts fall" were not the measure and hid the
duplicate wrapper of break 4 (the base's copy unreached, ours reached). The pass-273 change (a
packed_array_var is no writer) moved the parent of a struct on no cell where golden disagrees
(grid4 q01 member of a struct, q02 typedef of the dims, q03 `var`, q06 port + array, q09
member + array, v22 port + array, v43 array before scalar; the content scan answers for the
corpus rows).

## Attack grid (112 cells per mode, held out, plus the 10 MP pairs; `cases/RS` here, `tests/probe/v11u627repro/cases`)

Axes: where the declaration stands (module body, ANSI input / output / inout port, non-ANSI
output, interface body, interface header port, program, generate if, struct member,
typedef of the dims, function argument and return, class property, procedural local);
the default (a `$unit` struct, a package struct imported or scoped, an anonymous struct,
an enum, an anonymous enum, a union, a struct with an enum / union / int / nested struct
member, a signed struct, a bit struct, a vector, `bit [2:0]`, another type parameter, a
body localparam type); the override (none, named, positional, package, twice the same,
two different, relayed through a middle module, in a generate loop, a vector default with an
enum override); dims (one, two, three, a parameter bound overridden, unpacked beside);
names (PT / pkt_s / hdr / pay / bus, none of the implementer's); declarators (one, two,
two declarations, scalar before and after); the fill (`'0 '1 'x 'z`, an assignment pattern,
a concatenation, always_comb, always_ff, an element write, none) at element widths 1, 5, 32,
33, 35, 64, 65; the number of instances (0, 1, 2).

Coverage: golden differs from the base in 105 of the 112 cells (default mode); the final binary
is STRICT_EQUAL in 61 of them (58 of 107 in both modes). The rest are the residues below
(the base twins without dims, the byte / int cells without a valid golden and the other causes
included). Not equal:

| residue (first difference) | cells | base the same? |
|---|---|---|
| override struct declared elsewhere (golden moves its end) | v08 v09 v10n v12 a04 | implementer's c20/c25 |
| positional type override: golden keeps the default's struct; ours binds the override, and the base's scalar arm also leaves `alt_s` unparented with a second copy | v10 | yes (v10s) |
| struct member typed by an enum: golden's member typespec is the enum | v13 | yes (v13s) |
| package default imported: member full names | v50 | yes (v50s) |
| two instances / generate loop, elaborated walk | i06, v48 elab | yes (i06s, v48s) |
| member of a struct, elaborated hier path | q01 elab | yes (q01s) |
| typedef of the dims (`typedef PT [1:0] arr_t`) | q02 | implementer's c44 |
| `var` keyword | q03 a12 | implementer's c24 |
| unpacked beside packed, generate if | q05 a13 q12 a11 | unchanged bytes |
| interface header port over anonymous bound | a16 | yes |
| interface without instance / two instances (definition view) | i04, if04 def | yes |
| function argument / return, class property, `$bits`, function over anonymous | v25 v26 a03 a05 | yes |
| assignment pattern | v29 | yes |
| union default; anonymous enum default | f0/f1 union, a09 | implementer's c14 c54 |
| vector default, enum override | v46 | yes |
| byte / int bound (Surelog: internal error UH0703, no valid golden) | grid f*_byte f*_int, v47 | n/a |
| declaration initializer (§ tpDimInitAbstains627v) | RS/in01-in06 (u36, c23) | base's bytes |
| a child twice, elaborated: name (the landing check's u26) | RS/wo07 elab | implementer's |
| `var` keyword: the base's net form, golden's two wrappers | RS/wo10 | implementer's c24 |

## Gate prediction (written before the gate, rework)

- probe: the implementer's 36 conversions (the 35 census cases and
  v11u541repro/cases/TP/tp11_nonansi); fresh rows: the implementer's 45 and this pass's 82
  cases (127); nothing leaves EQUAL.
- surelog: no row changes.
- uhdm2rtlil: packed_array_struct and packed_struct_array_fifo convert (default and testflags);
  struct_member_typeparam_array and relayed_typeparam_dependent_default move toward golden and
  stay open.
- svtests: no row changes status.

## Gate (stages probe, surelog, uhdm2rtlil, svtests; frozen final binary)

Exit 0.

- probe: `regressions=0 conversions=36 changes=0 only-fresh=127 only-committed=0` (the 35
  census cases and v11u541repro/cases/TP/tp11_nonansi; fresh: 45 implementer cases, 82 here).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0` (packed_array_struct,
  packed_struct_array_fifo, default and testflags).
- svtests: `regressions=0 conversions=0 changes=0`.

Movers equal the prediction and the earlier verified binaries' gates. Against the second
verified binary's gate every probe and uhdm2rtlil database is byte-identical except the six new
port-axis cases (WO wo14-wo18, wo20).

## Content scan (against the control sweep of ae1472f5f)

245 pairs moved in content (127 more only in this sweep: the fresh cases), the same rows as
the earlier verified binaries' scans:

- 36 probe rows: the 36 conversions.
- 8 uhdm2rtlil rows: the 4 conversions (`idnew.py golden control ours` prints nothing; wrappers
  golden / control / ours 1/0/1 packed_array_struct, 2/1/2 packed_struct_array_fifo);
  struct_member_typeparam_array and relayed_typeparam_dependent_default (both modes) move
  toward golden and stay open: dump lines differing from golden (paths stripped) 269 control ->
  160 ours and 332 -> 200, the same as the first verified binary; `idnew.py golden control
  ours` prints nothing on any of the four (struct_member_typeparam_array: wrappers 3 / 4 / 4,
  the first verified binary 6; relayed: 4 / 0 / 2). These are the rows where a downstream
  verdict can move.
- 201 rows of path noise (ApbSlave, MiniAmiq, SeqDriver, SimpleUVM, Scoreboard, the ibex rows,
  prim_lfsr_perm, 156 sv-tests UVM / constraint / generated rows): the PRISTINE binary rerun on
  each row's own command line reads STRICT_EQUAL to the gate's database under
  `uhdm-strictcmp --canon-fullname 2`, 201 of 201. The pass does not touch them (the 174 of
  them whose bytes differ between this sweep and the previous one are all in this set).


## Landing check (master, land-change 1a)

The pass went back twice from this check before it landed; the three
readings are kept here because the measure they taught is the count
of each object key against golden and the base, not the verdict and
not the count of unreached objects.

66 held-out cells (sources under `landing/`), default mode and
`--elabuhdm`, on what the grids varied least: how the signal is read
and written (an element's member, a slice, a whole copy, a reduction,
a child's vector port and typed port), the form of the dimension's
bounds (ascending, a base of one, a parameter, `$clog2`, two and
three dimensions, one element), each fill, the default forms, and the
number of declarators, declarations, ports and instances.

1. First verified patch: 34 of 38 cells CMP_FAIL to STRICT_EQUAL, and
   in 33 of them one wrapper typespec too many (golden 1, base 1 and
   unreached, patched 2: the lookup before the var roads minted one
   and the law another). Sent back.
2. Second: the lookup no longer mints (the two WrapOnce laws) and a
   declaration with an initializer abstains; the count is golden's in
   55 of 56 cells. Two ports of one declaration (`input T [3:0] i,
   j`): golden 3, base 3, patched 4. Sent back.
3. Third (this patch): the elaborated ports of one declaration share
   one wrapper (the PortDeclShare law). On all 66 cells, both modes,
   the count of `packed_array_typespec` is golden's; no cell has more
   objects beyond golden or fewer of golden's than the head; `idnew.py`
   prints one key in one cell, u31 (a body `localparam type` over an
   anonymous struct): `struct_typespec 2:23` twice where golden has it
   once, the head's own second copy of the struct with its parent
   dropped (objects beyond golden fall 20 to 15): a residue of the
   base.

Read by verdict: 59 cells go from CMP_FAIL to STRICT_EQUAL in default
mode, 54 in the elaborated mode; none is further from golden. Not
equal after the patch, all at the head's bytes or nearer golden: a
declaration with an initializer (u36, w13: the head's bytes; w14, an
initializer beside a plain declaration: the plain one converts, the
dump order differs, objects beyond golden 24 to 20), a `$clog2`
bound (u13), a named override to another struct (u24, x04: endcol), a
generate-for (u27: the head's bytes); in the elaborated mode also a
child more than once (u26, w05, w06: name) and a package default
(u33, w09: fullname). The landing binary writes the bytes of the
verifier's final binary in all 132.

Pairs rerun: mp01 / mp02 differ in the default alone, p07 / p08 in
the dimension alone, fw01 / fw03 in one bit of the element's width,
if01 / if01m in `interface` against `module`, p05 / p06 in the type
parameter against the typedef name, wo20 / wo14 in two declarations
against one; wo14 / wo05 (two ports against one) also changes the
read; landing cells w04 / x02 (one declaration of two ports against
two declarations, the body alike) show the sharing boundary cleanly.

### The landing gate

Full gate (five stages) on the landing binary, exit 0, no regression
in any stage. Movers, as predicted: packed_array_struct and
packed_struct_array_fifo of uhdm2rtlil convert in both modes and
reach IDENTICAL downstream; 36 open probe cases convert and 127 new
ones are equal; no mover in the Surelog suite or sv-tests.

Bytes against the control sweep of the head: 2 of 1242 Surelog-suite
databases (TypeParamBitsBoundType, both modes) and 42 of 3132 of
uhdm2rtlil (21 tests, both modes; the downstream databases of the
same tests). Besides the two converted tests and the two open rows
below, 17 tests moved bytes without a change of verdict; each was
read against golden before and after by the list of all objects and
with the parent comparison: the verdict and the count of parent
differences are the same, no key golden lacks is added, the keys of
golden we lack do not rise, and the objects beyond golden FALL in
every one (packed_2d_row_single_index 37 to 14, gen_scope_numports
42 to 34, TypeParamBitsBoundType 40 to 28): the wrapper the lookup
minted for a `T [dims]` declaration and bound nowhere is no longer
minted (the two WrapOnce laws).

Content scan over the four stages that keep databases: the converted
rows, the new cases and two open uhdm2rtlil rows, both modes, toward
golden: struct_member_typeparam_array (objects beyond golden 24 to
20, golden's keys we lack 8 to 3) and
relayed_typeparam_dependent_default (21 to 15, 54 to 30; its
downstream verdict stays EQUIVALENT). No other open row moved.
