# Pass 760, verifier (v11u760repro)

Base: 4027cffc7 (the pushed head; passes 757 and 754 landed after the
implementer's base). The implementer's patch was moved onto it by the
master; its build is `rebased.bin`, the head's `base.bin`, the verified
build `verified.bin`. Every cell runs with `--nobuiltin` in the parse (d)
and elaborated (e) views against Surelog v1.96's golden; objects are
judged by identity (kind, name, line, parent kind: golden / base / ours)
and reader by reader (which variable binds which copy), not by verdict
alone.

## Verdict per law

| Law | Verdict |
|---|---|
| § clsImpCopySpecPair760 | ACCEPT-WITH-FIX: the net-with-a-delay abstention took up to three arguments where golden takes one (§ delayOneArg760v); a class-scoped type argument got a located pair over the listing golden does not write (§ typeArgFormAbstain760v) |
| § clsPropOwnTdAliasCopy760 | ACCEPT-WITH-FIX: extended to `time` and multi-dimensional packed typedefs, which golden copies alike (§ tdKindsTimeMultiDim760v) |
| § pureRetOwnTdAliasCopy760 | ACCEPT-WITH-FIX: the same extension (§ tdKindsTimeMultiDim760v); with § inheritedVecRetNoClone760v the in-body override of the prototype no longer leaves a key above golden's and the base's (T/t21) |
| § inheritedTdRetNoTwin760 | ACCEPT-WITH-FIX: its packed logic face added (§ inheritedVecRetNoClone760v): an in-body or out-of-body method returning the bare name of an inherited packed logic typedef binds the listing as golden does |

## Switches

| Switch | Law | Site |
|---|---|---|
| `R11V760_DELAYONEARG_OFF` | § delayOneArg760v | src/ModuleEmit.cpp, inside § clsImpCopySpecPair760 |
| `R11V760_TYPEARGFORM_OFF` | § typeArgFormAbstain760v | src/ModuleEmit.cpp, inside § clsImpCopySpecPair760 |
| `R11V760_TDKINDS_OFF` | § tdKindsTimeMultiDim760v | src/UhdmExporter.cpp (property), src/TaskFuncEmit.cpp (pure return) |
| `R11V760_INHVECRET_OFF` | § inheritedVecRetNoClone760v | src/TaskFuncEmit.cpp, before modTdRetCloneSymbolic20's clone; also off under `R11U760_INHERITTWIN_OFF` |

`R11U760_OFF=1`: verified.bin gives base.bin's bytes on all 183 cells of
both passes in both views (366 of 366, exit 0 everywhere). `R11V760_OFF=1`:
verified.bin gives rebased.bin's bytes on all 366. Each implementer switch
alone on rebased.bin (160 runs each): CLSIMPSPEC moves 38, CLSPROPTDCOPY 40,
PURERETTDCOPY 18, INHERITTWIN 8 runs, no crash.

## Item 1: the merge

- The 30 cases of tests/probe/r11u760repro read STRICT_EQUAL on
  rebased.bin in both views (60 of 60), as on the implementer's final.bin;
  every verdict of the implementer's 50 tools cells is the one it reported.
- `R11U760_OFF=1`: rebased.bin = base.bin on all 80 cells in both views
  (160 of 160); with the four switches set together, the same (160 of 160).
- The neighbours (all cells of tests/probe and tools/probe of passes 206,
  412, 747, 751, 753, 754, 757, 758 in both views, 3934 runs, base.bin
  against rebased.bin): byte-identical except four cells, all nearer
  golden, no key above golden's and the base's (idnew 0):
  r11u747 R/k10 (objects beyond golden 6 to 4, both views), v11u206 D/d03
  (3 to 1: law 412's weakly referenced `int_typespec i_t` twin of `K::i_t`
  is gone, golden has none; strict `line(2)` to `line(1)`, objects 23 to 21),
  v11u412 VR/vr05 (4 to 2, both views; not named by the implementer, it is
  evidence under tools/probe, not a gate case), v11u747 landing/z02
  (CMP_FAIL to STRICT_NOTEQUAL `line`, no object added). Cells where slang
  rejects the source exit 3 on both binaries alike (six cells).
  On verified.bin the same, see "Neighbours on the verified binary".
- Where a law of this pass meets 754 and 757: the 305 cells of pass 754
  (typedefs through an interface port, function locals) and the 252 of
  pass 757 (explicitly imported subroutines) give the base's bytes.

## Item 2: q01, reader by reader

Golden writes, for each package variable `res #(...) v` of q01, eight
`class_typespec 'res'` objects: the four package listings (gp, gp top, up,
up top) parented at their class_var, and four unparented: the two class
copies (class `user` of package up, class `local_user` of module top), the
module's copy and the module's def-view logic_net copy.

| Variable | Reader | Golden | Base | Ours (verified) |
|---|---|---|---|---|
| r_int `#(int)` | class copies (2) | unparented, pair at the formal | parented at a ref_typespec, bare | golden's |
| r_int | package listings (4) | parented at the variable | unparented (the base's) | the base's |
| r_int | module copy, def-view net | unparented, pair (net spanned 16:3-16:13) | unparented, bare | the base's |
| r_byte `#(byte_t)`, r_item `#(item)` | every reader | bare (Surelog's net with a delay) | bare; class copies parented at a ref_typespec | the base's (abstains) |
| r_two `#(byte_t, 8)` | class copies (2) | unparented, unlocated pair over a `byte_t` copy | parented at a ref_typespec, bare | golden's (§ delayOneArg760v; rebased.bin: the base's) |
| r_named `#(.T(item))` | class copies | unparented, bare | parented at a ref_typespec | the base's (abstains) |
| r_plain `res` | class copies | unparented, bare | parented at a ref_typespec | the base's |
| r_td `byte_res_t` | | not a class_typespec 'res' in golden's copies | | the base's |

So the law's copies equal golden's for the readers it takes. The key
`class_typespec 'res' 16:3` unparented is golden 4, base 6, ours 8: our 8
are golden's 4 readers (two of them the law's) plus the four package
listings that the base writes unparented where golden parents them. The
excess is the base's listings, by name; the law replaces the base's two
class copies (parented at a reference) with golden's two (unparented) and
adds nothing. On verified.bin the same holds for 19:3 (r_two): golden 4,
base 6, ours 8. Readings of q01 (objects beyond golden / golden's missing,
by key): parse base 36/103, rebased 36/95, verified 36/79; elaborated base
55/109, rebased 53/100, verified 49/83. No golden object lost.

The parent clause on minimal pairs (one line differs):
V/v15 (no module imports gp: the class copy of package up is parented at
its variable) against V/v16 (`import gp::*;` in top: unparented); V/v19
(one of two modules imports) against V/v20 (neither): golden and ours
agree on all four. A module instantiated three times in a generate loop
(V/v21): one class copy, golden's.

## Item 3: golden's one rule for a class typedef of a scalar or vector

Measured on the W grid (one declaration per cell, `typedef logic [7:0]
t_t;` and `typedef int unsigned t_t;` in a class, counts of the typedef's
typespec by parent, parse view; tests/probe/v11u760repro/cases/W and the
residues under tools/probe/v11u760repro/cases/W):

| Declaration typed by the bare `t_t` | Golden's copy | Parent | Alias name | Law |
|---|---|---|---|---|
| property, static, rand, const, local (w01-w03, w17, w18) | one | the variable | `<prop full name>::t_t` | § clsPropOwnTdAliasCopy760 |
| `t_t a, b;` (w13), two declarations (w16) | one per variable | each variable | each its own | § clsPropOwnTdAliasCopy760 |
| unpacked property `t_t a [2]` (w20) | one | the element variable | | the base's (equal) |
| localparam, parameter in the body (w04, w05) | one | the parameter | | pass 759 (clsParamTdCopy759) |
| in-body function local (w06) | one | none | `t_t` | pass 759 (clsScalarTdDeclCopy759) |
| in-body function return (w08) | one | none | `t_t` | tdAtomRetAliasTwin412 / modTdRetCloneSymbolic20 (base, equal) |
| pure virtual prototype return (w09) | one | none | `t_t` | § pureRetOwnTdAliasCopy760 |
| extern prototype + out-of-body return `c::t_t` (w11) | one | none | | base: three for the logic vector (above golden, the base's), one for int (equal) |
| formal of an in-body function, task, pure prototype, extern prototype with out-of-body definition (w07, w10, w12, w14, w15, w19) | none: binds the listing | | | the base's |

So: every VARIABLE or PARAMETER the class declares with the type gets
its own copy (parented at it; a function's local or return value is a
variable of the function, unparented), one per declarator; a formal
(io_decl) never does. Prediction for c01 with both passes: golden's 8
`byte_t` copies are the listing, `data` (property, this pass), `FILL`
(localparam, 759), `d` and `t` (in-body locals, 759), `mix`'s return (412,
base), and the two formal copies at their own spans (26:25, 32:26, base);
the base also writes two copies at the out-of-body task's formal (39:23),
which golden binds to the listing. Base 6, this pass 7 (data, measured),
759 alone 9 (its verifier's measurement), both together 10 = golden's 8 +
the base's two at 39:23: the number the master expects. The pass 759 patch
was not built on top of this one (a full rebuild; the master does it at
landing).

## Item 4: q02 by cause

Parse view: objects beyond golden 16 / 16 / 16 (base / rebased / verified),
golden's missing 32 / 11 / 11; elaborated 16/16/16 and 45/14/14. What is
left, by cause:

1. `e_t` (an enum class typedef): the listing differs (the base's; the
   law abstains, implementer's s16).
2. The derived class's in-body overrides `size`, `key`, `kind` returning
   the INHERITED typedefs: golden writes a `ref_var` at the return type
   token bound to the listing; ours an int_var / bit_var / enum_var (the
   base's, implementer's p11). § inheritedTdRetNoTwin760 binds the
   listing there for int (T/t30 against T/t31, a minimal pair), and
   § inheritedVecRetNoClone760v for packed logic (T/t35 against T/t36);
   the var kind stays the base's.
3. `nib_t` (a PACKAGE logic vector typedef) read by the property `m_nib`
   and by the pure prototype `nib()`: golden writes copies there (alias
   `p::base::m_nib::nib_t` and `nib_t`, instanced at the package); ours
   bind the listing. Outside this pass's predicate (its own class's
   typedef); in the small cells T/t32 and T/t33 the base already writes
   golden's copy, so it is q02's context (a virtual class with many
   readers), the base's residue.
4. `$display` hier_path ordering (the base's).

The law-4 pair asked for: an override in the derived class, out-of-body
(T/t28 inherited int: listing, against T/t29 own: twin) and in-body
(T/t30 against T/t31), golden's object on both; a task formal of an
inherited typedef (T/t22) binds the listing in golden and ours (no twin
either way: formals never get one).

## Item 5: law 412 narrowed

All cells of tests/probe and tools/probe of r11u412 and v11u412 (170, both
views): the base's bytes except v11u412 VR/vr05, nearer golden (objects
beyond golden 4 to 2, idnew 0). v11u206 D/d03: the object that moved is
law 412's twin `int_typespec (i_t)` with its alias, which golden does not
write for `function K::i_t g()` in an unrelated class B: gone, strict
`line(2)` to `line(1)` (the remaining field is the base's class_var span).

## Item 6: the Surelog findings

(a) U/u01 (`function lru::new(lru::size_t max_size = 256);`, `size_t`
declared in the base class): Surelog writes `unsupported_typespec
(lru::size_t)` 8:21-8:26 instanced at package p for the formal, SILENTLY:
no message, `[ERROR] : 0`, exit status 0, in both views. So it is golden's
rule (a class-scoped name reaches only the class's own typedefs), not a
crash or an error: it is the next cause of the 16 rows to REPRODUCE,
not a bug to abstain on. It still reads against LRM 1800-2017 8.23 (the
class scope resolution operator reaches inherited members), so it is
recorded as a Surelog deviation too. Note the out-of-body RETURN
`function c::t_t c::f()` with `t_t` inherited (T/t23) is the other way:
golden binds the listing there and the base writes an
unsupported_typespec (`c::t_t` 8:12): the two faces are not the same rule.

(b) X/x01, X/x02: `[ERR:CP0317] dut.sv:7:11: Undefined type "cache".`
`[ERROR] : 1` in both views: Surelog's database has an error, it is not a
golden, the cells are not evidence (their STRICT_EQUAL reading on our
binary means nothing). A real Surelog bug: LRM 1800-2017 23.9 (a name in a
generate block resolves upward to the module, x02) and A.1.4 (a class
declaration is a generate item, x01).

(c) `-elabuhdm`: Surelog dies of a segmentation fault (exit 139) after
`[INF:UH0707] Elaborating UHDM...`. Smaller than the implementer's: V/v01
(a package variable `res #(int) pv;`, the package imported into `$unit`, a
`$unit` class) dies alike; a one-argument `#(byte_t)` (V/v02, a net with a
delay for Surelog) does not. Cells without an elaborated golden: 14 of the
implementer's (b01, c01, c03, c09-c13, c17-c19, c22, c24, c25) and 15 of
mine (V v01, v03-v06, v08, v11-v13, v23-v28): evidence in the parse view
only. No LAW case stands on a missing elaborated golden: every case under
tests/probe/r11u760repro and tests/probe/v11u760repro reads STRICT_EQUAL
in both views.

## Item 7: parents

`strictcmp.parent.bin --parent 1` on the 88 cells (both views) that
uhdm-cmp reads equal on the base: verified.bin gives the base's reading on
every one. The law-1 cells are CMP_FAIL before and after (the strict
comparator stops at stage 1 there, `--parent 3` reads nothing), so law 1's
parents were read reader by reader with `ctsrefs` (item 2): every class
copy the law writes has golden's parent (none when a module imports the
package, the variable otherwise: v15/v16, v19/v20, c23/c24, c14).

## The verifier's fixes

1. § delayOneArg760v (`R11V760_DELAYONEARG_OFF`). The implementer's
   abstention read "a package item with one to three arguments, none a
   keyword type, is Surelog's net with a delay". Golden: only ONE argument
   is (V/v02 bare, V/v03 `#(byte_t, 8)` the unlocated pair on every class
   copy; V/v07 against V/v06 with three; V/v09 against V/v08 with two
   type arguments; q01 r_two). Rebased.bin left those class copies bare
   and parented at a reference; verified.bin writes golden's.
2. § typeArgFormAbstain760v (`R11V760_TYPEARGFORM_OFF`). A BREAK on
   rebased.bin: V/v27 (`res #(gp::byte_t) tmp;` in an out-of-body
   constructor, a `$unit` class copies it): the law wrote a pair LOCATED
   at the formal (3:20) over the listing `bit_typespec gp::byte_t`; golden
   writes an UNLOCATED pair over an `unsupported_typespec gp::byte_t` at
   the argument. Three new keys golden lacks (idnew 3). Now the law
   abstains on a type argument that is neither a bare name nor a keyword
   type: the base's bytes (V/v26 alike).
3. § tdKindsTimeMultiDim760v (`R11V760_TDKINDS_OFF`). Golden copies a
   `time` typedef (T/t01 property, T/t02 pure return) and a
   two-dimensional packed typedef (T/t03, T/t04) exactly as an int or a
   one-dimensional vector; the laws abstained there (CMP_FAIL, the copy
   missing). Now STRICT_EQUAL in both views.
4. § inheritedVecRetNoClone760v (`R11V760_INHVECRET_OFF`, also off under
   `R11U760_INHERITTWIN_OFF`). T/t21 (a virtual base with a pure
   prototype returning `t_t`, `logic [7:0]`; a derived class overriding
   it in-body): rebased.bin added golden's copy at the prototype, while
   the base's alias clone at the override's return (golden: a ref_var
   bound to the listing) stayed: the unparented `logic_typespec t_t` key
   at 2 against golden's 1 and the base's 1, objects beyond golden 5 to
   10. The clone comes from modTdRetCloneSymbolic20; golden binds the
   listing for any method returning the bare name of a packed logic
   typedef its class inherits (T/t35 against T/t36, a minimal pair).
   The new branch binds the listing and keeps the return type's span;
   the class-scoped spelling `b::t_t` gives golden a NAMELESS copy (T/t09,
   T/t10) and is left to the base (a first version without that guard
   lost golden's range objects there; caught on the grid). T/t21: objects
   beyond golden 5 / 10 / 5 (base / rebased / verified), no key above;
   T/t35: 10 / 10 / 5.

## The held-out grid

183 cells in all (80 of the implementer's, 103 of mine), both views, every
exit status 0 (slang, our binary, uhdm-dump, both comparators):

| Group | Axis varied | Cells |
|---|---|---|
| V | law 1: the argument (keyword int, vector, string; a typedef; a class; a value; two and three arguments; two types; a value first; an expression; a scoped type; two values), the reader (a `$unit` class, a module class, a class of another package), the module import (none, one, one of two modules), generate (a module in a three-iteration loop; in an if), the variable (package item against hoisted constructor local) | 28 |
| T | laws 2-4: time, two-dimensional, signed, reg; an interface class; a shadowing typedef; a class-scoped property type; a parameter-dependent range; two classes; a class in a module beside a generate loop; a module instantiated in a generate loop; inherited against own returns in-body and out-of-body, int and logic, bare and scoped; a task formal; package typedefs | 37 |
| W | item 3: one declaration per cell, 21 declaration forms by two typedef kinds | 42 |

Coverage on golden's behaviour (parse view): of the cells where golden
writes the property copy, the pure return copy or the class copy pair, the
verified binary writes it in every one except the named residues below.
Strictly EQUAL in both views on verified.bin: the implementer's 30 and 52
of mine (50 moved to tests/probe/v11u760repro with LAW files; the two
empty-class controls W/w21 stay as evidence); the base read 23 of mine
equal. Our binary exits 0 on every run of the grid (366 runs, both
binaries); every database of ours dumps.

What every cell has in common, and the cell that flips it: one package per
generic (V/v15-v20 add a second); the generic named `res` with `T` first
(V/v28 puts a value first); one variable per package (q01 has seven); the
typedef declared before its use (legal SV demands it); the class not
parameterized (T/t18, T/t19 parameterize it); one class per typedef name
(T/t20 two); the copy readers not reading the variable (q01's readers call
it).

## Residues

1. The package listings of an imported specialization are unparented
   where golden parents them at the variable (the base's); with the law's
   class copies now unparented too, the key `class_typespec <G> ^none`
   stands above golden's by the listings (q01, V/v10 v16 v18 v19 v21 v22,
   C/c01 c06 c09 c12 c15 c22 c24 c25).
2. The copies the law abstains on keep the base's parent at a reference
   (golden: none): one argument, no list, a named argument (V/v02, q01).
3. A class-scoped type argument (V/v26, V/v27): golden's
   unsupported_typespec pair, not written.
4. A typedef whose range reads a class parameter (T/t18, T/t19): the copy
   is golden's; its inner `ref_obj W` keeps the listing's full name
   `c::t_t::W` (the base's listing has it too) where golden writes
   `pk::c::a::t_t::W` (property) and `t_t.W` (pure return): STRICT_NOTEQUAL
   `fullname` (CMP_FAIL before).
5. In-body overrides returning an inherited typedef: golden's ref_var
   (ours the base's int_var / logic_var), p11, q02, T/t21, T/t30, T/t35.
6. An out-of-body return of the logic vector typedef `c::t_t`: three
   clones where golden has one (W/w11_lv, the base's).
7. The implementer's residues stand (C cells, s19, string, real, enum).

## Neighbours on the verified binary

All cells of tests/probe and tools/probe of passes 20, 206, 251, 412, 729,
733, 747, 751, 753, 754, 757, 758 (the laws the new branch of
§ inheritedVecRetNoClone760v stands beside included), both views, base.bin
against verified.bin: 5296 runs, 5276 byte-identical; the four movers of
item 1 and nothing else, each with rebased.bin's bytes; the other runs are
the cells slang rejects (exit 3 on both binaries) and two cells of pass
753 on which both binaries exit 4 alike.

## Prediction for the gate (written before it ran)

- probe: `regressions=0`. Fresh: the 30 cases of r11u760repro and the 50
  of v11u760repro, all EQUAL. Changes: v11u206 D/d03 (STRICT_NOTEQUAL
  `line`, fewer objects). No other probe row moves: the r11u747 k10,
  v11u412 vr05 and v11u747 z02 movers are tools/probe evidence, not gate
  rows.
- surelog: `regressions=0 conversions=0`. SimpleUVM, Scoreboard,
  SeqDriver, MiniAmiq stay STRICT_EQUAL; BuildUVMPkg stays not equal in
  both modes with its bytes moved.
- uhdm2rtlil: `regressions=0 conversions=0`, no change.
- svtests: `regressions=0 conversions=0`; the 156 UVM rows stay
  NOT_EQUAL with their bytes moved toward golden.
- content scan: the 156 UVM rows and BuildUVMPkg (both modes) move toward
  golden; the fresh cases; v11u206 d03; the known RAW_STRICT_EQUAL noise
  (t07, sv-tests rows whose databases hold the work directory). No equal
  row moves.

## Gate and content scan

One gate on verified.bin, stages probe, surelog, uhdm2rtlil, svtests;
exit status 0:

    probe       regressions=0 conversions=0 changes=1 only-fresh=80 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

The probe change is v11u206 D/d03 (`line(2)` to `line(1)`), the fresh rows
are the 30 + 50 cases, all EQUAL: as predicted. SimpleUVM, Scoreboard
(default), SeqDriver, MiniAmiq read CMP_EQUAL / strict equal in every mode
they run (Scoreboard testflags is SLANG_REJECT, as in the baseline). The
one sv-tests TIMEOUT row is the baseline's.

Content scan against the control sweep of 4027cffc7: 239 rows moved, each
as predicted: the 156 UVM rows of sv-tests (NOT_EQUAL), BuildUVMPkg in both
modes, v11u206 d03 and the 80 fresh cases (ONLY_SWEEP); two RAW_STRICT_EQUAL
pairs (r11u123canon t07, the known noise; Tnoc, whose object keys read
identical). No equal row moved.

The UVM rows against golden (object keys; all 35 rows whose first
divergence moved and a sample of five of the 120 whose head stayed): every
row nearer golden, objects beyond golden plus golden's missing down by 2
to 834 a row; golden's missing fell on every row, objects beyond golden
never rose. Keys above golden's and the base's count are parents only:
`class_typespec 'uvm_resource' ^none` (the law's class copies unparented
as golden's; the base's listings stay unparented where golden parents them
at `__tmp_rsrc__`, residue 1: totals per line base = ours), and in two rows
the law's pair copies of `uvm_bitstream_t` and `uvm_integral_t` at the
type parameter, golden's two, beside one copy the base writes at a
reference above golden's (the base's).

First divergence (uhdm-cmp) of the 156 UVM rows, base, then verified:

| Head | base | verified |
|---|---|---|
| ref_typespec (uvm_pkg::uvm_component::CONFIG_DEFAULT) | 120 | 120 |
| class_typespec (uvm_resource) | 35 | 0 |
| array_var (uvm_pkg::uvm_lru_cache::keys::key) | 0 | 18 |
| unsupported_typespec (uvm_lru_cache::size_t) | 0 | 16 |
| logic_var (abc_pkg::ABC_layering::rq) | 0 | 1 |
| package uvm_pkg (file) | 1 | 1 |

The 16 `uvm_lru_cache::size_t` heads are Surelog's finding (a), the next
cause to reproduce. BuildUVMPkg (both modes): head unchanged (ref_typespec
CONFIG_DEFAULT); golden's missing 2272 to 2270 (`int_typespec size_t` at
`m_max_size`, the property copy of § clsPropOwnTdAliasCopy760, and its
ref), objects beyond golden 2348 unchanged, no key above golden's.

## Landing check (master, land-change 1a)

The verified patch was written on the head before pass 759 and is
landed after passes 759 and 761 (one landing gate with pass 761): a
three-way apply without a conflict; the change of each of the three
sources equals the verifier's tree line for line. On the landing
binary, against the binary of the head with pass 761, both modes,
every run of our binary exits 0:

- The 80 equal cases of this pass (implementer's 30, verifier's
  50): all read STRICT_EQUAL in both modes. 74 give the verified
  binary's bytes; six (C c02, c05, c08; V v02, v07, v09) differ
  from them by pass 759's § pkgVarTsParent759 alone, which the
  verifier's base did not hold: the typespec of a package variable
  hangs at the variable, two parent differences against golden
  fewer in each.
- Two held-out cells of the master (`landing/z01`: handles of a
  generic class as package variables, copied by importing modules,
  a class of the compilation unit and a second package; `landing/z02`:
  class typedefs on properties, pure virtual returns and overrides
  in a derived class): both stay not equal and move nearer golden
  in both modes (order-free distance 532 to 374 and 130 to 37 dump
  lines in the parse view, 622 to 438 and 228 to 70 elaborated); no
  key stands above golden's and the control's count (the
  unparented class typespec the implementer's patch held above
  golden's count on `z01` is gone with § delayOneArg760v), no
  golden object is lost.
- The held-out cell of pass 759 where the two passes meet
  (v11u759repro `landing/z01`) moves nearer in both modes (109 to
  79, 143 to 85). The copies of the typedef `byte_t` read golden 8,
  control 9, landing 10: the copy this pass adds is golden's (a
  property typed by the class's own typedef); the two above golden
  are the base's at an out-of-body task's formal, the residue pass
  759 named, as the verifier predicted (item 3).
- 40 further held-out cells of passes 745 to 761 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate with pass 761 on the binary that holds both passes,
exit 0, `regressions=0` on all five stages. Of this pass: no row
changes its verdict; one open probe case changes within its status
(v11u206repro D d03: two line differences to one), as predicted; the
80 new probe cases read EQUAL. Content scan against the control
sweep of the head: BuildUVMPkg in both modes and the 156 UVM rows of
sv-tests (not equal before and after, nearer golden by the
verifier's reading), d03 and the new cases. Beside them the bytes of
16 equal probe cases of passes 414, 595 and 749 (returns and
variables typed by typedefs) differ from the control's: the binary
of pass 761 alone gives the control's bytes on each, so the move is
this pass's; the dumps of control and landing database are
identical line for line and each reads equal to its golden with
parents compared, before and after: object ids alone.
