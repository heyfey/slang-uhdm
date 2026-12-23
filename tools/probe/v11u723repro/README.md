# Pass 723 (verifier)

Adversarial verification of r11u723 (laws § boundCallLeafSubInt723,
§ enumArrTwinElemCopy723, § elabStructArrPatKept723), on the base of the
pass, with pass 721 read from its patch (721 lands first).

Verdict: § boundCallLeafSubInt723 VERIFIED (clauses re-paired on golden);
§ enumArrTwinElemCopy723 VERIFIED (naming attack refuted on the comparators);
§ elabStructArrPatKept723 VERIFIED WITH FIXES (three abstentions below).
enum_funcsized_member_replication and loopvar_param_struct_elem_guard read
CMP_EQUAL and strict equal in both modes (default, testflags) on the
verified binary.

## Fixes (each under its own switch)

- § structArrOwnTdAbstain723v (`R11V723_OWNTD_OFF`, ParamEmit.cpp): a MODULE
  parameter written `T [r]` over a struct or union typedef of that same module
  (not an alias of another typedef) is structArrPatKept721's ground; the
  predicate is 721's clause for clause, so the two laws never both fire.
  Case O/o01 (and the implementer's L/l19).
- § structArrPatFormAbstain723v (`R11V723_PATFORM_OFF`): the law keeps a
  pattern only when every element is itself a pattern (by name or by
  position) or the pattern is one `default:`. Elements written as plain
  values (FM/fm01 header union, fm02 package union, fm03 module localparam;
  golden's kept operation has no size, its constants hang at the operation,
  in an import copy no typespec reference and source order) and index keys
  (FM/fm04: golden names the key references `<inst>.<key>` and puts the
  element under its tagged_pattern) are shapes the law did not write: the
  implementer's binary wrote them wrong (x01 to x04 of the scratch grid).
- § structArrReadersAbstain723v (`R11V723_READERS_OFF`): the law abstains
  when the parameter is read, in its own scope and its generate blocks, by a
  child's parameter override (whole `.CP(P)` or selected `.S(P[k])`), by a
  parameter whose initializer is the bare name (a relay), or whole by a port
  connection. Golden substitutes the kept pattern into such a reader (an
  operation clone named by the reader, tag typespecs at their references,
  member constants reparented at the reading operation) or keeps the
  reference; with the pattern kept the reader came out named by the source
  instance (RD/rd03, rd04), unbound (RD/rd01: the struct_alias_array_pattern
  slip, `ref_obj AddrMap 30:55`) or with constants reparented wrong (RD/rd06:
  the genvar_param_slice_by_struct_array_member slip, constants
  24:36/24:49/25:36/25:49).

Tried and withdrawn: a rename of the enum copy's base reference to
`<pkg>::<typedef>.<enum>` (the name the first dump line of golden shows):
strictcmp reads the implementer's names equal on every path it compares
(A/a24 to a29, N/k1 to k7) and reads the rename STRICT_NOTEQUAL fullname on
nine paths of a24; the implementer's naming stands.

## Overlap with pass 721

721's structArrPatKept721 keeps the pattern of a module parameter over the
module's own struct typedef; 723's law keeps the import copy and the module's
own parameter over a package typedef. Where both predicates meet (a module
parameter `T [r]` with T the module's own typedef) 723 now abstains
(structArrOwnTdAbstain723v). Hand-merge places for the master:
- ParamEmit.cpp, the fold chain arm of `!([&] { ... structArrKept723 ... })`:
  721 inserts its own arm in the same chain; keep both, 721's first.
- ExprEmit.cpp: 721's generic struct-array operand order and element size
  (structLevelOrder721 with its keep/aggregate helpers) act on any kept
  packed-struct-array pattern, so they will also act on 723's kept patterns
  after the merge (an ascending range, L/l13, is the place to watch): rerun
  tests/probe/r11u723repro and tests/probe/v11u723repro on the merged binary.
- A qualified `p::info_t [1:0]` header parameter (scratch c0.CP 6:23): the
  located packed_array_typespec is fixed by 721's qualStructArrUnloc721, not
  here.

## Master's items

1. z03 (cell runner, default mode; elaborated the same): golden-ours idlist
   distance base 1319, implementer 1106, verified 1235; keys above golden
   base 78, implementer 85 (24 key counts above both golden and base),
   verified 72 with none above both.
2. Slips: struct_alias_array_pattern implementer 196 -> 165 with one key
   above both (`ref_obj AddrMap 30:55`); verified bytes identical to the base
   (196). genvar_param_slice_by_struct_array_member implementer 730 -> 518
   with four keys above both (the constants); verified 730 -> 599, none above
   both.
3. z04: the three importing instances' `Info` listings (w0, w1, e0) go from
   263 to 0 differing lines each against golden; Pos (positional element
   patterns) and Vec are untouched (implementer's abstention); the rest of
   the distance (481 -> 316) is struct copies under typespec members, the
   same in base and ours.
4. z02: enum copy names. See the naming section below.
5. z01 / the bound law: a09/a10 is no boundary (golden INT on both). Golden
   pairs found: B/b02 (`M = W*2`, INT, the law fires) against B/b11
   (`M = W+1`, UINT, the law does not fire) and B/b04 (`M = W`, UINT). The
   first place of `[M:1]` in b02 (and b03, b17 to b21) is UINT in base and
   ours where golden writes INT: a gap of the base the law does not claim.
   Residue B/b24 (`M = -W+12`).
6. Neighbouring passes (646, 649, 658, 663, 716; tests/ and tools/; both
   modes): see Grids.
7. B pairs: see CLAUSES.
8. Switch-off identity: see Switches.
9. Gate: see Gate.

## Grids

Cell runner, both modes (default `-parse` / `--single-unit --nobuiltin`, and
`-elabuhdm` / `--elabuhdm`), base against verified:
- The implementer's cases (tests/ and tools/ of r11u723repro) plus N/k1 to
  k7: no regression; conversions default 26 cells, elaborated 21. Every
  tests/ case STRICT_EQUAL in the default mode; in the elaborated mode L/l01,
  l03, l08, l12, l16, l20 read STRICT_NOTEQUAL fullname, bytes identical to
  the implementer's (not a gate mode).
- Attack grids (scratch: Z master cells, R row copies, I/M/V/X law 3, B law
  1, N law 2; 69 cells): no regression, no key above both golden and base on
  any cell (the implementer's binary had such keys on x01 to x04, i3, m1, m3,
  v02, i7c, z03, the two row copies and the relay l21). Conversions: i7,
  i7b, x05, x11, x15 (both modes), the six L cases (default), n01, n02.
- Neighbouring passes 646, 649, 658, 663, 716 (tests/ and tools/, 1036
  cases, both modes): no regression, no conversion; 237 cases a mode change
  bytes, every one at the same or a nearer idlist distance with no key above
  both golden and base (the enum copy of a package packed-array-of-enum
  typedef). One tools/ case (v11u646 landing e11) has no golden (Surelog
  fails), the same on both binaries.

Enum copy names (item 4). On the 17 probe cases the implementer named
(r11u646 EA/ea10, ea15; r11u658 A/a48, a53; r11u716 A/a36; v11u646
E/enum_otherpkg_import, mod_var_import; v11u658 B/b74, b75, b77, b90, b91,
b92, b93, b95, b97, b102) golden's dump names the copy's base reference by
its own parent chain (`work@dut.regs::slots_t.regs::op_e`,
`p::arr_t.p::e_t`, `p::p::arr_t::q::e_t`, `regs::regs::slots_t::ops::op_e`);
ours repeats the listing's name (`work@dut.regs::op_e`, `p::q::e_t`,
`regs::ops::op_e`), one object more than golden writes it. strictcmp reads
all 17 STRICT_EQUAL on base and verified (canonical in-copy names), and a
rename to the chain name read STRICT_NOTEQUAL on A/a24 (nine paths where
golden's own object carries the listing's name): a dump-only residue, not
fixed. z02 (master's cell) is CMP_NOTEQUAL on base and verified for other
causes first (idlist 649 -> 640, no key above both).

## Switches

Byte identity (md5 of the database, both modes, `--nobuiltin`):
`R11U723_OFF=1`, and the three switches of the implementer together, equal
the base's bytes; `R11V723_OFF=1`, and the three verifier switches
together, equal the implementer's binary's bytes. Run over the pass's
cases (tests/ and tools/ of both pass directories), the attack grids, the
master's cells and 89 uhdm2rtlil rows that hold a packed array of an enum,
struct or union typedef (found through scripts/fence.py): 230 cells x 2
modes, no exception, no crash (exit statuses equal on every binary). Each
switch alone moves only the cells its trace names: BOUNDCALLINT the A
bound cases, B/b02, z01 and enum_funcsized_member_replication; ENUMARRCOPY
the A and N enum cases; STRUCTARRPAT the L, E and kept cells; OWNTD L/l19,
O/o01 and pattern_index_key_struct_array; PATFORM FM, x01 to x04 and z03;
READERS RD, l21, the reader cells, both row copies and
genvar_param_slice_by_struct_array_member.
Over the 1036 neighbouring cases (both modes): `R11U723_OFF=1` and the
implementer's three switches give the base's bytes, `R11V723_OFF=1` the
implementer's; no exception. STRUCTARRPAT moves four of them (r11u663
L/l01_pkgarr_import, r11u716 B/b02_pkg_struct_arr, B/b04_alias_struct_arr,
v11u649 residue P/p_sarr_pos_np), all CMP_NOTEQUAL on both binaries and
nearer golden (idlist 80 -> 59, 60 -> 39, 84 -> 63, 82 -> 61), no key above
both; ENUMARRCOPY moves the enum cases; the verifier switches move none.

## Predicted movers of the gate

- uhdm2rtlil: enum_funcsized_member_replication and
  loopvar_param_struct_elem_guard to EQUAL, both modes (conversions=4);
  no regression.
- surelog: none.
- probe: the cases of tests/probe/r11u723repro and tests/probe/v11u723repro
  only-fresh, all EQUAL; no regression.
- svtests: none.
- Content scan against the control: the new cases; the two conversions;
  genvar_param_slice_by_struct_array_member (both modes, nearer golden, no
  slip); the 17 probe cases of passes 646, 658 and 716 named by the
  implementer (fullname of the enum copy's base reference, still EQUAL); the
  two known exceptions (r11u123canon t07_nested_struct_dag16, surelog Tnoc).
  struct_alias_array_pattern and pattern_index_key_struct_array do not move.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit status 0:
- probe regressions=0 conversions=0 changes=0 only-fresh=32 (the cases of
  both pass directories as they stood then, all EQUAL);
- surelog regressions=0 conversions=0 changes=0;
- uhdm2rtlil regressions=0 conversions=4 (enum_funcsized_member_replication
  and loopvar_param_struct_elem_guard, both modes);
- svtests regressions=0 conversions=0 changes=0.
As predicted. The cases T/t1 to t3 were added after the scan (below); the
probe stage was run again on the same binary: exit status 0,
regressions=0 conversions=0 changes=0 only-fresh=35, all EQUAL.

## Content scan

Against control 47ea8dc78: content moved 58; 32 ONLY_SWEEP (new cases);
r11u123canon t07_nested_struct_dag16 RAW_STRICT_EQUAL (known); the 17 probe
cases of passes 646, 658 and 716 (STRICT_NOTEQUAL fullname against the
control, EQUAL to golden in the gate; names in Grids); the two conversions,
both modes; genvar_param_slice_by_struct_array_member, both modes (idlist
730 -> 599, no key above both golden and base); and Tnoc: surelog both modes
and the sv-tests tnoc database, NOT_EQUAL against the control.

Tnoc was not predicted. It is § boundCallLeafSubInt723 (18 firings, the only
law of the pass the trace shows there; `R11U723_OFF=1` gives the control's
bytes, the run is deterministic): `tnoc_flit_data
header_flit_data_buffer[HEADER_FLITS-1]` in tnoc_packet_deserializer.sv
with `HEADER_FLITS = get_header_flits(PACKET_CONFIG)`, inside a generate
block; the bound's constant goes from UINT:1 size 32 over the whole bound to
INT:1 size 64 at HEADER_FLITS's span. Golden on the same shape (cases T/t3,
generate block, and T/t1, module level): INT at H's span; the base read
CMP_NOTEQUAL on both, the verified binary STRICT_EQUAL in both modes. So the
row moves toward golden on the law's own ground (the row stays open for
other causes); it was not read on the row's own golden (290 MB).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 719 to 722
(`src/law/LawState.h` merged by the resolver: every pass's
block is present; in `src/ParamEmit.cpp` pass 721's functions and
this pass's reader walk were inserted at the same place and both
are kept, 721's first), against that head's binary. Four held-out
cells (`landing/z01` to `z04`) and the 10 cases of the five clause
pairs, both modes; every run exits 0, every cell is legal for
both tools in both modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| z01 range bounds read from parameters set by calls, quotients, sums and products, in a package, a header and a body | 525 to 511 (87 to 87; 44 to 44) | 555 to 541 (94 to 94; 41 to 41) |
| z02 package array-of-enum typedefs, importers by wildcard, by name and none, a second package | 2470 to 2468 (240 to 231; 409 to 409) | 2476 to 2474 (240 to 231; 401 to 401) |
| z03 header parameters over a package struct, a union and a typedef-named array, three instances with overrides, a relay, a child | 7995 to 7533 (1230 to 1152; 67 to 61) | 8139 to 7677 (1242 to 1164; 70 to 64) |
| z04 readers of a package struct-array parameter: wildcard and explicit importers, a qualified reader, two instances | 2801 to 1902 (430 to 268; 51 to 48) | 2866 to 1971 (440 to 278; 50 to 47) |

No key above golden's and the base's count in any cell; no cell
holds fewer of golden's objects than the base.

B pairs: the law's side of every pair converts in default mode
(STRICT_EQUAL) and, but for § elabStructArrPatKept723's first
case (STRICT_NOTEQUAL fullname, the named residue), in the
elaborated view; the abstention sides of
§ structArrPatFormAbstain723v and § structArrReadersAbstain723v
keep the base's bytes.

The 64 cases of the pass on the merged binary against the
verifier's binary (which lacks passes 719 to 722), both modes: 56
are byte-identical; eight move, all nearer to golden, by pass
721's laws meeting this pass's kept patterns: the residue cases
L/l13, L/l18, L/l19 and O/o01 read STRICT_EQUAL in default mode
(l13 and l18 STRICT_NOTEQUAL fullname in the elaborated view),
L/l02, RD/rd01, RD/rd03 and RD/rd04 stay not equal at a smaller
distance.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil enum_funcsized_member_replication and
loopvar_param_struct_elem_guard convert (default and testflags);
the downstream row of loopvar_param_struct_elem_guard goes from
STATUS_DIFF to IDENTICAL; 35 new probe cases, all EQUAL; Surelog
and sv-tests: no mover. Content scan against the sweep of the
previous head: the two rows and the new cases; the 17 probe cases
of passes 646, 658 and 716 named in item 4 (the enum copy's
base-reference name; all still EQUAL to golden); the open
uhdm2rtlil row genvar_param_slice_by_struct_array_member in both
modes, which moves toward golden (730 to 599 object keys, none
above golden and the base) and stays not equal; the open Surelog
row Tnoc in both modes and the sv-tests tnoc database, where
§ boundCallLeafSubInt723 writes the bound of
`header_flit_data_buffer[HEADER_FLITS-1]` (18 constants) as INT
at the parameter's span. The key distance of Tnoc to golden is
unchanged (1097091; the key holds the constant's start position,
which does not move), so the row's move is judged by the
verifier's cells of the same shape (T/t1 at module level, T/t3 in
a generate block: golden writes INT there, the base reads
CMP_NOTEQUAL and the landing binary STRICT_EQUAL in both modes);
the row's own golden was not read at these 18 constants before
the landing (its dump runs for more than an hour).

### The row's own golden, read after the landing

The dumps of the Tnoc row (Surelog suite, default mode) finished
after the landing: golden holds 18 constants at 75:65 to 75:77 of
tnoc_packet_deserializer.sv, each `INT:1`, `vpiSize:64`,
`vpiDecompile:1`, `vpiConstType:7`; the landing database holds the
same 18 constants with the same four fields. On this row
§ boundCallLeafSubInt723 writes golden's bytes.
