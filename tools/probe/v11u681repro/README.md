# Pass 681, verifier (v11u681repro)

Base 133a5d9b1 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4); the
implementer's patch as it left the worktree (its binary md5 e4336413…, the
same as its final.bin).  Direction everywhere: LHS / golden = Surelog, RHS =
ours.  Cell runner: the campaign's prun (golden, base, patched per cell) in
both modes (`-parse` / `-parse -elabuhdm`; ours `--elabuhdm`); object identity
by kind, name, line, parent kind (idlist), `idnew`, golden's objects missing.

## Verdicts

| law | verdict |
|---|---|
| § twinLhsResetsTpStruct681 | ACCEPT-WITH-FIX (§ twinSigBindsTpStruct681v) |
| § arrayFormalHoldsActual681 | ACCEPT-WITH-FIX (§ arrayFormalRange681v, § arrayFormalScope681v) |

## § twinLhsResetsTpStruct681: the twin, and the fix

Golden writes ONE struct for a type parameter's anonymous struct: the
definition's type_parameter, the definition's nets, the casts' operations and
every instance's signals bind it (object identity, master cells t01 and t02:
in t02 also the instance that overrides the element type `entry_t` binds the
definition's struct).  Ours wrote each instance's signals a twin copy (14
objects in a one-signal cell: the struct, members, their typespecs).  The
implementer's law gave the parameter's struct golden's parent (none) but left
the twin, so the key `struct_typespec ^-` read 2 against golden's 1.

The twin is the defect.  § twinSigBindsTpStruct681v (src/UhdmExporter.cpp,
inside law 273's walk; switch R11V681_TWINBIND_OFF): where the reset reaches the
twin's struct, the signals' ref_typespecs that bound the twin bind the
parameter's struct; the twin is then referenced by nothing and is not saved
(collection on).  Result, both modes:

| cell | objects golden/base/implementer/verified | beyond golden base -> verified | verdict verified |
|---|---|---|---|
| struct_arrayfield_nested_read (target) | 372/386/386/372 (elab 395/409/409/395) | 14 -> 0 | STRICT_EQUAL, dump identical (0 lines) |
| c01 c02 c04 c06 c10 c16 c19 | golden = verified | 14 -> 0 | STRICT_EQUAL, 0 dump lines (implementer: 89) |
| c11 c12 (generate, two instances) | golden = verified | 42 / 28 -> 0 | STRICT_EQUAL both modes (implementer: depth in elab) |
| master t02 (two instances, override, port, local type) | 332/360/-/332 | 30 -> 2 | STRICT_NOTEQUAL fullname (12 dump lines, was 196) |
| master t01 (six signals) | 311/317/-/303 | 15 -> 7 | CMP_FAIL (307 lines, was 358) |

The struct key per cell is golden's: t01 `struct_typespec '' ^-` golden 1,
verified 1; t02 golden 2, verified 2 (implementer 2 / 4).

Rule for a module with several signals (t01 split, one cell each, then
pairs; all golden-checked by object identity): ANY whole continuous assignment
to ANY signal of the type unparents the one struct, whatever the other
signals' writes are and in whatever order: l01 ternary right side, l02 cast
right side, l04 `assign b` + `always_comb c = b`, l05 `always_comb c` then
`assign b = c`, l06 `assign b` + an initializer, l07 two whole assigns, l10 the
procedural signal declared after.  A left side that is a concatenation
(`assign {b} = f`, l03) does not: golden keeps the struct at the type
parameter (pair l00 / l03).

Named residue of the fix (the flag the landing check will see):
l02 and t01 (the cells with a cast `bundle_t'(f)`) read golden's objects
missing 6 -> 12 (both modes).  The six keys (`range 5:51`, `range 5:70`, four
constants of those ranges) are golden's objects under the CAST's own struct
copy (`struct_typespec ^ref_typespec 'bundle_t'`, whose member typespecs are
`logic_typespec ^ref_typespec`, objects of its own).  The base matched their
keys with the twin's subtree by accident (the twin's member typespecs are
`^typespec_member`; the key `logic_typespec 5:45 ^ref_typespec` is missing in
base and verified alike).  Ours's cast copy shares the definition's member
typespecs: a defect of the cast copy, the base's, not of this law.  Reached
objects beyond golden fall 8 -> 0 (l02) and 15 -> 7 (t01).  With
R11V681_TWINBIND_OFF the implementer's bytes come back.

Abstentions (bytes of the base, golden by object identity):
c07 (always_comb), c08 (no write), c09 (member write), c17 (initializer),
l03 (concatenation): golden ONE struct at the type parameter, the instance's
signals bind it; ours keeps the twin (14 objects beyond golden).  The twin
there is the same defect; binding those signals too (the reset not involved)
is the next pass's lead and also stands under struct_member_typeparam_array.
c14, l08 (signal in a generate scope): golden one struct at the type
parameter, ours one struct at the type parameter and the generate signal binds
another object (base).  c15 (union), c18 (net): other causes, base.
master t03 (plain struct, alias `U = T`, array, interface, generate): byte
identical to the base; the module's plain struct is parentless in golden and
ours (no twin at its location: the law does not apply); the interface's struct
is parented at the interface instance's `s` net in golden, at the type
parameter in ours, and `f.s` binds another object: law 273's interface arm,
not this law.  l09 (`bundle_t b [2]`, element assigns): golden at the type
parameter, ours parentless, base and verified alike.  l13 (interface), l14
(element a logic vector), l15 (a value-parameter width): no twin, base.

## § arrayFormalHoldsActual681: two breaks, two fixes

Held-out grid A (a01 to a21p), both modes.  Two cells were further from
golden than the base on the implementer's binary:

- a01 (actual `localparam int W [2:0] = '{1,2,3}` into a formal `int a
  [0:2]`, `if (a[0] == 1) F = 4`): golden does not take the arm (the `F = 9`
  literal is stamped, size 32); ours bound by position (a[0] = 1) and stamped
  `F = 4` (size 32, a typespec golden lacks).  a01t (`a[0] == 3`): golden
  takes the arm.  Golden reads the formal's element i as the ACTUAL's element
  of index i.  a01s (both `[0:2]`) and a01r (both `[2:0]`): the law is right.
  Fix § arrayFormalRange681v (R11V681_ARRAYRANGE_OFF): an actual whose unpacked
  range is not the formal's abstains.
- a10 (a PACKAGE localparam `P = F(W)`, F a package function): golden writes
  the arm's literal itself as the parameter's value and stamps no body literal;
  ours stamped the body copy (a `ref_typespec ^constant` neither golden nor the
  base has, idnew 1).  a10m (the same in a module): the law is right.  a10s
  (the scalar formal in the package): the base already stamps there (its own
  defect, untouched).  Fix § arrayFormalScope681v (R11V681_ARRAYPKG_OFF): a run
  that is not a module's parameter, declared range or generate header
  abstains (a21p, a package function in a continuous assignment, abstains with
  it; a21m, a package function in a module parameter, still binds).

The master's f01 to f03, by value: the folded values agree with golden where
golden folds (f01: SM 16, FM 10, CS 30 in the diff only by form, MX and TR
not in the diff); f02: the parameters' values are the base's in both
instances (the law moves only stamps and the folds' typespecs there); what remains is the older value form (golden `UINT`, ours `BIN`,
constType 3 against 9) and parameter typespec placement, base and verified
alike.  e13 / e14: the value golden writes is the evaluated result; the
"stamp" is the arm literal that produced it (size 32 and the function's return
typespec on that literal), in a10 the arm's literal object itself is golden's
package parameter value.  Pairs of the taken arm: literal (a01s), element
(a05, f02 F), expression of elements (a07: pn SAME, golden runs it as the base),
another call (a06: pn SAME).  Generate: a04 (call in a generate-for with the
genvar, base), a05 (instances in a generate-if, one overridden: nearer).

Abstentions kept the base's bytes (pn SAME, both modes): e07, e18, e21, e22,
a01, a01t, a03 (an `x` element), a10, a21p.

## Grid table (verified binary v2; gn/gp = dump lines golden-verified / golden-base, default mode)

| cell | base | verified | gn/gp |
|---|---|---|---|
| implementer C grid c01 c02 c04 c06 c10 c11 c12 c16 c19 | STRICT_NOTEQUAL | STRICT_EQUAL | 0-2 / 93-275 |
| implementer E grid e03 e09 e10 e19 e20 | NOTEQUAL | STRICT_EQUAL | as the implementer |
| L l00 l01 l04 l05 l07 l10 l11 l12 | STRICT_NOTEQUAL | STRICT_EQUAL (both modes) | 0 / 95-273 |
| L l02 l06 | not equal | not equal, nearer | 163/232, 64/159 |
| L l03 l08 l09 l13 l14 l15 | | = base | |
| A a11 | CMP_FAIL | STRICT_EQUAL (both modes) | 14/20 |
| A a01s a01r a02 a05 a08 a10m a12 a21m | CMP_FAIL | CMP_FAIL, nearer | |
| A a01 a01t a03 a04 a06 a07 a09 a10 a10s a21p | | = base | |
| master t01 t02 f01 f02 f03 | | nearer | |
| ArrayExprFuncArg (cell) | STRICT_NOTEQUAL line | STRICT_EQUAL | both modes |

Object identity (lcobjects) over all 85 cells, both modes: no idnew, no new
unreached object, no reached object beyond golden above the base; golden's
objects missing rise only in l02 and t01 (the cast-copy residue above).

Axes every cell shares and the cell that flips each: one instance (l11, l12,
t02, c11); the type parameter in a module (l13 interface, t03); the element
type a package struct (l14 logic vector, l15 value-parameter width); the
signal a module item (l08 generate-if, c14 generate-for, l09 an unpacked array
of the type); a localparam caller (a11 a declared range, a04 generate-for, a10
package, a21p continuous assignment); the actual a named localparam with the
formal's range (a01 a01t other range, a03 an `x` element, a02 negative bytes,
a08 unsized based literals).

## Switch-off identity

85 cells (both grids, the master's cells, the two targets) x 2 modes, all
byte-identical: R11U681_OFF=1 and (R11U681_ARRAYFORMAL_OFF +
R11U681_TWINRESET_OFF) = the pristine binary; R11V681_OFF=1 and
(R11V681_TWINBIND_OFF + R11V681_ARRAYPKG_OFF + R11V681_ARRAYRANGE_OFF) = the
implementer's binary.  Driver: the scratch swcheck (not committed).

## Gate prediction (written before the gate)

Conversions: Surelog ArrayExprFuncArg default and testflags, uhdm2rtlil
struct_arrayfield_nested_read default and testflags, probe r10earl63repro
abl_c (the implementer's), the new probe cases fresh.  sv-tests: none (a grep
of the sources, through the fence, finds no constant function with an
unpacked-array formal folded into a parameter).  Content moves: cva6_equiv
rows that hold a struct type parameter with a dependent element type (their
twins may go), none of them to EQUAL.

## Gate (verified binary, `probe surelog uhdm2rtlil svtests`): exit 0

- probe: `regressions=0 conversions=1 changes=0 only-fresh=29`; CONVERSION
  r10earl63repro/abl_c STRICT_NOTEQUAL differ:line(1) -> EQUAL; the 20
  implementer cases and the 9 verifier cases fresh EQUAL.
- surelog: `regressions=0 conversions=2 changes=0`; CONVERSION
  ArrayExprFuncArg default and testflags (STRICT_NOTEQUAL line -> CMP_EQUAL).
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`; CONVERSION
  struct_arrayfield_nested_read default and testflags (STRICT_NOTEQUAL
  fullname(4) -> CMP_EQUAL).
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1791 of 2346).

Movers = the prediction, less the cva6 content guess (none moved).  No
uhdm2rtlil row moved bytes while staying not equal.

Content scan against the control sweep of 133a5d9b1: 235 pairs moved in
content.  29 are the new cases (ONLY_SWEEP), 5 the conversions (abl_c and the
four target pairs).  The other 201 (ibex and prim_lfsr_perm, both modes; the
Surelog UVM rows SimpleUVM, MiniAmiq, SeqDriver, Scoreboard; ApbSlave column;
the sv-tests UVM, chapter-16 `-uvm` and chapter-18 constraint rows; Tnoc and
tnoc; the probe row r11u123canon arms t07, RAW) embed the checkout's path:
every one was rerun with the PRISTINE binary on its own command line in this
worktree and compared with the gate's database: 201 STRICT_EQUAL
(`--canon-fullname 2`), Tnoc default and testflags byte-identical, sv-tests
tnoc byte-identical between pristine and verified from the same directory,
the probe row byte-identical.  No open row moved.

## Landing check (master, land-change 1a)

The verified patch on the head after passes 679 and 678 with pass
680 applied (the two passes share one landing gate), landing binary
against the landing binary of pass 680: 6 held-out cells
(`landing/`) and the first pair of every clause table, 16 cells,
both modes. Every run exits 0 and no cell is further from golden;
2 convert to STRICT_EQUAL in each mode, the others stay open,
nearer or as the base. No key above golden's and the base's count,
no new object without a parent; reached objects beyond golden over
all cells 395 to 267. One cell holds fewer of golden's objects than
the base, named: `landing/t01` (9 to 15 in both modes), the six
keys of the cast residue above (`range 5:51`, `range 5:70` and
their four constants: golden 2, base 2, patched 1). Golden's second
copy is the one under the cast's own struct; the base's second was
the twin's, at the same location by coincidence, and the twin is
gone as it should be (objects beyond golden 15 to 7 in that cell).

### The landing gate

Full gate on the landing binary of pass 680 and this pass together
(one gate for the two passes), exit 0, regressions=0 on all five
stages. Of this pass: Surelog 2 conversions (ArrayExprFuncArg in
both modes); uhdm2rtlil 2 conversions
(struct_arrayfield_nested_read in both modes). sv-tests and
downstream: no row changed. Probe: 29 new cases, all equal; one
older case converts (r10earl63 abl_c, a copy of ArrayExprFuncArg's
source). Content scan against the control sweep: the converted
rows and nothing else.
