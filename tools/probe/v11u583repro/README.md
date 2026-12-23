# v11u583 — verification of pass 583 (§ patElemMemberReadTs583)

Base cc1c5a887. Implementer patch r11u583 applied; the patched build is byte-identical to the
implementer's frozen binary. Direction: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.

## Verdict

**ACCEPT-WITH-FIX** for § patElemMemberReadTs583. Three breaks found on a held-out grid (cells
where the law wrote a reference golden lacks or names differently); each fixed under its own
switch (all dropped by `R11V583_OFF`, and by `R11U583_OFF` with the law):

| fix | switch | break (held-out grid, `grid/`) | golden pair |
|---|---|---|---|
| scoped-read name: a base written `pkg::P.m` names the definition-listing reference after that package | `R11V583_SCOPEDNAME_OFF` | g/h07_otherpkg, g/h10_scoped_samepkg, g2/s3, g2/s4 (and the implementer's tools/.../P/p10): the law wrote an unnamed reference (or the importer's name), golden `basepkg` / `cfgpkg` | g/h10_scoped_samepkg vs g/h01_pkg_base (only `cfgpkg::` differs) |
| unflattened base: no stamp in the ELABORATED package listing / instance param_assign when golden leaves that listing unflattened | `R11V583_ELABFLATFAIL_OFF` | 17 cells (g3/n6b n7 n8 n10 n3, g2/n6d n6 n6e n2 n3, g/h14b h23c, g4/m5 m8 m9 m13, g5/w1 w2 w3): golden's elaborated element is bare, the law typed it | g3/n6b_neg `-12` vs g3/n6c_pos `12`; g3/n8 `12 - 24` vs g4/m1 `24 - 12`; g2/n6d `+12` vs n6c; g4/m7 `32'sd12` vs g/h23a `32'd12`; g3/n3 nested base value vs g3/n3c `corner: 0`; g3/n10 `depth: -4` vs n6c |
| sign-cast value: a member value `$signed(..)`/`$unsigned(..)` | `R11V583_SIGNCASTVAL_OFF` | g4/m12: golden's constant carries the cast's own logic typespec (another span), the law stamped the member's int | g4/m12_signed_cast vs g/h23e_call `$clog2` |

What golden shows behind the second fix: Surelog types the elaborated element only when it
expands the base's pattern (and the reading pattern) into bits; a leaf that expansion refuses
(a negative value, a unary `+`/`-`, a signed based literal, a nested pattern in the base) keeps
golden's elaborated listing unflattened and the element bare. Ours flattens those listings in
pristine already (a pre-existing divergence, not this law's); the law must not type them. The
abstention is narrower than golden in two measured cells (gaps, kept): g5/w5 (a >64-bit reading
struct with its own `-4` element: golden still types) and g4/m2 (`-(-12)`: golden flattens and
types). The exact rule of Surelog's bit expansion (CompileHelper::expandPatternAssignment,
CompileExpression getComplexValue) is not decoded; the clause lists the refusals measured, each
on a pair.

A first attempted fix (no elaborated stamp under a tagged_pattern) was WRONG and is not in the
patch: golden types under tagged_pattern in a wide unflattened listing (tp11, t02, e08, all of
BlackBePipeInt's 144 `bp_common_pkg` / `bp_be_pkg` stamps).

## Clause table (as in the code, verified tree)

| clause | class | evidence |
|---|---|---|
| element is exactly a member read `P.m` (MemberAccess after implicit conversions) | B | tests/probe/r11u583repro/cases/P/p01 vs P/p02 (`D.a` vs `D.a + 1`, diff one token); P/p12 vs P/p26 (module) — reran, minimal. Held-out: g/h19 `(BASE.width)` typed (law EQUAL), g/h20 `32'(..)`, g/h21 `[3:0]`, g/h22 `1 ? .. : 1` bare on both sides / law silent |
| base is a struct parameter whose value is a pattern (patValued498), followed through bare parameter references | A | implementer's p21 (function value) and p08 (`default:` base) are not pairs; golden types p08's element (residue). Held-out g/h23h (base's member read from another struct param): the law types correctly |
| structured member setter; nested patterns walked | B for nesting: g3/n1_derNested_baseFlat (EQUAL) | positional element (g/h26_positional_reader), array pattern (g/h27_array_of_structs), positional base (g/h26b): golden types, ours writes no constant / another one there: A (residues) |
| only a direct element, never inside an operation | B | p01/p02 above |
| the constant lies inside the member value's span | stands for "the element's fold IS the base's member value" | this is a property of OUR object; the source property is "golden's element is the base's member value object". Held-out: leaf literal (n6c), sized (h23a), based (h23d, m3), binary of literals (h23b, m1, m6), of parameters (h23g), cast (h23f), enum (h12), bit (h12d), call (h23e: def listing typed; elaborated golden types, ours places another constant: A), member read chain (h23h), first / last / both / same member twice (h24a-d): stamped where golden is, no stamp golden lacks. Gaps where ours places the element at the read (implementer p07, q09, p13/p24 second element) |
| the constant has no typespec yet | A | q08 / g/h23i: the value is another parameter `W`; golden types with W's typespec; an older law already writes W's typespec in the definition listing (right: golden has the same); the elaborated element stays bare in ours (A, residue) |
| listings: package definition (unnamed / scoped package name), package elaborated (package name), instance param_assign (instance name); module definition listing and generate scopes not walked | B | g/h01 (package both listings, EQUAL), g/h02 g/h25b (instance, one and two instances: one reference each, EQUAL), g/h03 g/h28 (interface instance, EQUAL), g/h29 (instance under a generate scope, EQUAL), g/h06b (module localparam, EQUAL); g/h06_gen (generate-scope localparam), g/h05_unit (`$unit`): golden types, law silent: A |
| scoped-read name (verifier fix) | B | g/h10 vs g/h01; g/h07, g2/s3, g2/s4, implementer P/p10 now match golden; imported bases g/h08 g/h09 take the importer's name (an older road, right) |
| unflattened base abstention (verifier fix) | B (pairs above), two gaps A (g5/w5, g4/m2) | |
| sign-cast abstention (verifier fix) | B | g4/m12 vs g/h23e |
| no clause on member type / parameter kind | — | int, int unsigned, integer, logic[15:0], bit, enum, typedef, unpacked struct, anonymous struct, `parameter` vs `localparam` for both reader and base: typed where golden types |

## Held-out grid (`grid/`, 95 cells, built from the axes before reading the implementer's cases)

Drivers: `run3.sh <out> <cases>` (PRI / PAT name the two binaries; converge.sh + both
comparators + `ctyped.py`, the list of every constant with a `ref_typespec`: listing path,
location, value, reference name / full name / parent, actual typespec kind and location) and
`summ.sh <out>/*` (references the law added that golden lacks; golden references patched lacks).

Transitions (verified binary, verdict = uhdm-cmp 0 and strict EQUAL or STRICT_NOTEQUAL):
wrong->right 26, right->right 1, wrong->wrong 68, right->wrong 0.

Coverage: 88 cells hold golden `param_assign` constant references pristine lacks (157
references); the verified law closes every one of them in 50 cells and some in 13; 50 references
stay missing (other producers: positional / array / generate / `$unit` / at-the-read
placements, other parameters' typespecs, and the 17 unflattened-base cells abstained by design).

References the verified law adds that golden lacks or names / types differently: **0**, except
g5/w0_wide_plain, where the added reference equals golden's (name, full name, actual) but sits on
a constant ours keeps under a tagged_pattern while golden flattened the listing (a pre-existing
structural divergence of the elaborated listing, not the reference).

Implementer's numbers reproduced: its 17 cases 14 EQUAL + 3 STRICT_NOTEQUAL (p11 fullname, p13
p24 line); p10 now has golden's reference (scoped-name fix).

## Rows that change bytes and stay not equal

ctyped lists of pristine, verified and golden; every reference the law adds compared on listing
path, constant location and value, reference name, full name, parent, actual kind and location:

| row | added | in golden exactly |
|---|---|---|
| surelog BlackBePipeInt default | 432 (144 definition-listing unnamed, 144 `bp_common_pkg`/`bp_be_pkg` elaborated, 144 instance `work@bp_be_pipe_int`) | 432 |
| surelog BlackBePipeInt testflags | 432 | 432 |
| r11u224repro TP/tp11, tp14 | 6 each | 6 |
| r11u236repro BP/bp02, bp03 | 6 each | 6 |
| r11u250repro T/t02_member_read | 6 | 6 |
| v11u236repro E/e06, E/e08 | 7, 4 | 7, 4 |
| r11v178repro pu/u09_two_params | 2 | 2 (NOT_EQUAL -> EQUAL) |

BlackBePipeInt: the verified binary's additions are byte-identical to the implementer's (the
fixes do not fire there); read through the filter only, never a full dump. Not proven: WHICH
instance of an equally-located typespec the actual points at (the dump prints no object ids);
location, kind and parent-less identity match.

## Switch-off identity

163 cases (implementer's tests and tools cases, this grid, the eight older probe cases):
`R11U583_OFF=1` and `R11U583_PATELEMMEMBERTS_OFF=1` give the pristine binary's bytes in every
case (0 differ). 112 cases: `R11V583_OFF=1`, and the three R11V583 switches together, give the
implementer's binary's bytes (0 differ).

## Residues (cells golden types and the verified law does not)

g/h05_unit (`$unit` localparams), g/h06_gen (generate-scope localparam), g/h26 / g/h26b / g/h27
(positional reader, positional base, array of structs), g/h23i and q08 (value another parameter:
golden uses its typespec in the elaborated listing), g/h23e g/h23f (call / cast value: elaborated
element), g/h25a g/h25c (overridden base at an instance: the override's element), g/h25d g/h25e
g2/s1 s2 s2b (module reading a package base: instance listing), g/h15 (array member element),
and the 17 unflattened-base cells plus the two gaps g5/w5, g4/m2.

## Independent verifier

This pass is the independent verification of r11u583.

## Pairs rerun at landing, and one extension of the sign-cast fix

The master reran pairs on golden with the base binary and the landing
build (`diff` of the two sources, then both cells through
`scripts/converge.sh`), and ran twenty-three held-out forms of the base's
member value (`BASE = '{width: <leaf>, depth: 9}`, the source of
`cases/H/n6c_pos` with the one leaf changed), reading every typespec
reference under a constant in golden, in the base binary's output and in
the landing build's.

Pairs, each one line of `diff`, golden as the verifier states: `P/p01`
against `P/p02` (r11u583repro: `D.a` against `D.a + 1`); `g/h10_scoped_samepkg`
against `g/h01_pkg_base` (`cfgpkg::BASE.width` against `BASE.width`);
`g2/n6b_neg_unsigned` against `cases/H/n6c_pos` (`-12` against `12`);
`g4/m7_signed_sized` against `g/h23a_sized` (`32'sd12` against `32'd12`).
The pair given for the sign-cast fix, `g4/m12_signed_cast` against
`g/h23e_call`, changes the argument with the function (`$signed(12)`
against `$clog2(4096)`); `landing/c5_signed_call_4096` against
`landing/c6_clog2_call_4096` changes the function alone and reads the
same: golden types the folded constant with the cast's own unnamed
logic typespec for `$signed`, with the member's `int unsigned` typespec
for `$clog2`.

Held-out leaves. In 21 of 23 the references the law adds are golden's
(name, constant, typespec), or it adds none: `12`, `-12`, `+12`,
`32'sd12`, `32'd12`, `~12`, `8'sd12`, `'sd12`, `-(-12)`, `int'(12)`,
`8'(12)`, `1 ? 12 : 3`, `(12)`, `12 * 1`, `32'hFFFF_FFF4`,
`12 - 24 + 24`, `$unsigned(-12)`, `$unsigned(12)`, `$signed(4096)`,
`$clog2(4096)`, `12'hC`. In two it added a reference golden lacks:

| leaf | golden | the verified build added |
|---|---|---|
| `signed'(12)` (`landing/c1_signed_cast`) | one constant over the whole cast, typed with the cast's own unnamed logic typespec: the same objects as for `$signed(12)` | a reference named after the package to the member's typespec, on the literal inside the cast |
| `unsigned'(12)` (`landing/c2_unsigned_cast`) | the `$unsigned` call kept, its argument's reference named `cfgpkg::BASE`: byte for byte the objects of `$unsigned(12)` (`landing/c4_unsigned_call`) | a reference named `cfgpkg` at that place |

Both cells are not equal before and after, so no gate verdict shows them;
they are cells where the law acted and golden does not. The verifier's
fix R11V583_SIGNCASTVAL_OFF abstained on the call spelling only. The
master extended it to the cast spelling (`signed'(..)`, `unsigned'(..)`),
the same value to golden: pair `landing/c1_signed_cast` against
`landing/c3_int_cast` (`signed'(12)` against `int'(12)`: golden types the
second with the member's typespec and the law's reference there is
golden's), and `landing/c2_unsigned_cast` against
`landing/c4_unsigned_call` (golden identical). Checked on the build with
the extension: the two cells write the base binary's bytes again; all 159
sources of this pass (r11u583repro, v11u583repro: cases, grids, residues)
and the other held-out leaves keep the verified build's bytes;
`R11U583_OFF` gives the base binary's bytes on all 159. No independent
verifier ran on this extension; the landing gate ran on the build that
holds it.

## Round 2 (golden v1.94): the form of the member's value

Base 3b461620f (the v1.94 branch head), the round-2 patch applied. Golden =
Surelog / UHDM v1.94. Drivers (this directory): `gen583.py` (cells from
`leaves54.tsv`, `leavesH.tsv`, `leavesX.tsv`: one template, the one leaf
changed), `grid583.sh` (golden + base binary + pass binary per cell, both
comparators, `judge583.py`: the references under constants the pass ADDS and
how many golden lacks; `elem583.py`: the right side of BASE and DER per
listing; `tab583.py`: the member's element of BASE and DER per listing in
golden / base / pass), `cov583.py` (coverage per listing row),
`ident583.sh` (switch-off identity). Cells cited below are under
`round2/cells/` (the rest regenerates from the tsv files).

### Verdict

**ACCEPT-WITH-FIX** for § patElemMemberReadTs583, restricted to a value form
stated as a property (below). On the round-1 code, golden v1.94 reads 38
wrong listing rows in 37 cells (the five of the landing check among them);
on the verified code: **0** wrong stamps on the 54 landing leaves (in a
package and in a module: 104 cells), on 371 held-out cells and on all 225
cells of the pass (cases, grids, residues).

### Step 1: the pass's own cases on golden v1.94

Recorded on v1.92: the 25 v11u583 cases STRICT_EQUAL, the 17 r11u583 cases
14 STRICT_EQUAL + 3 STRICT_NOTEQUAL. On v1.94: 21 of the v11u583 cases and
the 14 r11u583 cases still STRICT_EQUAL; four v11u583 cases (H/h24b_both, h24c_same,
n12_der_other_elem_nested, n4_derNested_elemTop_baseFlat) and the
implementer's p11, p13, p24 (already STRICT_NOTEQUAL) read STRICT_NOTEQUAL.
The four were opened by the pin, not by the law: the element objects equal
golden's (tab583), the difference is the continuous assignment
`assign o = cfgpkg::DER.depth`, whose folded constant v1.94 places at the
base's value (3:48) where ours keeps the reading element (4:55) — the
producer of § patMemberReadTs498, not this law. They move to
tools/probe/v11u583repro/cases/H/ and tools/probe/r11u583repro/cases/P/
(residues; a tests/probe case must read strictly EQUAL).

### Step 2 and the rule: what golden writes at the element, per producer

Read with tab583 on every cell, three listings (package definition,
package elaborated, an instance's param_assign), at BASE's own element and
at DER's element. On v1.94, as on v1.92:

1. **DER's element is BASE's element object** (the same fold, the same
   location) in every listing.
2. It carries the **member's** typespec only when that object is a
   **constant without a typespec of its own** (definition listing:
   unnamed; elaborated: named after the package; instance: after the
   instance). UHDM ExprEval.cpp:4040-4060 stamps `exc->Typespec() ==
   nullptr` only.
3. Otherwise it keeps what BASE's element has: its own typespec (a signed
   based literal `'sd12 32'sd12 'sh0C`: an unlocated `int_typespec`, in
   both package listings, the elaborated one now expanded on v1.94; a sign
   cast `signed'(12)` `$signed(..)`: the cast's unlocated logic typespec
   over the whole cast; a parameter `WW PI`: the parameter's typespec; a
   conditional picking an `s` literal: that literal's int), or it is not a
   constant (case / wildcard equality, `!==`, `~^`, `->`, `byte'(..)`: an
   operation; `$size $countones $rtoi $itor $high $isunknown`: an
   unreduced sys_func_call, and DER's element a hier_path).
4. `unsigned'(12)` / `$unsigned(12)`: golden's object is the ARGUMENT
   constant (3:47) and its reference is named `cfgpkg::BASE` in the
   definition listing (another producer).
5. The package's ELABORATED listing is expanded only when every leaf of
   the base's pattern (and of the reader's own elements) reduces to a valid
   non-negative value; else unflattened and DER's element bare (real, x
   digits as in `8'bxxxx1100`, a value negative in 64-bit arithmetic as
   `4'd3 - 4'd4` = -1, an unreduced call or operation, a nested pattern).
   An INSTANCE's param_assign is typed whatever (round2 Y01, Y03, X39-X43:
   new on v1.94 against the round-1 measurements).

The five leaves of the landing check, on v1.94: `signed'(12)` own logic
typespec (as on v1.92); `unsigned'(12)` argument constant named
`cfgpkg::BASE`; `'sd12` / `'sh0C` own int_typespec in both package listings
(the elaborated one is now expanded); `$bits(int)` member-typed but at the
`$bits` name span 3:37-3:42 (ours folds over the whole call 3:37-3:47: the
law's object is another one); `12.0` member-typed unnamed in the definition
listing and bare in the unflattened elaborated one (ours: the stamped
reference ends up named `cfgpkg`, by a later road).

**The hypothesis holds**: golden hangs the member's typespec on the folded
constant only when the constant has no typespec of its own. Every wrong
stamp of round 1 is an OLDER gap where our object differs from golden's at
BASE already:

| producer | golden's object | ours (base binary) | where our side would give golden's object |
|---|---|---|---|
| signed based literal (elaborated) | own int, named after the package | definition listing right; DER's elaborated copy bare | the elaborated flattening of DER's pattern that substitutes BASE's operand: it drops BASE's reference |
| sign cast, `$signed` | one constant over the cast, own logic typespec | the inner literal (3:45) bare | the sign-cast fold of a parameter value (§ signCastReduce9 / § castSignCastNeedsAValidRead76v territory) |
| `$unsigned`, `unsigned'` | the argument constant, reference `cfgpkg::BASE` | the whole call folded | the same fold |
| parameter reference | the parameter's typespec, all listings | definition right; elaborated bare | the elaborated listing's parameter substitution (q08) |
| conditional with `s` arms | the picked arm, own int | the arm bare in the elaborated copy | as the signed literal |
| `$bits(T)` | constant at the call name | over the whole call | the `$bits` fold's location |
| real literal | unnamed member reference (definition) | the stamped reference renamed after the package | a later pass that names a real constant's reference (not located) |
| `===` `!==` `==?` `~^` `->` `byte'`, unreduced system calls | an operation / sys_func_call | a folded constant | the parameter-value emission (Surelog does not reduce them) |
| typedef'd member (`u_t`) | the per-member alias clone `int_typespec (u_t)` | the law's lookup lands on `cfgpkg::u_t` | the law's member-typespec lookup (memTs: first typespec_member at the location) |

### The verified predicate, clause by clause

As in the code (src/ModuleEmit.cpp `stampPatElemMemberRead583`); the file
`CLAUSES` holds the same table with case paths.

- the element is exactly `P.m`, never inside an operation: B, P/p01 vs P/p02.
- P a struct parameter whose value is a pattern: A, P/p21.
- a member setter of a structured pattern: A, g/h26, g/h27.
- the constant lies in the member value's span: A, P/p07.
- the constant has no typespec yet: A, Q/q08.
- listings: package definition / elaborated / instance; generate scopes
  and `$unit` not walked: A, g/h06_gen, g/h05_unit.
- scoped-read name (R11V583_SCOPEDNAME_OFF): B, g/h10 vs H/h01.
- sign-cast value (R11V583_SIGNCASTVAL_OFF, kept, now inside the value form): B, landing c5 vs c6.
- **value form (R11V583_VALUEFORM_OFF, new; alone it moves 134 of the 473 landing, held-out and X cells)**: the base's member value is
  an integer literal without the `s` flag and without x/z digits (any base,
  sized or not, `'0` `'1`), a string literal, an enumerator, or a
  conditional or a binary operation of the arithmetic (`+ - * / % **`),
  bitwise (`& | ^`), shift (`<< >> <<< >>>`), relational, equality
  (`== !=`) or logical (`&& ||`) kind over such values. Boundaries (pairs on which the switch alone moves
  bytes): `'d12` vs `'sd12` in an instance (M24/M08; in a package the
  elaborated refusal already holds L08), `12 == 12` vs `12 === 12`
  (X11/H056), `1 ? 12 : 3` vs `1 ? 'sd12 : 'sd3` in an instance
  (R2/m12_inst_cond vs I059). An enumerator is inside (X12, stamped as
  golden); a parameter reference is outside and an abstention: in a
  package it has its own typespec (the no-typespec clause), in the
  elaborated and instance listings ours writes the read where golden writes
  the parameter's value with the member's typespec (X28, I089). Abstentions where golden still writes the member's typespec
  (residues): x/z digits (X30, X31; `8'bxxxx1100` H016 is a break without
  the clause), unary operators (L06, H026), casts (L10, H063), `$clog2` and
  other calls (H078; H075 `$bits` placed elsewhere), real literals (H022,
  L47), concatenation (X29).
- **alias member (R11V583_ALIASMEMBER_OFF, new)**: a member declared with a
  typedef of a non-enum type: A, X47 (X48 `int unsigned` and X26 an enum
  typedef are the law's).
- unflattened base (R11V583_ELABFLATFAIL_OFF), **package elaborated listing
  only**: the round-1 refusals (B: g3/n6b vs H/n6c; g4/m7 vs g/h23a, on v1.94
  an own-typespec boundary rather than a refusal; g3/n3 vs g3/n3c) and
  **(R11V583_ELABFORM_OFF, new)** every leaf of the base's pattern and of
  the reader's own elements inside the value form and non-negative in
  64-bit arithmetic (B: X23 vs X19 real other member, X23 vs X21 x digits,
  X09 `4'd4 - 4'd3` vs H050 `4'd3 - 4'd4`; X24 `$countones`, X45 `-9`).
  Narrower than golden: X20 (`int'(9)` other member, golden expands), g5/w5,
  g4/m2. Surelog's expansion rule (CompileHelper::expandPatternAssignment,
  ExprEval::get_value: an invalid value returns the pattern unexpanded) is
  read, not transcribed: the clause is the value form plus the sign of the
  64-bit value, each refusal on a pair.
- **instance listing (R11V583_INSTFLAT_OFF, new)**: the expansion refusal
  does not apply to an instance's param_assign: B, X41 (module, other member
  `4'd3 - 4'd4`: typed) vs X22 (package: bare); Y01 nested base, Y03 own
  `-4`: typed.
- **instance walk (R11V583_INSTWALK_OFF, new; not a clause, a reach fix)**:
  the round-1 listener shared its visited set with the package walk, so
  with any package in the design no instance listing was stamped (X46
  `12` in a module importing a package: golden typed, the law silent; the
  same without a package was stamped). A listener of its own collects the
  instances.

All five new switches are dropped by `R11V583_OFF` and `R11U583_OFF`.

### Held-out grid and coverage

Axes: the leaf's form (103 forms in a package with helper declarations, the
same 103 in a module instance; the 54 landing leaves in the bare package
and module templates), the member's type (int unsigned, int, logic [7:0],
logic signed [7:0], a typedef, integer, byte, bit [11:0], an enum, real;
12 leaves each), the base's whole value (default:, positional, reordered,
another struct parameter), the other member's form (real, x digits,
negative, cast, call, enumerator) in a package and in an instance, the
reader's own element, the presence of a package. 477 cells (two have no
golden: Surelog rejects `int unsigned'(12)` and an int assigned to an enum
member).

| set | listing rows the pass changed | wrong | rows where golden has a reference the base lacks | reproduced |
|---|---|---|---|---|
| round-1 code, 425 cells | 278 | **38** | 592 | 240 |
| verified, the 54 landing leaves (104 cells) | 54 | 0 | 143 | 54 |
| verified, held-out (373 cells) | 193 | 0 | 520 | 193 |
| verified, the pass's 225 cells | 174 | 0 | 266 | 174 |

("golden has a reference the base lacks" counts every producer's reference
at the element, the own typespecs and parameter typespecs included: the
coverage of the member-typespec rule alone is higher.) Transitions on the
grid: 15 cells NOT_EQUAL -> STRICT_EQUAL, 1 -> STRICT_NOTEQUAL, none away.
New strictly-EQUAL cases under tests/probe/v11u583repro/cases/R2 (eight:
`12 + 0`, `12 << 1`, `'1`, `'0` in a package; a conditional, a relational
conditional, `'1` and the reader's own positive element in an instance).

### On/off scan, rows that change bytes

`onoff.py` (r11u583repro) on the verified binary over the surelog and
uhdm2rtlil corpora in both modes and the probe set (45320 runs): 51 rows
differ with `R11U583_OFF`, all through `R11U583_PATELEMMEMBERTS_OFF`;
OFFDIFF 0 (the switched-off bytes are the base binary's on every row).
The rows: BlackBePipeInt default and testflags (no uhdm2rtlil row), the
older probe cases r11u224 TP/tp11 tp14, r11u236 BP/bp02 bp03, r11u250
T/t02_member_read, r11v178 pu/u09_two_params, v11u236 E/e06 e08 (the same
eight as round 1), and the pass's own cases. Read against golden v1.94
(judge583): tp11 tp14 t02 now NOT_EQUAL -> STRICT_EQUAL (8 references
added each, all golden's); bp02 bp03 e06 e08 u09 stay NOT_EQUAL, every
added reference golden's (6, 6, 6, 4, 1).

BlackBePipeInt: the verified binary stamps **576** references against the
round-1 432; the 144 more are the instance listing the instance-walk fix
now reaches. Read through the filter on constants only (judge583 on the
three dumps, the dumps deleted after): added 576, of which golden lacks 0;
added over round 1: 144, golden lacks 0.

### Switch-off identity

`ident583.sh` on the 225 pass cases and the 477 grid cells (702):
`R11U583_OFF=1` gives the base binary's bytes, and the five round-2
switches together (`R11V583_VALUEFORM_OFF ALIASMEMBER_OFF ELABFORM_OFF
INSTFLAT_OFF INSTWALK_OFF`) give the round-2 input binary's bytes, on every
case (0 differ). Each switch alone moves its clause's case (H056, X47,
X19 / H050, X41, X46).

### Gate (verifier, round 2)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary: probe regressions=0 conversions=3 (r11u224 TP/tp11, tp14,
r11u250 T/t02_member_read NOT_EQUAL -> EQUAL) only-fresh=43 (the pass's
cases, all EQUAL); surelog regressions=0 conversions=0 changes=0;
uhdm2rtlil regressions=0 conversions=0 changes=0; svtests regressions=0
conversions=0 changes=0. Exit status 1, from the law-index check alone: the
site comment of the law was edited (a comment, two lines) after the index
was generated; regenerated after, `law_index.py --check` reads current. No
uhdm2rtlil row moves bytes (the on/off scan). No independent rerun of the
downstream stage (landing only).

Not proven: Surelog's expansion rule of the elaborated listing (the
ELABFORM clause is the value form plus the 64-bit sign, each refusal on a
pair; narrower than golden on X20, g5/w5, g4/m2); the producers of the
self-typed and not-folded forms (the table above) are not built, so those
rows stay abstentions.

## Round 3 (golden v1.94): the declaration of the base and of the reader

Base a6aef50d1, the second verified patch (r11u583.verified2) applied. The
master's landing check (24 held-out cells on the declarations around the
read) found one stamp golden lacks: c18, `typedef cfg_t alias_t;
localparam alias_t D = ..; localparam cfg_t C = '{a: D.a, ..}`, the
package DEFINITION listing typed by the law, bare in golden. Grid, tools
and cells: `decl3/` (`gen.py` writes the cells, `run.sh` runs golden, the
base and the pass's binary, `stamps.py` judges every stamped constant
against golden's constant at the same place and parent, `ident3.sh` the
switch identity, `PREDICT.k` the predictions written before batch k ran).
Cells strictly EQUAL on the final binary are probe cases under
tests/probe/v11u583repro/cases/D3; the others stay under `decl3/cells`.

### Verdict

**ACCEPT-WITH-FIX** for § patElemMemberReadTs583. Three clauses added, each
under its own switch (all dropped by `R11V583_OFF` / `R11U583_OFF`):

| fix | switch | break | pair |
|---|---|---|---|
| local alias: no definition-listing stamp when the holder's type is a local alias | `R11V583_LOCALALIAS_OFF` | c18 and 40 decl3 cells (49 stamps golden lacks on the round-2 binary) | D3/d01_alias vs D3/d00_direct |
| forward alias: no package-listing stamp when the holder's type goes through an alias declared before its target's definition | `R11V583_FWDALIAS_OFF` | k23, k23s, k23r (golden types nothing in any package listing) | decl3 k23_forward_then_alias vs k23c_forward_struct_then_alias |
| scoped-read name per reader | `R11V583_SCOPEDREADER_OFF` | k34c: a module's `p::D.a` named the package reader's own `D.a` reference `p` (golden: unnamed); the round-1 map was keyed by the member value span alone | decl3 k34c_direct_pkg_reader_mod_and_pkg vs D3/k34p_direct_pkg_reader_only |

### The rule as golden shows it

In a PACKAGE's definition listing, golden leaves the element `D.m` bare
when the parameter holding the pattern (the base, through bare parameter
references: d11 against d12) is declared in the reader's package with its
type written as an UNQUALIFIED name that resolves to an alias typedef
declared in that package (a typedef whose target is a type name, scoped or
not, of a struct, of another alias, of a type parameter), directly or
through a local type parameter whose default is written so. Golden types
it in every other case measured:

| property | bare (golden) | typed (golden) |
|---|---|---|
| alias vs struct typedef | d01 d02 (alias of alias) d03 (alias of `p::cfg_t`) e03 e13 (alias of an imported struct) f01 (unpacked) i01 i03 i07 | d00 d06 (a struct typedef of its own) d07 (anonymous struct) k35 (the struct is named alias_t) e08 (forward then struct) |
| spelling of the holder's type | d01 `alias_t` | e07 `p::alias_t` |
| where the alias is declared | e06c local | e06 imported from q, e02 `q::alias_t` |
| the reader's package | e09 (reader in the alias's package) | e09r, e04, k12 (reader in another package) |
| spelling of the read | d01 `D.a` | k21 `p::D.a` (named `p`, golden's reference) |
| type parameter | e11 `T = alias_t`, k13 `T = alias2_t`, k28 `localparam type T = alias_t`, e10 `typedef T alias_t` | d08 e11d `T = cfg_t`, e11s `T = p::alias_t`, e14 |
| the holder | d11 (`D2 = D`, D alias) | d12 (`D2` alias `= D`, D cfg_t), k15 |
| home | packages | modules h01, interfaces h05, generate h09, module ports h02 h03, instances reading a package alias base h11 h12 k29 k34 |

The elaborated package listing and every instance listing are typed with
an alias (d01 ..; in a module h01). Neither the reader's own type (d04
`alias_t C`), parameter vs localparam (d09, k06), signing (i01, k09),
logic members (i03, k08), enum members (g01, k27), a third member (k01),
two readers (i06, k07), a nested reader (k24), positional base (i08), hex
values (k26) move the boundary.

Forward alias: when the holder's type goes through an alias typedef
declared while its target was only forward-declared (`typedef cfg_t;
typedef cfg_t alias_t; typedef struct .. cfg_t;`), golden types the
element in NO package listing (k23, k23s scoped read, k23r reader in
another package, k23t `p::alias_t`), while the same file with the struct
defined before the alias follows the local-alias rule (k23c). A module
holder (k23m) and a module instance reading the package holder (k23i) are
typed: the clause is the package listings'.

Surelog's source is not cited for these: what golden shows is consistent
with the definition-listing compile of a package resolving an unqualified
local alias before the alias's typespec is complete (golden's definition
listing omits `alias_t` from the package's vpiTypedef list and points D at
the elaborated `struct_typespec (p::alias_t)`), and a forward-target alias
never completing; that reading is a lead, not the proof.

### Held-out grid (decl3, 106 cells + the master's 24)

Axes: the holder's type form (struct typedef, alias, alias of alias, alias
of a scoped / imported / forward-declared struct, anonymous struct, type
parameter with each default form, typedef of a type parameter), its
spelling (unqualified, scoped, imported), where the alias is declared, the
reader's type (struct, alias), parameter / localparam, the home (package,
another package, module body, module and interface port list, interface,
generate, class, `$unit`), overridden and two instances, the reader in the
holder's or another package or in a module, chains, signed and logic
members, enum members, unpacked struct, nested reader, three members, two
readers of one base, positional base, hex values. Batch k (28 cells) was
written after the rule was stated and its predictions recorded
(`PREDICT.k`): 27 of 28 held, the miss (k21, a scoped read of the own
alias: typed) added the unqualified-read clause; k23 (forward) added the
forward clause; k34 led to k34c, the scoped-name leak.

| set | cells | stamps (added over the base) | golden's reference at golden's object | golden's reference, object written otherwise by the base too | stamps golden lacks |
|---|---|---|---|---|---|
| round-2 binary, decl3 (104 cells then) | 104 | 193 | 130 | 14 | **49** |
| final, decl3 | 109 | 152 | 138 | 14 | **0** |
| round-2 binary, the master's 24 (ho583) | 24 | 53 | 44 | 8 | **1** (c18) |
| final, the master's 24 | 24 | 52 | 44 | 8 | **0** |

The 14 (decl3) and 8 (master's) are the head's, not this law's (the base
binary writes the same object untyped; `stamps.py` marks them
HEAD-OBJECT): the element of a SCOPED or cross-package read is a
parentless clone in ours, golden's is the base's own constant under the
base's pattern (e04 e04c e09r k02 k21 k21c k34r: golden's reference,
same name, same actual); the elaborated element hangs under the base's
pattern in ours and under the reader's in golden (k01 three members, k24
nested reader; c15 c21 in the master's set); the value is written UINT
where golden writes INT / HEX / DEC (g00 g01 k27 enum members, k26 hex;
c07 c08 c16).

Cells where golden types the element and ours does not (31 cells, 41
references; the same on the round-2 binary, none caused by this round):
the golden copies of the 14 above (e04 e04c e09r g00 g01 k01 k02 k21 k21c
k24 k26 k27 k34r); `$unit` and generate scopes the law does not walk (h06
h07 k31, h08 h09 k33; the round-1 listings clause); a positional base
(i08 i09; the round-1 span clause); an unpacked struct (f00 f01 k18), an
array element beside the read (g02 g03), an overridden module base (h03
h03c k30), e12, k09: residues of the head, the same with and without the
round-3 clauses. The master's notes' c05 c15 instance copies, c14 (class)
and c22 (array of struct patterns) stand as read there.

Verdicts: 36 cells NOT_EQUAL on the base are STRICTLY EQUAL on the final
binary (tests/probe/v11u583repro/cases/D3), 11 judge-equal with a strict
difference, 62 not equal; against the round-2 binary (the 104 cells run on both) 19 moved to
STRICT_EQUAL and 4 to STRICT_NOTEQUAL (d11 e12 k09 k34), none away.

### Switch identity

`decl3/ident3.sh` on the pass's 230 cases (tests/probe/r11u583repro,
v11u583repro; tools/probe/r11u583repro, v11u583repro grid, round2,
cases), the 109 decl3 cells and the master's 24 (363):
`R11U583_OFF=1` gives the base binary's bytes, and the three round-3
switches together (`R11V583_LOCALALIAS_OFF FWDALIAS_OFF
SCOPEDREADER_OFF`) give the round-2 binary's bytes, on every cell (0
differ). The final binary differs from the round-2 binary on 45 cells, all
cells of a round-3 clause (the alias, forward-alias and k34 cells and c18);
none of the 230 earlier cases moved.

On/off scan of the round-3 switches (`onoff.py --off
R11V583_LOCALALIAS_OFF,R11V583_FWDALIAS_OFF,R11V583_SCOPEDREADER_OFF
--pristine <round-2 binary>`, the surelog and uhdm2rtlil corpora in both
modes and the probe set): rows=46014 same=45995 DIFF=19 TIMEOUT=0 OFFDIFF=0. The 19
rows are this round's own D3 alias cases; no surelog, uhdm2rtlil or other
probe row changes bytes between the round-2 binary and the final one, and
with the three switches set every row is the round-2 binary's bytes.

### Gate

Prediction, written before the run (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"` on the frozen final binary): probe
regressions=0, conversions=3 (r11u224 TP/tp11, TP/tp14, r11u250
T/t02_member_read, as in round 2), only-fresh=79 (the pass's cases, all
EQUAL: 43 earlier, 36 under D3); surelog, uhdm2rtlil and svtests
regressions=0 conversions=0 changes=0 (the round-3 clauses only take
stamps away where a package's alias holder, a forward alias or a second
scoped reader of the same member stands; no suite row moves in the scan
above). Database bytes moved with the verdict unchanged: the round-2 list
(BlackBePipeInt default and testflags; no uhdm2rtlil row).

Observed (exit status 0): probe regressions=0 conversions=3 (r11u224
TP/tp11, TP/tp14, r11u250 T/t02_member_read NOT_EQUAL -> EQUAL)
changes=0 only-fresh=79; surelog regressions=0 conversions=0 changes=0;
uhdm2rtlil regressions=0 conversions=0 changes=0; svtests regressions=0
conversions=0 changes=0. As predicted. The TIMEOUT rows (one surelog
testflags row, one sv-tests row) are Surelog's timeouts on the golden
side, the same in the baselines (changes=0). No uhdm2rtlil row moves bytes
(the scan above; round 2: none either), so no downstream verdict can move.

Not proven: why Surelog's definition listing drops a local alias (the
reading in "The rule" is a lead); the clause follows a type parameter only
through unqualified defaults and stops at the first typedef, as measured;
a typedef alias declared in a class, or a package type parameter
overridden, is not reachable / not measured.

## Round 4 (golden v1.94): who else sees the reader — the imported copy

No independent verifier other than this one ran on round 4; it starts from
the third verified patch and the master's landing check of it: a module
that imports the package and reads the reader holds IMPORTED COPIES of the
package's parameters under the instance (both the definition and the
elaborated instance listing), and there the round-3 binary wrote 12
references golden lacks (master's cells m09, w01, w02, w03: a base whose
pattern holds a nested struct pattern; m23: a forward alias). Reproduced
with the round-3 binary: 12 beyond golden in those five cells, w07 (flat
base) STRICT_EQUAL.

Tools: `imp4/gen.py` writes the cells (axes below), `imp4/sect.py` counts
the typed constants of the reader's package per listing (D definition, E
elaborated, I under an instance's param_assign) for golden, the base and
the pass, `imp4/ident4.sh` the switch identity; cells are run with
`decl3/run.sh` and judged with the master's `stamps2.py` key (constant
header, value, reference name, actual; no parent). Strictly EQUAL cells
are probe cases under tests/probe/v11u583repro/cases/I4, the others stay
under `imp4/cells`.

### The rule as golden shows it

An imported copy of a package's reader (under a module, interface or
program instance that imports the package, in either instance listing, and
under another package that imports it) carries the member's typespec
exactly when the reader's own package ELABORATED listing does. Golden takes
the copy from that listing: where it is typed the copies are typed (F, LAL
local alias, CH chain, EN enum member, XZC, ARRL, N1L: E=1, I=2 in every
unit form), where it is bare the copies are bare (N1, N2 a nested pattern
at the first / last member, ARR an array pattern in a member, NEG a
negative leaf, XZ x digits, FWD forward alias, N1AL: E=0, I=0). This is
the refusal round 2 decoded for the package's elaborated listing
(`R11V583_ELABFLATFAIL_OFF`, `ELABFORM_OFF`) and round 3's forward alias
(`R11V583_FWDALIAS_OFF`), now applied to the copies; round 2's
`R11V583_INSTFLAT_OFF` (an instance types the element whatever the
expansion refuses) holds for an instance's OWN reader (t_N1_modrd,
t_N1_modrd2, t_N1_ifrd: typed, ours typed), not for an imported copy.

Minimal pairs (one property each; golden bare / golden typed):

| property | bare | typed |
|---|---|---|
| base member value a nested pattern vs the same bits as a literal | imp4/cells/b_N1_init | I4/b_N1L_init |
| a negative leaf in the base | imp4/cells/b_NEG_init | I4/b_F_init |
| x digits in the base | imp4/cells/b_XZ_init | I4/b_XZC_init |
| an array pattern in a member vs a literal | imp4/cells/b_ARR_init | I4/b_ARRL_init |
| forward alias vs target defined first | imp4/cells/b_FWD_init | imp4/cells/b_FWDC_init |
| another package importing the reader: its definition-listing copy with a local alias base (p's own definition listing bare in the same cell) | — | imp4/cells/q_LAL_qimp (I4/q_LAL_qnoimp: q holds no copy) |

The unit's form does not move the rule (F against N1 and FWD on 21 forms:
a statement read of the member or of another member, a continuous
assignment, a whole read, explicit `import p::C`, `import p::O` only, a
scoped read without import, an import in the module header, in `$unit`,
in an interface, in a program, in a generate block, a parameter override
`#(.P(C))`, a localparam `= C`, a function default argument, no read, no
import, two modules, one module twice, one importer that never reads, a
package importing p, a package re-exporting p). A program, a scoped read
without import and `import p::O` hold no copy of C (I=0 for every base).

One boundary golden shows that the law does not reproduce (an abstention,
named): a CONTINUOUS ASSIGNMENT of the instance that reads the member whose
value is the read (`assign o = C.b`, `C.b + 1`, in a generate block) types
that instance's ELABORATED copy in golden even where the elaborated listing
is bare (m_N1_assign, x_N2_assign, x_ARR_assign, x_NEG_assign,
x_XZ_assign, m_FWD_assign, m_N1_hdr, m_N1_two (u1 only: u2 reads `C.a`),
t_N1_asplus, t_N1_asgen2); an initial statement does not (m_N1_initb).
This is the cont_assign reduction (§ patMemberReadTs498 reproduces it for
the cont_assign's own constant) reaching the instance's copy. The round-3
binary typed both copies there (one golden's, one not); the fix types
neither.

### Fix (switch `R11V583_IMPORTCOPY_OFF`)

In `stampPatElemMemberRead583`, a param_assign whose reader belongs to a
package other than the listing's owner (an instance, or another package)
is an imported copy: it abstains where the package's elaborated listing
abstains (the unflattened base, the forward alias) and does not take the
package definition listing's local-alias abstention (q_LAL_qimp, golden's
reference named after the importing package). Dropped by `R11V583_OFF` /
`R11U583_OFF`.

### Held-out grid (imp4, 158 cells + the master's 64)

Axes: the base (B: flat, nested first / last member, nested member as a
literal, positional, negative leaf, x digits and their clean pair, enum
member, array-pattern member and its literal pair, local alias, forward
alias and its pair, scoped read in the reader, nested with an alias,
chains to a flat and to a nested base), crossed with the unit (M, 21 forms
above) for F, N1, FWD, with four unit forms for N2, NEG, XZ, LAL, POS,
ARR; task 4's listings (T, 14 forms for F, N1, LAL); the importing package
pair (Q).

| set | cells | typed constants added | golden's | beyond golden (must be 0) |
|---|---|---|---|---|
| round-3 binary, imp4 first 105 | 105 | 320 | 193 | **127** |
| final, imp4 | 158 | 358 | 358 | **0** |
| round-3 binary, master's ho583b (40) | 40 | 102 | 89 + m19 | **12** + m19 |
| final, master's ho583 + ho583b (64) | 64 | 140 | 135 | **0** of this round (5 = c07 c08 c16 m19: golden's reference on a constant the base writes UINT where golden writes HEX / INT / DEC, byte-identical to round 3) |

Cells where golden types and ours does not (final, 59 of 152 + q: the
counts collide on the key, so read per cell): the cont_assign abstention
above (11 cells); b_CHN_init (a base chained `O = O0` to a nested pattern:
golden types the elaborated listing and the copies, the round-2
unflattened-base refusal is narrower than golden there: the copies inherit
it, +2 against round 3); positional bases (POS: round 1's span clause);
the class, generate-under-two-instances and `$unit` listings (task 4
below); the importing-package and two-module cells where golden also types
the continuous assignment's or the importer's own constants (the base's,
not this law's).

### Task 4: listings no round varied (golden / ours, F base unless named)

| listing | golden | ours (final) |
|---|---|---|
| interface instance importing p (m_*_iface, two instances t_*_iface2) | copies follow the elaborated listing | same, beyond 0 |
| program importing p (m_*_prog) | no copy of C written | no copy |
| class in a module: property initializer `int v = C.b` (t_*_clsprop), class parameter `P = C` (t_*_clsparam), class localparam reader `'{a: 1, b: O.k}` (t_*_clsrd) | one more typed constant under the instance (F, LAL; N1: none) | not written (gap 1, not this law's site: the class's own listing) |
| function default argument `cfg_t c = C` (m_*_funcarg) | copies follow the elaborated listing | same, STRICT_EQUAL with F |
| generate scope with `localparam cfg_t L = C` under two instances (t_*_gen2) | 7 typed under the instances (F), 2 (N1) | 3 (F), 0 (N1): the generate scope's localparam is not walked (round 1's listings clause) |
| `$unit` reader `localparam p::cfg_t CU = '{a: 5, b: p::O.k}` (t_*_unitrd) | the unit's reader not typed | not typed |
| `$unit` import (m_*_unit) | copies typed (F: 5), bare (N1) | F 4, N1 0 |
| package importing p (q_*_qimp, m_*_pkgpkg) and re-exporting (m_*_export) | q's two listings and the module's copies follow p's elaborated listing | same; q's definition copy with a local alias now typed |
| a module or interface reader over the package's base (t_*_modrd, t_*_modrd2, t_*_ifrd) | typed (N1 too: an instance's own reader) | same |
| cont_assign forms (t_*_asA, asplus, asscoped, aswhole, asgen2) | F typed; N1 only `C.b` / `C.b + 1` / in a generate block | F same; N1 abstains (above) |

### Switch identity

`imp4/ident4.sh` (PREV = the round-3 binary) on the pass's 339 cases
(tests/probe/r11u583repro, v11u583repro; tools/probe/r11u583repro,
v11u583repro with decl3 and round2), the master's 64 cells and the 158
imp4 cells (561): `R11U583_OFF=1` gives the base binary's bytes, and
`R11V583_IMPORTCOPY_OFF=1` gives the round-3 binary's bytes, on every cell
(0 differ). The final binary moved against round 3 on 76 cells, every one
an imported-copy cell (m09 m12 m23 w01 w02 w03 of the master's, 70 of
imp4); none of the pass's 339 earlier cases moved.

### Gate

Prediction, written before the run (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"` on the frozen final binary): probe
regressions=0, conversions=3 (r11u224 TP/tp11, TP/tp14, r11u250
T/t02_member_read, as in rounds 2 and 3), only-fresh=102 (79 of the
earlier rounds and the 23 I4 cases, all EQUAL); surelog, uhdm2rtlil and
svtests regressions=0 conversions=0 changes=0 (the round-4 clause takes
stamps away from imported copies of a package reader whose base is
unflattened, and types an importing package's definition copy with a
local alias; no suite row is equal before and touched). Database bytes
moved with the verdict unchanged: BlackBePipeInt in both modes as in round
2 (no uhdm2rtlil row).

Observed (exit status 0): probe regressions=0 conversions=3 (r11u224
TP/tp11, TP/tp14, r11u250 T/t02_member_read NOT_EQUAL -> EQUAL) changes=0
only-fresh=102; surelog regressions=0 conversions=0 changes=0 (one
testflags TIMEOUT, Surelog's on the golden side, as in the baseline);
uhdm2rtlil regressions=0 conversions=0 changes=0; svtests regressions=0
conversions=0 changes=0. As predicted. BlackBePipeInt (default and
testflags) is byte-identical to the round-3 binary's; no uhdm2rtlil row
moves bytes, so no downstream verdict can move.

### Verdict (round 4)

**ACCEPT-WITH-FIX** for § patElemMemberReadTs583: one clause added under
`R11V583_IMPORTCOPY_OFF` (the imported copy follows the package's
elaborated listing); 0 references beyond golden on the 158 imp4 cells and
the master's 64; residues named above (the continuous-assignment copy,
the chained nested base, the class and generate listings).

Not proven: why a continuous assignment reaches the instance's copy and a
statement does not (read as the cont_assign reduction, a lead); whether an
imported copy follows the elaborated listing in the round-2 value-form
refusals beyond the negative leaf and x digits measured here (real, cast
leaves in the base's other member: the clause reads the same `elabBare`
set, so it abstains there too, which is safe).

## Landing check (master, land-change 1a)

The patch of round 4 was rebased on pass 597 (no conflict). The master's
landing check ran four times on this pass: on round 1's patch the base
and the reader declarations were held out (24 cells; the alias boundary
of round 3 came from it), on round 3's the importing module (40 cells;
the imported copy of round 4 came from it), and on this patch the value
and the type of the member that is read.

The judge is `stamps2.py` (beside this file): every typed constant
(constant header, value, name of its ref_typespec, header of the
actual) counted in golden v1.94, in the base binary (the head) and in
the landing binary, without the constant's parent in the key. A key the
landing binary holds more often than the base and more often than golden
is a reference golden lacks.

Pairs rerun (typed constants added / of them beyond golden):

| pair | bare side | typed side |
|---|---|---|
| imp4/b_N1_init / I4/b_N1L_init (nested pattern against the same bits as a literal) | 1 / 0 | 4 / 0, STRICT_EQUAL |
| imp4/b_NEG_init / I4/b_F_init (a negative leaf) | 1 / 0 | 4 / 0, STRICT_EQUAL |
| imp4/b_ARR_init / I4/b_ARRL_init (an array pattern against a literal) | 1 / 0 | 4 / 0, STRICT_EQUAL |
| imp4/b_FWD_init / imp4/b_FWDC_init (a forward alias) | 0 / 0, the base's bytes | 3 / 0 |
| D3/d01_alias / D3/d00_direct (a local alias, round 3) | 1 / 0, STRICT_EQUAL | 2 / 0, STRICT_EQUAL |

The 48 cells of the two earlier landing checks on the landing binary:
67 typed constants added, none beyond golden but the one of m19 (below).

Held-out cells (cases/landing, 24): a package base and a package reader
of both members, the package imported by a module that reads the reader;
the members are `logic [7:0]` from sized hex and from unsized literals,
`bit`, `byte` and `shortint`, `longint`, `integer` and `time`, a signed
vector from a sized negative literal, binary and octal literals,
expressions, `$clog2` and a conditional, `'1` / `'0`, z digits, another
parameter, enum names, a packed array, a union; the base written with
`default:`, positionally, as a concatenation, as a cast, as a function
call; an unpacked struct of a real and a string; a reader of another
struct type; three members of three types.

| result | cells |
|---|---|
| typed constants added, each golden's reference at golden's constant | 18 (110 constants) |
| the base's bytes (the law abstains: `$clog2` / conditional, a parameter member, `default:`, concatenation, cast, function call) | 6 |
| of the 18: base not equal, landing binary STRICT_EQUAL (t02, t11, t23) | 3 |

In nine cells 16 of the added keys are not golden's by their VALUE alone:
the constant of the imported copy is written `UINT:255` where golden
writes `HEX:ff` (BIN, OCT, DEC, INT the same; t01, t03, t04, t05, t08,
t09, t14, t15, t22, and m19 of the earlier cells). The base binary writes
that constant with the same value before the law types it, and with the
value left out of the key no reference is beyond golden in any cell. In
t05 the base also writes the imported copy of a `longint` member's
5000000000 as 705032704 (32 bits kept): the same object, the base's, and
a head of its own (the element constant of an imported reader keeps the
literal's base and width in golden).

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe r11u224repro TP/tp11, TP/tp14 and r11u250repro T/t02_member_read to
EQUAL, 102 new cases, all EQUAL. No Surelog-suite, uhdm2rtlil, sv-tests or
downstream verdict moves.

Bytes against the control sweep: in the Surelog suite only BlackBePipeInt
(both modes; its first divergence is closed, the row stays CMP_NOTEQUAL at
a later constant), no uhdm2rtlil and no downstream database.
