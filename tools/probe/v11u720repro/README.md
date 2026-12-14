# Pass 720, verifier (v11u720repro)

Base f56c573e8 (Surelog and UHDM v1.96). The implementer's tree was
verified in place: its patch applied, its binary (rebased) frozen; the
pristine binary is the base's.

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § ifcOwnImpTdNameMerge720 | R11U720_IFCTDMERGE_OFF | ACCEPT (one pair replaced) |
| § ifcStructArrTdEndMove720 | R11U720_IFCTDEND_OFF | ACCEPT (one pair replaced) |
| § ifcDefCaPatternRebind720 | R11U720_IFCPATREBIND_OFF | ACCEPT |
| § ifcElabStructElemSecondInst720 | R11U720_IFCELEMSITE_OFF | ACCEPT-WITH-FIX (§ ifcElemAliasInnermost720v; one pair replaced) |
| § ifaceBoundLeafSharedLast720 | R11U720_BOUNDLEAFSHARE_OFF | ACCEPT-WITH-FIX (§ ifaceBoundLeafDeclLast720v, § ifaceBoundLeafGenAbstain720v, § ifaceBoundLeafArrayHome720v) |

The target row uhdm2rtlil iface_port_elab_array_count reads uhdm-cmp
equal and STRICT_EQUAL in both modes on the verified binary (1058 and
968 objects).

## The master's items

1. **t03, the 19 references under a constant.** Keyed by name, parent
   chain and actual (idlist keys a reference with an empty name, so the
   key `ref_typespec ^constant` mixes two kinds):
   - golden has 12: one per instance of `d0`/`d1` × `bs`/`bm`/`bp` ×
     field path, named `req_s_dly` (DLY) and `req_s_w` (W), actual the
     member's int_typespec, under the range of the first array of the path;
   - the patched binary writes those same 12 (name, parent, actual), in
     both modes;
   - the other 7 are the base's (base 7, the same 7): the param_assign
     constants of `bl`, `u1.man`, `t2.sub` in `d0` and `d1` and of `d1`
     itself, typed `p::cfg_t`. Golden has none of them. They are not this
     law's (the param_assign writer).
   - The words of the law, read on t03: one leaf per instance AND field
     path (the map key is scope + path); the name is the last array that
     reads THAT path; the header-parameter override `#(.CFG(CP))` counts
     as a parameter (golden types `bp` too); the second `dut` behaves like
     the first; inline-pattern (`bl`) and no override (`bd`) stay untyped
     in golden and in ours.
   - "the last array written" broke on my grid: see the fixes.
   - The 825 golden objects still missing (base 830): (1) per-use copies
     of the package struct `p::hsk_t` (186 typespec_members, 186
     int_typespecs, 108 struct_typespecs under references); (2) the
     parameter values kept as pattern operations under param_assigns (22 +
     12 operations, 14 constants, 14 parameters); (3) bit-select index
     constants parented at the bit_select (14). All in the base.
2. **t01, the order law.** Golden's listing under the definition and
   under `b0`: `aa_t ab_t b_t c_t d_t k_t m_t zz_t`, then `pa`, `pb`.
   The patched binary writes exactly that in both modes (base: own `ab_t
   d_t k_t` first). Two packages: one list, not per package; the enum
   `k_t` is placed by its name (its enum_consts stay under it); the
   module control `mod_ctl` keeps the base's bytes. Byte order: grid A
   a01 (`Zed_t` before `alpha_t`, golden and ours) against a02 (`zed_t`
   last). Body imports interleaved with own typedefs (a05), three
   generate-for instances and a generate-if (a03): golden's order. A
   repeated name (a04): golden keeps one entry; the law abstains.
3. **t02, the typedef's end.** Per typedef, golden = patched in the
   definition and both instances: `req_t` 2:11-4:25 (the second
   declarator `rb [3]` on the line), `rsp_t` 5:11-7:15 (the FIRST
   dimension `[2]` of `sa [2][0:N]`), `last_t` 12:11-13:16; the union
   `u_t` and the enum `e_t` keep their span in golden and ours (the law
   is struct-only and golden agrees); `mreq_t` (module) and `pk::preq_t`
   unchanged. My grid B: an array then a scalar (b01: the array's
   dimension stands), an array inside a generate block of the interface
   (b04: not counted, golden agrees), a dimension on the next line (b05),
   two dimensions and a second declarator (b09), a typedef of the struct
   (b02: golden moves the alias's object), a net array (b06), three
   generate-for instances (b08), an uninstantiated interface (b10). No
   span golden does not write. Remaining differences there (b05, b09:
   the elaborated struct_net's end spans every dimension, golden's the
   first) are the base's.
4. **t04, the pattern rebind.** All 18 ref_objs of the definition's
   cont_assigns bind golden's objects in both modes (the base bound 9
   to the definition nets): nested tagged, positional in positional,
   `default`, tagged holding `default` and a concatenation, array element
   target, whole-struct copy. The elaborated view's remaining
   STRICT_NOTEQUAL fullname: the instances' cont_assign of `dflt = '{default:
   '0}` is missing in ours (golden `work@top.f0.dflt`); the base's.
   Grid C: conditional of patterns, a parameter in a pattern, a cast
   pattern inside a concatenation, an index-keyed array pattern, three
   generate-for instances: STRICT_EQUAL in both modes.
5. **Tnoc.** Only § ifcOwnImpTdNameMerge720 moves it: with
   `R11U720_IFCTDMERGE_OFF=1` the verified binary writes the base's bytes
   in both gate modes (cmp). The moved places are the Typespecs listings
   of `tnoc_flit_if` (2452 listings: the definition and every instance
   and view) and `tnoc_types` (68). Read with a small reader of the
   database: in both modes all 2520 moved listings now equal golden's,
   the base's equalled none. Three of them: `work@tnoc_flit_if` golden
   `tnoc_pkg::tnoc_burst_type tnoc_common_header tnoc_flit
   tnoc_pkg::tnoc_flit_type ...`, base `tnoc_common_header tnoc_flit
   tnoc_pkg::tnoc_burst_type ...`, patched = golden; `work@tnoc_types`
   golden interleaves `tnoc_pkg::tnoc_burst_type` after
   `tnoc_burst_length`, base put the package's six at the end, patched =
   golden; `work@tnoc.receiver_if[0]` as the definition. An order law
   leaves the order-free distance unchanged, which is why the
   implementer saw no distance move.
6. **The old probe conversions.** r11u134 td12, r11u224 ij14, v11u224
   ib03 (and the residue v11u224 ix01, the same interface) move from
   STRICT_NOTEQUAL endline to STRICT_EQUAL in both modes: the struct
   typedef's end in an interface (§ ifcStructArrTdEndMove720). Every other
   case of r11u134repro, r11u224repro, v11u224repro (356 cells): bytes
   unchanged; ld03/ld04 slang rejects with both binaries, six cells
   Surelog rejects.
7. **Passes 711 and 624.** Every case of r11u711repro, v11u711repro,
   r11u624repro, v11u624repro (405 cells, both modes): bytes unchanged on
   the implementer's and on the verified binary.
8. **The B pairs.** Rerun in both modes. t01/t02, e01/e02, p01/p02,
   s01/s02, s03/s04: one property each, golden differs. Replaced: t03/t04
   (header against body import, three typedefs against one, other names)
   by grid A a01/a02; e03/e01 (also adds a plain declaration) by K
   k02/k01; e06/e05 (also changes the override) by M m02/m01.
9. **Switch-off identity.** `R11U720_OFF=1 R11V720_OFF=1`: the base's
   bytes on 856 cells × 2 modes (the pass's cases and residues, my grid,
   the master's four cells, the cases of items 6 and 7; ld03/ld04 slang
   rejects), on the 140 uhdm2rtlil rows whose dut.sv declares an interface
   (both gate flag sets; 10 more slang rejects with both binaries) and on
   Tnoc (both gate modes). Sv-tests rows: by the gate and the scan only.
   `R11V720_OFF=1` alone: the implementer's bytes
   on the same cells. Each switch alone moves only cells of its own law
   (per-switch table in the scratch run; my four switches move 10, 4, 2
   and 1 cells, all of their own family).
10. **The gate**: below.

## What broke and the fixes

All in § ifaceBoundLeafSharedLast720 and § ifcElabStructElemSecondInst720;
each break is a reference with a name or a target golden does not write.

- **The name is the last DECLARED array, not the last written.** The
  implementer's modport rename names the leaf after a struct-array
  modport member whenever there is one. Golden names it after the
  interface's last declared array that reads the path, modport member or
  not, struct arrays by their bare name, others by the view's full name
  (H h01/h02: modport order does not count; h03/h04: declaration order
  does; h07/h11: an array outside the modport counts; F f03, f06, f08).
  Implementer: `sa` where golden writes `work@top.u.r.pa`. Fix
  § ifaceBoundLeafDeclLast720v (`R11V720_LEAFDECLLAST_OFF`): TypeEmit.cpp
  records the last declarator of the path and whether it is a struct
  array; ModuleEmit.cpp names the leaf after each modport view is
  written. 8 cells convert to STRICT_EQUAL.
- **Generate blocks.** An instance in a generate block (if or for,
  consumer beside or not, home only): golden's range leaf is untyped (its
  references stand under the param_assign's pattern). Implementer: typed
  leaves (3 in f04, 1 in n03, n05, n06). Fix § ifaceBoundLeafGenAbstain720v
  (`R11V720_LEAFGEN_OFF`): the law abstains; the base's bytes there.
  Pair N n07 / n06.
- **Interface instance arrays.** A view of `b[0]` does not name the
  leaf: golden `work@top.b[0].pb`, the implementer `sa`. Fix
  § ifaceBoundLeafArrayHome720v (`R11V720_LEAFARRAY_OFF`): the element's
  own name. Pair N n01 / n02; f05 now has golden's two names.
- **Element typed by a typedef of a typedef.** The second instance's
  element bound `alias_t`'s object; golden binds `msg_t`'s (2:11-2:55).
  Fix § ifcElemAliasInnermost720v (`R11V720_ELEMALIAS_OFF`): the innermost
  alias's declaration is looked up. Pair M m02 / m03. The FIRST instance
  binds `alias_t` in the base already (residue, not this pass's).

## Residues (ranked)

1. Positional override `#(C1)` (F f02, E e02): golden types the shared
   leaf; the law abstains (base bytes).
2. A modport view's array bound written `[N]` (E grid: `pb [CFG.HSK.DLY]`):
   golden shares the leaf over all three arrays and names it by `pb`; the
   law abstains (its bound check reads range selects only).
3. Generate blocks (N n03, n05, n06, F f04): golden types the
   param_assign pattern's leaves, the base does not.
4. Instance arrays (N n02, F f05): CMP_FAIL elsewhere (base).
5. A repeated typedef name in an interface and its package (A a04).
6. The first instance's element through an alias (M m03, D d04): base.
7. The elaborated struct_net's end (B b05, b09), the instances'
   `dflt` cont_assign (master t04): base.

## Grid axes

Where the construct stands (module body, generate-if, generate-for,
instance array, uninstantiated interface, interface generate block);
number of instances (1, 2, 3, 5 in the master's t03) and views (none,
one, two modports, consumer before or after); override form (named
localparam, header parameter, package parameter, positional, inline
pattern, none); declaration order against modport order; array forms
(`[0:N]`, `[N:0]`, `[N]`, two dimensions, two declarators, a dimension
on the next line, packed plus unpacked, net array); element type (own
struct, alias of it, package struct); typedef names (capitals, shadowed,
interleaved over two packages); pattern forms (named, positional,
default, replication, index keys, cast in a concatenation, conditional,
part-selects, a parameter). Every cell legal for slang and Surelog in
both modes (seven cells first read through a hierarchical member select
that Surelog's elaborated mode rejects were rewritten; two cells slang or
Surelog rejects were removed).

Coverage of § ifaceBoundLeafSharedLast720 with the fixes: of the 33
cells (pass cases, my grid, the master's cells) where golden types a
range leaf, the verified binary writes golden's leaves (name and actual,
every one) in 26, in both modes; the 7 others are residues 1 and 2
(f02 and e02 positional, e03 e05 e06 e07 e08 the `[N]` bound).

## Gate prediction (written before the gate)

- probe: conversions r11u134 td12, r11u224 ij14, v11u224 ib03; new
  cases r11u720repro (22) and v11u720repro (30) ONLY_SWEEP; regressions 0.
- surelog: no verdict mover; Tnoc content moves (both modes), toward
  golden.
- uhdm2rtlil: iface_port_elab_array_count converts in both modes.
- svtests: no verdict mover; content may move in rows whose interfaces
  wildcard-import packages and declare their own typedefs, or declare
  arrays of their own struct typedefs.

## Gate and content scan

Gate on the verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`,
exit 0:

- probe: `regressions=0 conversions=3 changes=0 only-fresh=52`
  (CONVERSION r11u134 td12, r11u224 ij14, v11u224 ib03, STRICT_NOTEQUAL
  endline -> EQUAL; only-fresh: the 22 cases of r11u720repro and the 30
  of v11u720repro);
- surelog: `regressions=0 conversions=0 changes=0`;
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`
  (iface_port_elab_array_count default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL);
- svtests: `regressions=0 conversions=0 changes=0`.

The movers are the predicted ones, no other.

Content scan against the control sweep of the base (exit 1, content
moved: 60): 52 ONLY_SWEEP (the pass's new cases); the three probe
conversions (STRICT_NOTEQUAL endline against the control's bytes, the
end move); uhdm2rtlil iface_port_elab_array_count in both modes (the
conversion); Tnoc in surelog default and testflags and the sv-tests
generated tnoc row (NOT_EQUAL against the control): § ifcOwnImpTdNameMerge720
alone, 2520 Typespecs listings of `tnoc_flit_if` and `tnoc_types` per
database, every moved listing now equal to golden's order and none
before (the sv-tests row stays DIFFERENT on decompile, the base's
divergence); r11u123canon t07_nested_struct_dag16 RAW_STRICT_EQUAL: no
interface, no law of the pass fires, the verified binary's own rerun
equals the pristine binary's bytes, so the control and the gate differ by
run-to-run order only. Nothing else moved.

No independent verifier other than this one ran.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 714 to 718
(`src/law/LawState.h` merged by hand: every pass's block is
present), against that head's binary. Four held-out cells
(`landing/t01` to `t04`) and the 18 cases of the nine clause
pairs, both modes; every run exits 0, every cell is legal for
both tools in both modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| t01 two imported packages, own typedefs whose names interleave | 89 to 89 (19 to 19; 10 to 10): the listing's order moves to golden's | 94 to 94 (20 to 20; 6 to 6) |
| t02 struct, union and enum typedefs with array declarators | 316 to 232 (36 to 36; 18 to 18) | 366 to 280 (42 to 42; 22 to 22) |
| t03 five instances, two field paths, two consumers | 6360 to 6042 (830 to 825; 107 to 86) | 6302 to 5964 (816 to 811; 109 to 88) |
| t04 nested patterns in continuous assignments | 166 to 86 (16 to 16; 0 to 0) | 140 to 78 (14 to 14; 0 to 0) |

Named count. t03: the reference under a constant reads 19 where
golden has 12 and the base 7: the nineteen are golden's twelve
(one leaf per instance and field path) and the base's seven
references of the parameter assignments' constants, which another
writer makes (item 1 of the verification).

B pairs: the first case of every pair converts (STRICT_EQUAL in
both modes); the second keeps the base's verdict or converts with
it (§ ifaceBoundLeafDeclLast720v and
§ ifcElabStructElemSecondInst720, whose two sides are both the
law's ground), and for § ifaceBoundLeafArrayHome720v,
§ ifaceBoundLeafGenAbstain720v and § ifcElemAliasInnermost720v it
is the residue side of the clause: nearer than the base and not
equal. No new object key without a parent; no cell further from
golden.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil iface_port_elab_array_count converts
(default and testflags) and its downstream row goes from
EQUIVALENT to IDENTICAL; three old probe cases convert (r11u134repro
td/td12, r11u224repro IJ/ij14, v11u224repro IX/ib03: the end line
of an interface's struct typedef); 52 new probe cases, all EQUAL;
Surelog and sv-tests: no mover. Content scan against the sweep of
the previous head: the row, the three probe cases, the new cases,
and three databases of open rows that move by the order of an
interface's typedef listing to golden's order and stay not equal
(Surelog Tnoc in both modes and the sv-tests tnoc row: item 5 of
the verification).
