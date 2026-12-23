# Pass 653, verifier (v11u653repro)

Base feccfdfdd (pins slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch (written on 1faf39aff) applied with `git apply -3`;
the one conflict, `src/law/LawState.h`, kept both sides (the pass-653 state
block follows pass 648's). Direction everywhere: LHS, `<`, golden = Surelog;
RHS, `>` = ours.

## Verdict per law

| law | verdict | what broke | fix (switch) |
|---|---|---|---|
| § anonEnumPackedDimTs653 | ACCEPT-WITH-FIX | (1) a subroutine's formal argument: the wrapper at the first member, parentless, where golden spans it from `enum` and parents it at the io_decl (key beyond golden and base; E e20, e31). (2) a local of a block statement inside a function: the elaborated call fold (older law 497's typing, wrong there on the base too) deep-clones the local's typespec, thirteen objects beyond golden where the base's clone was one (E e30, e34, e35). (3) an initialized subroutine local: the wrapper parented at the initializing assignment, golden at the scope (E e21, e29, e32). (4) a base written as a typedef name: buildEnumTs's implicit-ref arm replaced the typedef-clone base ref with a bare one, orphaning the clone's ref (E e23). | (1) § anonEnumDimArgAbstain653v `R11V653_DIMARG_OFF` (abstains); (2) § anonEnumDimFnBlock653v `R11V653_FNBLOCK_OFF` (abstains); (3) § anonEnumDimInitParent653v `R11V653_INITPARENT_OFF`; (4) § anonEnumDimNamedBase653v `R11V653_NAMEDBASE_OFF` |
| § anonEnumPackedDimVar653 | ACCEPT | nothing on the held-out grid (interface, program, static and rand class properties, task and named-block locals, static initial local, union member, two variables of one declaration, initializer, parameter and operation bounds, two dimensions ascending, signed, member range, package variable with initializer, child module of two instances) | |
| § anonEnumDimRefCopy653 | ACCEPT-WITH-FIX | a member valued by a scalar token (`1'b1`, `'b0`, see the literal law) had a SCAL value the arm's value filter refused, so the reference bound the listed constant where golden mints the fresh copy (L l36, l40) | part of § anonEnumScalarLit653v (`R11V653_SCALARLIT_OFF`) |
| § caSelLhsEnumRhsFold653 | ACCEPT-WITH-FIX | the cloned Lhs parented only a TOP-level part select's bounds: a part select under a var_select, a concatenation, a hier_path or an unpacked element kept parentless bounds where golden parents them (F f05, f07, f31, f39, f40, f41: two keys beyond golden and base each, cells STRICT_EQUAL) | § caSelLhsBoundsDeep653v `R11V653_SELBOUNDDEEP_OFF` |
| § anonEnumBasedLitValue653 | ACCEPT-WITH-FIX | (1) the scalar tokens `1'b0` `1'b1` `'b0` `'b1` (either case of b) are lexer tokens Surelog values Scalar: `SCAL:<d>`, size 1 written, no size unsized; the law wrote UINT / INT (L l03, l34, l36, l37, l40). (2) the law abstained on a `$unit` inline enum (`!unitEnum9`), a clause with no pair; golden evaluates it (L l15: UINT:60) | (1) § anonEnumScalarLit653v `R11V653_SCALARLIT_OFF` (value; the fold's decompile and vpiScalar const type; the reference copy accepts SCAL); (2) § anonEnumUnitInline653v `R11V653_UNITINLINE_OFF` |

Every fix is under `fixOn(653, ...)` and inside its law's `lawOn` guard:
`R11V653_OFF=1` gives the implementer's bytes, `R11U653_OFF=1` the base's.

## Reproduction (verified binary, this base)

- s:EnumPackedDim default and testflags: CMP_NOTEQUAL -> CMP_EQUAL, strict
  `equal` (verify_golden.py, `--filter '^EnumPackedDim$'`,
  `regressions=0 conversions=2`). Same on the implementer's binary rebuilt on
  this base.
- The implementer's 69 cells, both modes, its binary on this base: the
  verdicts of its README (49 under tests/probe STRICT_EQUAL in both modes,
  the 20 residues as named), idnew silent on every cell. On the verified
  binary the 49 stay STRICT_EQUAL in both modes.

## Attack grid (held out: written before reading the implementer's cases)

177 cells of my own (118 under tests/probe/v11u653repro/cases, STRICT_EQUAL in
both modes; 59 residues under tools/probe/v11u653repro/cases), plus the
implementer's 69: 246 cells, each run in both modes (default, `-elabuhdm` /
`--elabuhdm`) on golden, the pristine binary and the patched one.

| grid | axis varied | cells |
|---|---|---|
| E | where the inline enum with dimensions stands (module, interface, program, class static / rand property, task local, function local with and without initializer, local of a named or unnamed begin in a function, always_comb named-block local, static initial-block local, union member, `$unit` variable, net, localparam type, function and task argument, generate block, child module with two instances), the base (bit, int, signed logic, typedef name, none), the dimensions (parameter bound, operation bound, two ascending, two of int), member range, two variables of one declaration, initializer | 36 |
| F | the fold law: Lhs form (bit, part, nested, concatenation of one and two, indexed under a concatenation, element of packed and unpacked arrays, a part select of an unpacked element, member select, hier_path part and indexed select, whole name), Rhs form (unqualified, explicit import, wildcard import, package-qualified, cast, conditional, parameter, literal), enum (module, package, `$unit`, inline without dims, int with explicit values, negative, 64-bit top bit set, x digits, signed hex / bin / dec, octal, upper-case base letter, unsized based, parameter-dependent value), statement (continuous with and without delay, two in one statement, net declaration assignment, always_comb, port actual), place (generate block, interface, program, instance under a generate block), instances (one child, two with different and the same parameters) | 42 |
| R | the reference sites of a member of the enum with dimensions: if comparison, case items, conditional, index, port actual, parameter initializer, function body, two in one expression, same member in two statements, generate block, child of two instances, two references from one macro, one macro used on two lines, whole-name Lhs, initial assignments, operation, package function, package-qualified from a module (and its dimensionless pair) | 20 |
| L | the inline enum's literal: top bit set and its successor, signed, 1 bit (b, B, h), 32 with underscores, 33, 64 with top bit, negative unary, expression, octal, sized decimal, unsized big hex, unsized signed, unsized `'b0` `'b1`, binary with underscores, member range; where it stands (function local, class property, package variable, `$unit` variable, port type, localparam type, interface, type-parameter actual, union member of a typedef'd union); its uses (localparam from a member, member in an operation, case item); the typedef pairs; a member sizing an array dimension (sized, unsized, two dims; the pass-650 meeting) | 40 |
| P | minimal pairs for every clause (each pair's diff is its property alone) | 36 |

What every cell shares, and the cell that flips it: one file (not flipped:
every cell is a single compilation unit; a `$unit` enum across two files is
not covered); a module named `top` (flipped by program and interface tops in
E e04, e05, F f37, P p18); one top instance (F f17, f38, f47, f48, R r11, P
p08 have two instances); the base type `logic` (E e01 bit, e27 int, e17
signed, e23 typedef name, ep03 none); the member names upper-case letters
with a digit (names vary per cell, never `A`/`B` only); continuous
assignments (procedural in R r01, r02, r14, E e05, e25; port actual in F f14,
R r05).

Coverage: golden differs from the base (the base not STRICT_EQUAL) on 209
cells by default, 210 elaborated; the verified binary is STRICT_EQUAL on 132
of them in each mode. The 36 / 35 cells equal on the base stay equal. No
right-to-wrong cell.

### Objects beyond golden (idlist, all objects per key, both modes)

`tools/probe/v11u653repro/bin/idcount.py golden base patched` over every
cell: the sum beyond golden never rises over the base's in any cell, either
mode. Keys above both golden's and the base's count: two, both read and
named:

- R r20 (`assign o = pk::PB;`, a package-qualified member of a PACKAGE
  variable's anonymous enum with dimensions): `constant 5:14 ^cont_assign`
  (two, one per view). The law builds the package variable's enum, so the
  member reaches the base's package-member fold (pkgEnumRhs), which writes
  one located constant shared by both views; golden keeps a ref_obj
  `pk::PB` in the definition and an unlocated constant in the elaborated
  view. The base writes the same object for the dimensionless pair (R r21,
  `enum ... pv;`): the law brings the dimensioned enum to the base's
  dimensionless behaviour. Beyond golden 8 -> 2 (default), 11 -> 5
  (elaborated).
- F f47, elaborated mode only (an instance under a generate block):
  `cont_assign 3:10 ^module_inst 'u'` and its `part_select` (4 against
  golden's 2 and the base's 3). The base's `--elabuhdm` output repeats the
  generate-scope instance's cells (three copies where golden has two); the
  law's fresh folded cell is golden's (`constant ^cont_assign` with the
  parented bounds). Beyond golden 24 -> 23.

The verifier fixes were counted with the laws (the grid ran on the verified
binary). Before them the grid read 13 + 13 + 13 keys beyond both in E e30,
e34, e35, one in e20, e21, e29, e31, e32 (x2), e23, and two in F f05, f07,
f31, f39 (four), f40, f41.

### Parents

`strictcmp.parent.bin --parent 3`, golden against base and against patched,
on every moved cell, both modes: every parent record the patched database
holds is a key golden or the base holds (the keys above include the parent
kind and name), and no law-written object has a parent record the base's
equivalent lacked. The parent differences that remain (F f01, f02, f11, f39,
f40, f43, f48: the bounds of a `'0` fold on another line; E e06, F f24:
import typespecs; EP ep07: the struct typespec) are the base's.

## Clause tables

`tools/probe/r11u653repro/CLAUSES` (the implementer's laws) and
`tools/probe/v11u653repro/CLAUSES` (the fixes and the clauses the grid
added). Eight of the implementer's sixteen boundary pairs varied more than
their property (ep10/ep02: package against module and dimensions; ep11/ep09:
class against function and the body; ep19/ep01; ep25/ep26; ep36/ep23: the
widths too; sf05/sf13: ports and the typedef; sf07/sf06: the header;
sf03/sf02: the widths and values; av14/av02; ep23/av11; ep22/ep35: a third
member): each is replaced in its CLAUSES line by a pair of grid P whose diff
is the property alone, and golden reads the clause on each:

| clause | pair (first side writes) | golden |
|---|---|---|
| dims (Ts, Var, Ref) | P p01_dims / p02_nodims | packed_array_var + one fresh enum_const / enum_var + none |
| module var / block local | P p03_var_module / p04_var_block | packed_array_var / logic_var |
| class property / method local | P p05_var_classprop / p06_var_classlocal | packed_array_var / logic_var |
| one constant per site, elaborated view shares | P p08_ref_inst2 / p07_ref_inst1 | one fresh constant in each |
| x digits decompile | P p09_ref_xz / p10_ref_num | `4'b10x0` / `10` |
| member / signal Rhs | P p11_fold_member / p12_fold_signal | fresh folded cell / shared |
| unqualified / qualified | P p13_fold_unqual / p14_fold_qual | fresh / shared |
| no width adjust | P p16_fold_wide / p15_fold_narrow | size 2 in both |
| module / program | P p17_fold_module / p18_fold_program | fresh / shared (base equal) |
| bounds parented under a concatenation | P p19_bounds_concat / p20_bounds_top | parented in both |
| initializer parent | P p21_init_local / p22_noinit_local | wrapper at the scope in both |
| scalar token sized | P p23_scal_sized / p24_hex_sized | SCAL:1 size 1 / UINT:1 |
| scalar token unsized | P p25_scal_unsized / p26_hex_unsized | SCAL:1 no size / INT:1 |
| sized / unsized | P p27_lit_sized / p28_lit_unsized | UINT:2 size 2 / INT:2 no size |
| `$unit` inline / typedef | P p29_unit_inline / p30_unit_typedef | UINT:60 / HEX:3c |
| inline / typedef | P p31_lit_inline / p32_lit_typedef | UINT:240 / HEX:F0 |
| named / keyword base | E e23_named_base / e36_keyword_base_pair | one base ref to the typedef's clone / keyword base unmoved |

## Switch-off identity

- 246 cells x 2 modes: `R11U653_OFF=1` on the verified binary writes the
  pristine binary's bytes on all; the five law switches set together, the
  same; `R11V653_OFF=1` writes the implementer's binary's bytes (rebuilt on
  this base) on all.
- The whole probe set (47618 probe databases, verified binary):
  - `R11U653_OFF=1` probe sweep, content scan against the control sweep of
    the base: 47450 STRICT_EQUAL, 1 RAW_STRICT_EQUAL (r11u123canon t07, the
    base's own nondeterministic row, equal), 167 ONLY_SWEEP (this pass's
    fresh cases; 132 of them NOT_EQUAL with the laws off, as built).
  - `R11V653_OFF=1` probe sweep against the gate's probe databases: bytes
    differ on 16 rows, all this verifier's cases where a fix acts (E e29,
    e32; F f05, f07, f31, f39, f40, f41; L l15, l36, l40; P p19, p21, p23,
    p25, p29); 4 of them NOT_EQUAL without the fixes (l36, l40, p23, p25:
    the scalar-literal fix). The other 12 read EQUAL on the implementer's
    binary too: what the fixes change there is objects no comparator walks
    to (parentless bounds, wrappers parented at an assignment, l15/p29's
    unreached constant value), counted by idcount above and gone with the
    fixes. No committed row differs.

## Inline enum constant sizing an array dimension (for the meeting with pass 650)

Golden writes a dimension bound that IS an inline enum's member as the
member's evaluated value (L l38, l31, l39):

- sized member `SZ1 = 4'h4`, `logic [SZ1:0]`: bound constant `UINT:4`,
  size 4, decompile `4`, const type 9;
- unsized member `SZ0 = 'h2`, `logic [SZ0:0]`: `INT:2`, no size, decompile
  `2`, const type 7.

Base and this patch write `UINT:<v>` size 64 in both (the dimension bound is
not this pass's object; an operation bound `[SZ1-1:0]`, l30, reads equal).
This patch writes the enum_const itself as golden does (`UINT:4` size 4,
`INT:2` no size), so a fold of the dimension "to the constant's value form"
(pass 650) meets golden for an inline enum only when it reads the constant
as this patch writes it, not the literal's text (`HEX:4`, `'h2`).

## Residues, ranked (first differing object)

1. Preexisting anonymous enum_var ref_typespec (named and parented at the
   variable in ours, unnamed in golden): L l01, l03, l08, l09, l19, l20,
   l21, l22, l25, l28, l30, l33, l34 (STRICT_NOTEQUAL fullname only), the
   implementer's av01..av07, av13, ep02. Not the pass's objects.
2. Function-call fold typing (older law 497): E e30, e33, e34, e35, P p35,
   p36, E e21 (the folded constant of a call typed by the local's typespec
   or the initializer's form, where golden types it by the return type or
   keeps the call). The FNBLOCK abstention keeps e30/e34/e35/p35 at the
   base's bytes.
3. Subroutine argument (E e20, e31, P p33; abstention) and port (ep06):
   golden's wrapper spans from `enum` at the io_decl / port.
4. Successor of a member whose value has the top bit set, and a member
   wider than 32 bits (L l02, l04, l05, l06): golden's implicit successor
   is INT of the 32-bit truncation (`-15`, `1`); ours the full value.
   Preexisting.
5. Fold decompile of a signed or upper-case based member keeps `s` / `H`
   (F f34, f42, f43, f46; the older whole-name fold writes the same), and a
   typedef enum's octal member is evaluated by golden (F f44 UINT:15).
6. Net (E e12): golden spans the wrapper to the end of the dimensions.
7. Parameter typed by the inline enum (E e13, L l17, l27), parameter
   initializer from a member (R r06, L l23): the base's parameter builders.
8. A named base's enum_const sizes (E e23 after the fix, e28): 64 where
   golden writes the base's 4. Preexisting.
9. `1'B0` decompile (L l37): golden lowercases the token's `B`.
10. Union member of a typedef'd union (L l26), generate block (E e09,
    ep17), interface (F f16, sf18), member select Lhs elaborated (F f06),
    parameter Rhs fold (F f11), op fold encoding (R r15, L l24), package
    variable (L l14, av10), function local (L l12, av09), port type (L l16).

## Predicted movers (written before the gate)

- surelog: s:EnumPackedDim default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL (conversions=2). No regression.
- probe: only-fresh rows: the 49 of r11u653repro and the 118 of
  v11u653repro, all EQUAL. No change of a committed row.
- uhdm2rtlil: no verdict moves. Content may move in
  u:err_enum_inout_rules (an inline enum valued by an unsized based literal
  `'hFFFF_FFFF`; its x-valued members abstain).
- svtests: no verdict moves. Content may move in chapter-6 enum rows with an
  inline enum valued by based literals or a continuous assignment of an
  enum member to a select (the fold law is general).

## Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

    probe vs golden_probe.csv: regressions=0 conversions=0 changes=0 only-fresh=167 only-committed=0
    CONVERSION EnumPackedDim default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION EnumPackedDim testflags CMP_NOTEQUAL -> CMP_EQUAL
    surelog: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    sv-tests: BOTH_REJECT=330 DIFFERENT=172 EQUAL=1787 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)
    svtests: regressions=0 conversions=0 changes=0

Against the prediction: the two conversions and the 167 fresh probe rows
(49 + 118) as predicted; no uhdm2rtlil or sv-tests content move of this
pass (u:err_enum_inout_rules and the chapter-6 enum rows predicted as
possible content movers did not move: their inline enums are x-valued or
not dimensioned, and none assigns a member to a select). BlackBePipeInt
does not move (it did not on the implementer's gate either).

## Content scan (gate against the control sweep of feccfdfdd)

52216 databases: 51842 STRICT_EQUAL, 4 RAW_STRICT_EQUAL (Tnoc x3, the
probe row r11u123canon t07: equal), 167 ONLY_SWEEP (fresh probe cases),
201 NOT_EQUAL and 2 STRICT_NOTEQUAL. Every moved row read:

- s:EnumPackedDim d/t: the conversion (law-moved, now CMP_EQUAL and
  strict equal against golden).
- The other 201: checkout-path noise. Each row's command line was rerun in
  this checkout with `R11U653_OFF=1` on the verified binary and compared
  byte for byte with the gate's database: identical on every row tried
  (u:ibex_* x34, u:prim_lfsr_perm d/t, s:ApbSlave d/t, s:SimpleUVM,
  s:MiniAmiq, s:SeqDriver d/t, s:Scoreboard d), and for two sv-tests UVM
  rows (chapter-18 urandom_3, generated easyUVM top; the rest of the 160
  sv-tests UVM rows share their include tree) the verified binary, the
  laws-off run and the pristine binary write one md5. What differs from
  the control is the `__FILE__` string of the checkout (ibex_csr:
  `$error` argument, the control's checkout path against this one's) and
  the UVM tree's paths.
- The untaken rows (s:LocalParamShadowsImport, u:local_param_shadows_import,
  u:pattern_index_key_struct_array, u:relayed_typeparam_dependent_default,
  s:ClassAliasScopeType) are not among the moved rows.

No independent check beyond this verifier ran on the fixes themselves.

## Landing check (master, land-change 1a)

Held-out cells on what the grids varied least: how many things one
source combines (declarators, enums, assignments, instances, generate
iterations), where the instance stands (a generate block), and the fold
law on a NAMED enum with other select forms. 26 cells under `landing/`,
both modes, read by the list of ALL objects (golden, base, landed
binary) and by `idnew.py`.

| reading | default | --elabuhdm |
|---|---|---|
| strictly equal on the base | 2 | 2 |
| strictly equal on the landed binary | 22 | 21 |
| nearer golden, not equal | 1 (c05) | 2 (c05, c24) |
| at the base's bytes | 3 (c06, c10, c16) | 3 |
| golden's objects lost, or the sum beyond golden above the base's | 0 | 0 |

(c24 reads STRICT_NOTEQUAL elaborated, CMP_FAIL before.)

One cell prints a key above golden's and the base's count, elaborated
view only: c08 (the module holding the enum instantiated inside a
generate-if), `cont_assign 3:10 ^module_inst 'u1'` and its `bit_select`:
golden 2, base 3, landed 4. Read against the plain assignment of the
same instance (`assign o = v`, 4:10: golden 1, base 3, landed 3) and
against the same module outside a generate block (c07: golden 2, base 1,
landed 2): golden holds a second copy of the folded assignment per
instance and the law writes it; the base writes two surplus copies of
every continuous assignment of an instance in a generate block, before
and after. The surplus stays 2; objects beyond golden fall 28 to 21 and
golden's missing objects 33 to 0 in that cell. Named, not a new object
of the law (the verifier's f47 is the same reading).

Still open in them, each at the base's bytes or nearer: the enum
declared inside a generate-for (c06), packed and unpacked dimensions
together (c10), an anonymous enum without a base type (c16): the laws
abstain; assignments inside a generate-for (c05: 167 dump lines to 6);
a struct member as the left side (c24).

Clause pairs rerun (first B pair of each of the ten laws, both modes,
base against landed binary): every pair differs in its one property
(the dimensions; the select on the left side; inline against typedef;
the concatenation around the select; the initializer; the named base;
`1'b0` against `1'h0`; `$unit` inline against typedef) and golden
differs across each as its clause says.

### The landing gate

Full gate on the landed binary (all five stages): exit 0, `regressions=0`
in every stage. Movers: EnumPackedDim default and testflags (Surelog
suite, CMP_NOTEQUAL to CMP_EQUAL), as predicted; 167 new probe cases, all
equal; no uhdm2rtlil, downstream or sv-tests verdict moved and no
database of those suites moved in bytes other than the two converted
rows. Content scan against the control sweep: the two converted rows and
the new cases; two probe cases equal before and after
(r11u130repro g1/e04_anon_values, v11u550repro E/ea01_logic4_to8) move
in bytes and read strictly equal to their control databases with the
same objects per key (43 and 50).
