# v11u581repro — verification of pass 581 (r11u581repro)

Verifier of pass 581.  Base: the pushed branch head, which holds passes 579
and 580 (the implementer's base did not).  The implementer's patch applied
as it was (`git apply -3`, clean), built, reproduced, attacked with a
held-out grid built from the construct's axes before the implementer's
cases were read, fixed, gated.

Direction everywhere: LHS, `-` = golden (Surelog v1.92); RHS, `+` = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict
differs; NOT_EQUAL = uhdm-cmp differs.  Every cell below was run with
`--single-unit --nobuiltin` (as the probe gate runs a case) by
`grid2.sh <cases> <work> <binary>...` (Surelog once per case, then each
binary; `files` beside a `dut.sv` lists a multi-file case's sources).

## Verdict

| law | switch | verdict |
|---|---|---|
| § unitTdPkgBoundKept581 | R11U581_UNITTDPKG_OFF | **ACCEPT-WITH-FIX**: two places where the law acted and golden does not; fixed under R11V581_NONANSI_OFF and R11V581_UNITTWIN_OFF (both also dropped by R11U581_OFF and by R11V581_OFF) |

## Reproduced

- The implementer's 34 cases (tests/probe/r11u581repro/cases) on the binary
  built here: 23 EQUAL that were NOT_EQUAL (UT ut01-ut21, PR p1_pkg,
  p2_import), 5 STRICT_NE that were NOT_EQUAL (p4_net, p5_ifnet, p5_ifvar,
  p6_subnet, p7_vararr), 6 EQUAL controls unchanged (CT ct01-ct03, PR
  p1_lit, p2_unitparam, p3_pkgtd).  Its 18 residues
  (tools/probe/r11u581repro/cases/RS) NOT_EQUAL as reported.  28 of 34 move,
  as reported.
- Switch-off identity: on all 179 cells of this pass (the implementer's
  cases and residues, the held-out grid), `R11U581_OFF=1` and
  `R11U581_UNITTDPKG_OFF=1` on the verified binary write the pristine
  binary's bytes (0 differ); `R11V581_OFF=1` writes the implementer's
  binary's bytes (0 differ).
- The implementer's pairs, `diff`ed and rerun on golden: every pair of its
  table differs in the stated property alone (PR/p3_pkgtd adds the package
  wrapper and the `import` the property needs).  p7_vararr had no pair:
  given below (V/v17_pkarrvar against V/v18_pkarrnet).

## What broke, and the fixes

1. **Non-ANSI port typed by a separate body declaration** (`output b;
   word_t b;`, `output b; wire word_t b;`).  Golden keeps the tree in the
   listing only (one unbound reference); the law kept it in two more copies
   (the port's copies in both views; those copies are built outside the
   elaborated-body path, so the body-variable abstention did not see them).
   Pair: tests/probe/v11u581repro/cases/N/n1_portdecl (`output word_t b;`,
   golden keeps, the law EQUAL) against
   tools/probe/v11u581repro/cases/N/n2_redecl_var (`output b;` + `word_t
   b;`): unbound refs golden 1, law 3, verified 1; N/n3_redecl_net the
   same.  Fix (src/TypeEmit.cpp, at the law's predicate,
   `R11V581_NONANSI_OFF`): abstain for a variable or net of an instance
   body that is the internal symbol of a port and is not declared by port
   syntax.  Residue: N/n4_redecl_varkw (`var word_t b;`): golden keeps 2,
   the verified binary 1 (a gap, not a break).
2. **The member of an aggregate written with the kept typedef** (`typedef
   struct packed { word_t x; } st_t;` in a module or at file level, an
   anonymous struct, a union).  With the listing's bound kept, the member
   path took `pkgVectorFoldTwin` (made for a PACKAGE vector typedef whose
   listing kept symbolic bounds) and minted a folded twin listing golden
   lacks, then folded the member's clone where golden keeps the tree.
   Cells: tools/probe/v11u581repro/cases/M/s1_named, s2_anon, s3_unitstruct,
   s5_union (word_t typespecs golden 2/3/2/3, implementer 3/4/3/4,
   verified 2/3/2/3; unbound refs restored to golden's count) and
   tests/probe/v11u581repro/cases/C/c08_struct (implementer NOT_EQUAL,
   verified EQUAL).  Fix (src/ModuleEmit.cpp, `pkgVectorFoldTwin`,
   `R11V581_UNITTWIN_OFF`; the kept bounds recorded in
   `unitTdKeptBound581`, src/law/LawState.h): no twin for a bound the law
   kept.  Left: the clone's references are named `word_t.p::W` where golden
   names them through the member, `work@dut.st_t.x.word_t.p::W`
   (`st_t.x.word_t.p::W` at file level): those cells stay NOT_EQUAL on an
   older, unrelated first difference (their literal twin M/s4_named_lit is
   NOT_EQUAL too).

## Clause table (the predicate as it is in the code)

| clause | class | pair / residue |
|---|---|---|
| the bound's syntax walks up to a `TypedefDeclaration` whose parent is the `CompilationUnit` (file level) | B | tests/probe/r11u581repro/cases/PR/p1_pkg vs PR/p3_pkgtd (typedef inside a package: golden folds); tests/probe/v11u581repro/cases/V/v01b_unittd vs tools/probe/v11u581repro/cases/V/v01_modtd (typedef in the module: golden keeps the operation but writes the package value as a bound constant 8, no unbound reference) |
| the walk stops at a struct or union type (a member's bound) | A | T/t01_struct_pkg vs T/t02_struct_lit, F/f04_struct, F/f14_union (golden keeps, `word_t.x.p::W`); implementer's RS/a06 |
| the walk stops at an enum type (the base range) | A | T/t03_enum_pkg vs T/t04_enum_lit, F/f05_enum (golden keeps, unprefixed `p::W`); F/f06_enumval (an enum value `= p::W`: golden INT:0, decompile `p::W`) |
| packed dimensions only (the site) | A | T/t05_unpk_pkg vs T/t06_unpk_lit, T/t08_pkgtype_dim, F/f07_unpacked, F/f13_tdunpk_pkg (golden keeps the unpacked or the packed dimension of an unpacked typedef); RS/a05 |
| `pk581 == 1`: the bound reads a package symbol | B | tests/probe/v11u581repro/cases/S/s01 vs S/s33lit (`p::W-1` vs `8-1`); PR/p1_pkg vs PR/p1_lit |
| ... the symbol written `p::X` or found by lookup in a package (import) | B | PR/p2_import vs PR/p2_unitparam (W imported vs a `$unit` W = 8); Q/q43_imp, Q/q44_impW_clog, Q/q50_impbits; the import in another file of the unit: tools/probe/v11u581repro/cases/M/m05_otherunit_imp |
| ... not a `$unit` parameter whose VALUE reads the package | A (gap) | tools/probe/v11u581repro/cases/K/k02_K_pkg (`parameter int K = p::W;`, `[K-1:0]`) vs tests/probe/v11u581repro/cases/K/k01_K_lit (`K = 8`): golden keeps `word_t.p::W` (K replaced by its unreduced value, the reference carrying a ref_typespec); also K/k03, k04 (localparam), k07 (imported), F/f02, F/f03, M/m06, RS/a02 |
| the shape: literals, package names, mapped unary/binary operators, `$name(<package name>)`; anything else abstains | A (gaps) | S/s07 (`?:`), S/s08 (`p::f(3)-1`), S/s09 (`p::A[1]-1`), S/s10 (`p::S.w-1`), S/s13 (`$clog2(p::W+1)`), RS/a01 (literal-only subtree): golden keeps in every one |
| no elaborated copy of a body VARIABLE (`var581`) | B | PR/p4_net vs RS/c07, PR/p5_ifnet vs PR/p5_ifvar, PR/p6_subnet vs RS/f01 (`wire` alone), UT/ut21 vs RS/e01 |
| no per-variable plain copy (`unitTdVarPlainClone581`) | B | tests/probe/v11u581repro/cases/V/v17_pkarrvar (`word_t [1:0] w;`: golden's per-variable copy folds, unlocated) vs tools/probe/v11u581repro/cases/V/v18_pkarrnet (`wire`: no folded copy in golden); the implementer's p7_vararr is the same cell |
| (fix) no copy for a non-ANSI port's separate body declaration | B | N/n1_portdecl vs N/n2_redecl_var (above); A: N/n4_redecl_varkw |
| (fix) no fold twin for a kept bound | B (objects) | C/c08_struct EQUAL; M/s1_named..s5_union twin counts equal golden's |

No clause is unmeasured; none is wider than golden after the fixes.

## The family the stated reason predicts: other file-level declarations that read a package symbol

The implementer's reason (Surelog compiles file-level declarations in a
declOnly pass before the packages and the imports) predicts more than a
vector typedef's packed bound.  Golden, cell by cell:

| file-level declaration | golden | the law |
|---|---|---|
| vector typedef, packed bound | keeps the tree, refs `word_t.<name>` unbound | reproduces (Q: 41 of 44 shapes EQUAL with a port consumer; the 3 others fail on an older net difference their literal twins share: Q/q45_signed, Q/q47_bit with L/q45lit, L/q47lit) |
| `$unit` parameter `K = p::W` | the param_assign's rhs is an unbound `ref_obj p::W` (F/f01, K/k05) | gap |
| typedef bound reading such a K | keeps, K replaced by its unreduced value (K/k02-k07, F/f02, F/f03, M/m06) | gap |
| struct / union member bound | keeps, `<td>.<member>.p::W` (T/t01, F/f04, F/f14) | gap |
| enum base range; enum value | keeps, `p::W` unprefixed (T/t03, F/f05); value unreduced INT:0 (F/f06) | gap |
| unpacked dimension of a typedef | keeps (T/t05, T/t08, F/f07, F/f13) | gap |
| alias of a package typedef `typedef p::n_t word_t;` | folds (the package typedef was compiled folded) (F/f09) | not acting: right |
| `$unit` function's argument / return range | keeps the operation but the package value is a constant 8 (F/f08): functions are not compiled in the declOnly pass | not acting: right |
| `$unit` variable, `$unit` class | EQUAL before and after (F/f10, F/f11) | not acting |
| a symbol of another file's `$unit` (several files, one unit) | the package in another file or after the typedef (M/m02, m03), the typedef or the import in another file (M/m04, m05): keeps; the law reproduces (STRICT_NE like the single-file twin S/s01).  A `$unit` parameter of another file, literal (M/m01): folds | reproduces |
| forward typedef before the definition | keeps (V/v13_fwd) | reproduces |

So the general rule is "a file-level declaration compiled in the declOnly
pass keeps what it reads from a package (directly or through a `$unit`
parameter) unreduced".  The law is one site of it (the vector typedef's
packed bound, read directly), complete on that site's bound shapes except
the gaps named.  The other sites are other code (`$unit` parameter values,
aggregate member ranges, enum bases, unpacked typedef dimensions); none is
covered by the law's code, and none is extended here.

## Coverage, held-out grid (123 cells: tools/probe and tests/probe v11u581repro cases C, F, K, M, N, S, T, V, X; plus 44 bound shapes Q and 4 literal twins L)

Of the 123 cells, golden keeps a package-reading tree in 106.  The law
reproduces it fully (unbound-reference count equal to golden's, counted
with unbound_pkg_refs.py) in 69, partly in 13 by that count (5 of them,
C/c04, C/c05, V/v05, V/v09, V/v16, are EQUAL by both comparators: the dump
prints a shared object twice; the other 8 lack a kept copy golden has: body
variables' copies, a class or alias copy, `var` redeclaration), not at all
in 23 (the gaps above, all abstentions: the law writes nothing there), and in
1 (V/v12_subnet2: two instances of a module with a `wire word_t`) we have
one more kept copy than golden: golden shares one elaborated copy between
the instances while we build one per instance, a copy the pristine binary
already writes (folded) and golden lacks (pre-existing object; the law
keeps the tree in it as golden does in its shared one).  Cells where the
law keeps a tree and golden folds: 0 (2 before the fixes: N/n2, N/n3, and
V/v08_nonansi_redecl; the twin cells M/s1-s5, V/v19, C/c08).

Attack grid counts (verified binary against pristine, cell verdict):
held-out 123 cells: wrong to right 18, right to right 3, wrong to wrong
102 (37 of them NOT_EQUAL to STRICT_NE), right to wrong 0.  Bound shapes Q
(44): wrong to right 41, wrong to wrong 3 (older net differences, literal
twins equal-wrong).

## Interaction with passes 580 and 579

- This pass on theirs: the 315 cases of r11u580repro, v11u580repro,
  r11u579repro, v11u579repro (tests/probe and tools/probe, fence-filtered)
  written with and without `R11U581_OFF`: 0 differ.
- Theirs on this pass: the 169 single-file cells of this pass (the
  implementer's and the held-out grid) written with `R11U580_OFF=1`, with
  `R11U579_OFF=1` and with neither: 0 differ.  The meeting point of
  § unitPortDimBind580 (a port with a `$unit` parameter dimension beside a
  port typed with the kept typedef, X/x01, X/x03, X/x04; both read in one
  bound, X/x02 `[p::W-1:K]`) shows no interaction.

## Residues (new)

Ranked by how much of the family they hold:
1. `$unit` parameter whose value reads a package, and every typedef bound
   that reads it (K/k02-k07, F/f01-f03, M/m06): golden keeps the
   unreduced value; ours folds.
2. Aggregate member bounds and member clones: T/t01, F/f04, F/f14 (the
   member's own bound), M/s1-s5 and V/v19 (the clone of a member written
   with the kept typedef: golden names its references through the member,
   `work@dut.st_t.x.word_t.p::W`).
3. Enum base and values, unpacked typedef dimensions (T/t03, F/f05, F/f06,
   T/t05, T/t08, F/f07, F/f13).
4. Bound shapes the law abstains on: S/s07-s10, S/s13.
5. N/n4_redecl_varkw (`var word_t b;` redeclaring a non-ANSI port: golden
   keeps one copy).

## Not proven

- The whole-corpus byte scan was not rerun here; the gate's movers are the
  measure on the corpora (only the implementer's predicted row and the new
  probe cases may move).
- Why golden keeps one copy for `var word_t b;` and none for `word_t b;`
  (N/n4 against N/n2) is not decoded.
- The member clone's naming (residue 2) is not attempted.

## Pairs rerun at landing

The master reran four pairs on golden with the base binary and the
verified one (`diff` of the two sources, then both cells through
`scripts/converge.sh`; "kept" counts the unbound `word_t.p::W` references
of the dump).

| clause | pair | `diff` of the sources | golden | verified binary |
|---|---|---|---|---|
| the bound reads a package symbol | `PR/p1_pkg` against `PR/p1_lit` (r11u581repro) | `p::W-1` against `8-1`, nothing else | 5 kept against 0 | 5 against 0; both cells equal (p1_pkg was not before) |
| abstain on the elaborated copy of a body variable | `PR/p4_net` against `RS/c07` (r11u581repro) | `wire word_t w = a;` against `word_t w = a;`, nothing else | 2 kept in both; the variable has one more `word_t` typespec, folded (`INT:7`, no location, no parent), that the net lacks | p4_net 2 kept, uhdm-cmp equal; c07 1 kept, not equal before or after (the residue the implementer names) |
| abstain on the per-variable plain copy | `V/v17_pkarrvar` against `V/v18_pkarrnet` | `word_t [1:0] w;` against `wire word_t [1:0] w;`, nothing else | 2 kept in both; the variable has the folded copy, the net does not | 2 kept in both; v17 uhdm-cmp equal (was not), v18 not equal before or after |
| a non-ANSI port's separate declaration (fix 1) | `N/n1_portdecl` against `N/n2_redecl_var` | `output word_t b;` against `output b; word_t b;`, nothing else | 3 kept against 1 | 3 against 1; n1 equal (was not), n2 not equal before or after |

All four pairs are minimal. For the two abstentions on a variable the
pair does not show "golden keeps on one side and folds on the other": the
number of kept trees is the same on both sides. What it shows is that the
copy the clause abstains on exists only for a variable and that golden
folds it there. The variable cells stay residues (RS/c07, V/v18, N/n2) for
differences older than this pass.
