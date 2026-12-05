# v11u587repro: adversarial verification of pass 587

Verifier of r11u587 (§ foreachElabDeclTs587, § pkgShadowedTdTopOwn587).
Base de45560dc (passes 584, 585, 586 landed; 583 not). The implementer's
patch rebased onto this base by the master, applied with `git apply -3`.
Direction in every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.

## Verdict

| law | verdict | what broke | fix (switch) |
|---|---|---|---|
| § foreachElabDeclTs587 | ACCEPT-WITH-FIX | a HIERARCHICAL iterated name (`foreach (u.x[i])` over a child instance's member, `foreach (dut.d[i])` over the module's own): the drain's lookup by the bare name bound the ENCLOSING instance's declaration of `x` (VF/f09: dut's own `logic [7:0] x`, 6:3-6:14, with its range) where golden writes a hier_path with no typespec; an added object golden lacks (strict record diff 26 -> 32 lines in f09, 36 -> 42 in f37) | a `HierarchicalValue` array reference abstains (`R11V587_HIERREF_OFF`, src/StmtEmit.cpp) |
| § pkgShadowedTdTopOwn587 | ACCEPT-WITH-FIX | a wildcard import of the home package at COMPILATION-UNIT level (`import p::*;` outside any design element) is not seen by the design-import abstention: in VS/s20 the function's `slice.path` member reference moved from golden's `work@top.p::slice_t.path` (pristine equal) to `p::p::slice_t::path` | the syntax walk starts "in a design element" at the compilation-unit root, so a unit-level wildcard import abstains like one in a module (`R11V587_UNITIMP_OFF`, src/ParamEmit.cpp) |

With `R11V587_OFF` (or both R11V switches) the verified binary writes the
implementer's binary's bytes; with `R11U587_OFF` (or both R11U switches) the
pristine binary's bytes: checked on the implementer's 86 cases and on this
grid's 67 cells (every one byte-identical).

## Held-out grid axes

Written from the construct's axes before reading the implementer's cases
(`gen.py`, `run.sh`: golden, pristine and patched on each cell, strict
verdicts and strict record dumps).

§ foreachElabDeclTs587 (grid VF):
- port form: ANSI input / inout / output variable, non-ANSI input (f01,
  f03, f04, f38, f39, f40); an interface port's member (f31).
- iterated expression: plain name, two dimensions `[i,j]` (f05), skipped
  `[i,,k]` (f06), unpacked-and-packed mix (f07), a struct member `s.m`
  (f08), a hierarchical child member `u.x` with and without a same-named
  local (f09, f10), self-hierarchical `dut.d` (f37), a package variable
  `p::v` (f11), nested foreach (f35).
- declared type: type parameter packed array, typedef packed array, logic
  vector, string (f12), queue, dynamic, associative (f13-f15), typedef of an
  unpacked array (f16), `int` (f17), `reg signed` (f18), packed array of an
  enum typedef (f32), type parameter overridden by a package typedef (f33),
  width parameter (f30).
- where: always_comb, always_ff, always_latch, always @*, final (f19_*),
  nested named blocks (f20), a fork (f34), a block-local of the same name
  (f21), a task (f22), a program (f23).
- instantiation: generate-loop instances (f24), a direct instance after a
  generate-block instance (f25), two tops with different parameters (f26),
  an instance only in a dead generate branch (f27), two instances, same
  parameters (f28), a nested child with a forwarded type parameter (f29),
  two instances with different VALUE parameters (f30), an instance array
  (f36).

§ pkgShadowedTdTopOwn587 (grid VS):
- the home typedef's kind: struct with a direct vector member (s01), union
  (s02), a vector whose bound reads a package parameter (s03), an unpacked
  array (s04), an alias of a vector typedef (s05).
- what shadows it: a parameter of the same name (s06), a struct typedef
  (s07), a vector typedef (others).
- import form: `export p::*` (s08), a chain of three packages (s09), two
  packages shadowing the same name (s10), a second package importing p
  without shadowing (s11).
- who else imports the home package: a module explicit (s12), a module
  wildcard used (s13) and unused (s24), a module-header wildcard (s16), a
  compilation-unit wildcard (s14, s20, s27) and explicit (s26), a scoped use
  from a module (s15, s23), an interface wildcard without instance (s25),
  an interface explicit (s19), none (s21), a module wildcard with the
  shadowing package unused by any module (s22); a formal `input p::s_t`
  in the shadowing package (s18).

## Clauses

§ foreachElabDeclTs587:

| clause | golden evidence | result |
|---|---|---|
| binds the elaborated declaration's typespec | 27 cells of VF where golden binds the elaborated declaration: f01, f03, f04, f05, f06, f12, f16, f19_ff/final/latch/star, f20, f24, f25, f26, f28, f29, f30, f32, f33, f34, f35, f36, f38, f39, f40. Pristine binds golden's object in 0, the verified binary in 27 | kept |
| Nets before Ports | f39 (ANSI input), f38 (non-ANSI input), f40 (ANSI inout), each `T [3:0] d` with T a typedef: golden's elaborated port carries the whole `T [3:0]` (2:19-2:26 in f39), its net T (1:9-1:20); golden's reference binds T in all three, the Ports-first order would bind the port's | kept (observed in golden; Surelog's source order does not show) |
| the definition takes the first elaborated instance, depth first, instances before generate scopes | f25 (a generate-block instance with `logic [7:0]` written BEFORE a direct default instance: golden binds the default 1:33-1:44, the direct instance's); f26 (two tops, the overriding one declared first: golden binds 8:12-8:23, ours too); f30 (VALUE parameter W=8 on the first instance, default on the second: golden binds the reduced `INT:7` range 1:42-1:60); f24, f36 (generate loop, instance array) | kept |
| a hierarchical reference abstains (verifier) | f09 against f10: the same child member `u.x`, f09 adds a local `logic [7:0] x` to the parent; golden writes a typespec-less hier_path in both; the unfixed law bound the parent's `x` in f09 (f10 unchanged); f37 (`dut.d`) the same | added by the fix: abstention justified by golden (no typespec there) |
| a module process, not a subroutine | f22 (task): golden binds the elaborated 1:33-1:44, the law abstains (residue, as the implementer's FA/a02) | (A) gap, case kept |
| the symbol's parent scope is the module body | f21 (a block-local `logic [1:0] d` shadowing the port): golden binds the PORT's elaborated T 1:33-1:44 (not the local's), ours the local's 3:3-3:16 on both binaries | (A) gap, case kept |
| an elaborated instance exists | f27 (the only instance in a dead branch): golden `unsupported_typespec` 4:14-4:15, ours the bare array_typespec on both | (A) gap, case kept |
| unpacked / queue / dynamic / associative keep the drain's array arms | f07, f13, f14, f15: pristine-right, bytes unchanged | kept |

§ pkgShadowedTdTopOwn587:

| clause | golden evidence | result |
|---|---|---|
| a typedef the importing package shadows with its own typedef | s02 (union), s03 (vector, bound reads a parameter): golden reduces the bound in the elaborated listing, the law reproduces it (STRICT_EQUAL); s11 (a second importer that does not shadow) and s06 (shadowed by a PARAMETER, not a typedef): bytes unchanged and EQUAL | kept |
| abstain when a design element wildcard-imports the home package | the property golden follows is "a design element sees the home package through a WILDCARD import": e15 (interface `import p::*`, golden `work@ifc.p::slice_t.path`) against s19 (interface `import p::f`, golden `p::p::slice_t::path`; the law acts there and reproduces it); s20 (a compilation-unit `import p::*`, golden `work@top.p::slice_t.path`) against s21 (the same file without it, golden `p::p::slice_t::path`; the law acts, records unchanged); s25 (the importing interface not instantiated): golden still `work@ifc.` | kept, widened to the compilation unit by the fix |
| an enum abstains; an explicit import of the importer; a module wildcard importer (e16, s13, s24, s16) | golden reduces there too (e16 of the implementer; s13, s24, s16 NOT_EQUAL on both binaries, bytes identical) | (A) gaps, cases kept |
| the writer clause | s18 (a formal `input p::s_t v` inside the shadowing package, scoped): golden lists the elaborated `p::s_t` at the formal's 7:36-7:42 in four places, pristine 2:11-2:60, the law 7:36-7:42 (toward golden); probe v11u541 PL/pl15 (bare name: the package's own typedef) stays EQUAL in the gate | kept |

Coverage, § pkgShadowedTdTopOwn587: of the grid's shadowed cells where
golden reduces the home typedef's bound in the elaborated listing (s01, s02,
s03, s07, s08, s09, s10, s12), the law reproduces it in s02 and s03. A struct
with a DIRECT vector member (s01, s07-s10, s12) keeps `2-1` unreduced: the
law's fresh build does not reduce a struct member's own range (the
implementer's e08 reaches it only through a vector typedef member). In
those cells the law adds the elaborated struct in the weakly referenced
tail, golden's object (full dump difference s01: 92 -> 27 lines); the strict
records are unchanged. Cells where the law adds an object golden lacks after
the fix: none.

## Attack grid table (pristine -> verified; strict comparator)

Converted by the law (NOT_EQUAL or STRICT -> STRICT_EQUAL): f01, f04, f05,
f06, f12, f19_ff, f19_final, f19_latch, f19_star, f20, f24, f25, f26, f28,
f29, f34, f35, f36; s02, s03.
Toward golden, not equal (binding now golden's, first difference
elsewhere): f03, f16, f30 (the loop variable's typespec: golden keeps the
`W-1` operation, ours folds it to 7), f32, f33, f38, f39, f40; s18 (location of the formal-written `p::s_t`), s01,
s07-s10, s12 (weak tail).
Unchanged, right on both: f07, f11, f13, f14, f15, f17, f18, f23; s06, s11,
s22, s23.
Unchanged, wrong on both (residues): f08 (member `s.m`: golden hier_path),
f10, f31 (hier_path), f21, f22, f27 (gaps above); s04 (unpacked array:
golden keeps the operation, ours a folded `2-1` constant at another site),
s05 (alias: fullname), s13, s14, s15, s16, s24, s25, s26, s27.
Breaks before the fix (pristine-right or adding an object golden lacks):
f09, f37 (§ foreachElabDeclTs587), s20 (§ pkgShadowedTdTopOwn587); all three
byte-identical to pristine after the fix.
Not compiled by slang: f02 (a `var` redeclaration of a non-ANSI port), s17
(an import inside a class).

## Residues, ranked

1. A struct typedef with a direct vector member shadowed in an importer
   (s01, s07, s08, s09, s10, s12): the elaborated listing keeps `2-1`.
2. A module / unit wildcard importer of the home package (e16, s13, s14,
   s16, s24, s27): golden reduces, the law abstains.
3. A foreach in a task / function (f22) and over a block-local that
   shadows a module member (f21): golden binds the module's elaborated
   declaration.
4. Hierarchical iterated names (f08, f09, f10, f31, f37): golden writes a
   typespec-less hier_path, ours a ref_var.

## Gate

Full gate (`tests/sweep.sh`, all five stages) on the verified binary: exit 0.

    probe       regressions=0 conversions=7 changes=0 only-fresh=63
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=10 changes=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The ten uhdm2rtlil conversions are the pass's target rows
(foreach_index_signed_shift, rp32_r5p_alu, bru, mdu, wbu; default and
testflags; STRICT_NOTEQUAL type -> CMP_EQUAL). The seven probe conversions
are the implementer's predicted movers (r11u238 F/f03, r11u443 PV/pv03,
v11u443 VP/vp09, vp22, v11u510 v48, v49, v11u541 PL/pl12_scoped_use). The
63 fresh cases are the implementer's 28 and this pass's 35. The
implementer's headline numbers reproduce on this base.

## On/off scan

The implementer's `onoff.py` with the verified binary (`--pristine` the
base's build): `rows=44636 same=44523 DIFF=113 TIMEOUT=0 OFFDIFF=0`. The
switch-off identity holds on every probe case and every surelog and
uhdm2rtlil row. The corpus rows that differ are the implementer's 14 runs
(the ten target rows, foreach_comb and
foreach_typeparam_packed_array_elems in both modes). The 52 probe cases of
other passes that differ are the implementer's 52, the same list. The rest
are cases of this pass. No surelog row changes.

## Held-out sample at landing

The master ran 25 held-out cells on the axes the two grids varied least
(some kept under `cases/landing/`), each with golden, the landing build
and its output under `R11U587_OFF`, and read what the laws add.

§ foreachElabDeclTs587, the statement's context and shape: a foreach
under an `if`, a `case` item and a `for`; two foreach over one port in
one block and in two blocks; two ports; an output port in `always_ff`;
`initial`; a type-parameter element in a child instance; an element that
is a struct; two loop variables over two packed dimensions. In these 11
cells the iterated reference binds the typespec golden binds
(`f15_two_dims_both` read object by object: golden's reference points at
the typedef's `logic_typespec (T)`, ours pointed at a bare
`array_typespec` before and at golden's object after). Not reached,
bytes unchanged: a localparam array (`f08`), an unpacked array of a
typedef (`f09`), a foreach in a module's function (`f12`). One cell is
not legal for slang and was dropped.

§ pkgShadowedTdTopOwn587, what the shadowing package holds: nothing more
(`s01_base`), a function with a bare formal of the shadowing type
(`s02_bare_formal`: with `s01_base` the pair of the writer clause, one
property apart; golden lists the same objects in both and the landing
build writes golden's whole line set in both), a bare local variable in a
function, a bare localparam, the typedef before the import, the importer
used nowhere, a second typedef of the home package that is not shadowed,
another typedef of the home package used by the importer, a third
package importing the shadower, an explicit import beside the wildcard.
In 8 of 10 cells the law acts and every object it adds is golden's (5
reach golden's whole line set); 2 do not change. Read object by object
where a line count moved away from golden's: `s07_two_typedefs_one_shadowed`
(the fresh member typespecs of the shadowed typedef are golden's, bound
unreduced as golden's are; they stand after the unshadowed typedef's
group where golden has them before it, and the unshadowed typedef's own
bound is reduced on both binaries where golden keeps `3-1`: older
residues) and `s09_other_td_used` (golden against the switched-off
output 130 differing lines, against the landing build 27, all in the
importer's parameter typespec, the same on both binaries).
