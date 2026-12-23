# Pass 741, verifier (v11u741repro)

Adversarial verification of r11u741 (tools/probe/r11u741repro/README.md) on
base fc372bdca (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`,
slang v12.2, Surelog and UHDM v1.96).  Direction in every diff: LHS, `<`,
golden = Surelog; RHS, `>` = ours.

## Verdict

| Law | Verdict |
|---|---|
| unitClsTdAliasFirst741 (R11U741_UNITCLSTDALIAS_OFF) | ACCEPT-WITH-FIX: the name order holds only inside one command-line file (§ unitClsTdFileOrder741v) |
| ifaceClsTpNoLeak741 (R11U741_IFACECLSTPNOLEAK_OFF) | ACCEPT |

The three sv-tests rows (8.26.6.2--parameter_type_conflict,
hdlconvertor_std2012_p58, hdlconvertor_std2017_p94) read STRICT_EQUAL
(123, 231, 231 objects) on the verified binary, byte-identical to the
implementer's databases there.

## What broke and the fix

§ unitClsTdFileOrder741v (switch R11V741_UNITCLSTDFILEORDER_OFF,
src/UhdmExporter.cpp, inside the law's ordering).  The implementer's law
orders the `$unit` typedefs of a class by name over ALL source files.
Surelog's bindTypedefs_ walks the FileContents in command-line order and
each one's typedef map by name (ElaborationStep.cpp:116-122), and its
dependency reorder looks only inside one FileContent (byScope, :166-180).
Golden, two files on the command line (cases/F, run by runfiles.sh):

| Cell | Files in order | Golden | Implementer | Verified |
|---|---|---|---|---|
| f01_file_order_y_first | c.sv, a.sv (`typedef B#(2) Y;`), b.sv (`typedef B#(4) X;`), top.sv | X aliases Y (Y first) | CMP_FAIL: Y aliases X (a reference golden does not write) | STRICT_EQUAL both modes |
| f02_file_order_x_first | the same files, b.sv before a.sv | Y aliases X | STRICT_EQUAL | STRICT_EQUAL |
| f03_both_in_second | c.sv, b.sv (Y, X), a.sv (W), top.sv | Y and W alias X | CMP_FAIL (X aliases W) | STRICT_EQUAL |
| f04_header_of_second_file | c.sv, a.sv (Y), b.sv (includes h.svh: X), top.sv | X aliases Y | (X first) | STRICT_EQUAL |
| f05_single_file_pair | c.sv, a.sv (Y, X), top.sv | Y aliases X | STRICT_EQUAL | STRICT_EQUAL |

f01 against f02 is the minimal pair (the same files, only their
command-line order differs).  The fix sorts the class's typedefs by the
command-line file their declaration belongs to (an included header belongs
to the file that included it, as the design Typespecs sort of pass 9
does), by name inside one file, and follows the dependency reorder only
inside one file.  A one-file cell cannot reach the fix: the probe stage
runs one `dut.sv`, so the F cells stay under tools/probe with their
driver (`runfiles.sh <out> <case>...`, golden on the files in FILES
order, ours with `--single-unit` as the harness runs a multi-file row).

## Item 1: reproduction

- The ten target rows on the base binary (CMP_FAIL each) and on the
  implementer's binary: the three conversions STRICT_EQUAL 123 / 231 /
  231, the seven others CMP_FAIL; exit 0 everywhere.  The same on the
  verified binary (bytes of the three rows unchanged against the
  implementer's).
- The implementer's 34 + 9 cells and all of pass 514's cells (172), both
  modes: every A and B case STRICT_EQUAL as reported; the ten pass-514
  probe conversions (BT b10, b12; VQ q01, q02, q03, q06, q07, q08, q09,
  q10) STRICT_EQUAL in the default mode, q03, q08, q10 STRICT_NOTEQUAL
  fullname in the elaborated mode (class_defn full name: golden
  `work@m::A`, ours `work@top::u1::A` / `work@top::u2::A` (q03),
  `work@top::u::A` (q08), `work@top::u::A` and `work@top::u::B` against
  `work@m::B` (q10)); a11 and a16 give the base's bytes (pn SAME) in both
  modes.  lcobjects: no FLAG (VR/r03 is rejected by slang on both binaries).

## Item 3: the order rule on golden (cases/V, R; both modes)

Every cell below reads STRICT_EQUAL on the verified binary in both modes
(CMP_FAIL on the base); the column names golden's first typedef (the one
every other typedef of the class aliases).

| Cell | Typedefs (source order) | Golden's first | Reading |
|---|---|---|---|
| v01_case | a, Z | Z | byte order: upper case before lower |
| v18_case_lower | a, z | a | pair with v01: one letter's case flips the first |
| v02_digit | X9, X10 | X10 | byte order, not natural order |
| v03_underscore | a_t, _b | _b | `_` (0x5F) before `a` |
| v04_dollar | a0, a$ | a$ | `$` before a digit |
| v05_escaped | _c, `\a+b ` | _c | the escaped name sorts without its backslash |
| v06_four | Q, D, M, K | D | four typedefs: all alias D |
| v07_five_mixed | Q, (vector E), D, M, (struct C), K, L=`B` | D | other typedefs between do not count; the plain `B` joins |
| v08_chain3 | X=B, W=X, A=W | X | a chain of three: W and A both alias X (not W) |
| v09_chain_branch | M=B#(4), A=M, C=B#(2) | M | the reorder puts M before A, C aliases M |
| v10_chain_rev_alpha | A=B#(4), W=A, X=W | A | |
| v11_default_spec | Y=`B`, X=`B#()`, W=`B#(1)` | W | the three default-specialization forms are one class |
| v12_fwd_class_after | `typedef class B;` Y, X, then the class | X | |
| v13_derived_base | D extends B#(4): Y=D, X=B#(4), A=D, Z=B | A (D), X (B) | a derived class is its own class |
| v14_macro | Y, X through a macro | X | spans from the macro use |
| v15_ifdef | A2 (`else` branch), Z | A2 | |
| v16_include_later | X, then an include of Y | X | the alias takes X's file (dut.sv) |
| v17_include_name_first | X, then an include of A | A | the header's typedef is in the includer's name order; X takes the header's file |

The READERS (the later typedef Y of `X = B#(32)`, `Y = B#(64)`): a module
variable (r01), a port (r02), a function return type (r03), a class member
(r04), a function argument (r06), a procedural local (r07), variables in a
generate-for of three and a generate-if (r08): every reference binds Y's
listing (golden and ours: the class_typespec named Y at X's span, which
carries the vpiTypedefAlias onto X), STRICT_EQUAL both modes.  r05 (a
parameter `type T = Y` default): golden writes an unsupported_typespec
`Y` under T; the base and ours a class_typespec, and the base parents the
design's Y listing at the type_parameter (a base defect, kept): the law
moves that listing to golden's span 4:9 and adds golden's alias (golden's
objects ours lacks 4 -> 3, nothing added beyond the base's keys); residue,
not this law's.

The end clause (a12 against a13).  Golden: the aliased typedef's listing
takes the first one's start and the first one's END as first written; an
initialized module declarator typed by the aliased typedef itself moves
its end (a12), one typed by the first typedef does not (a13).  Attacked
with e01 (both typedefs initialized), e02 (the initialized declarator in
an interface), e03 (in a second module): STRICT_EQUAL both modes.  e04 (in
a generate-for of three): the typedef part is golden's; what is left is
the generate-scope class_var's `new` initializer (golden writes it, ours
not): residue, not this law's.

Abstentions: a16 (type parameter) and a11 (package typedef beside a
`$unit` one) give the base's bytes in both modes (pn SAME).

The master's x01, x02, x03, x06 convert on the verified binary as on the
implementer's.  x05 (two typedefs of the class in a module, `$unit` Uy
before the module and Ux after it): what is left is pass 442's
firstClassTdSpan442 (TypeEmit.cpp), which picks the FIRST `$unit` typedef
in SOURCE order (Uy, 4:9) as the span and alias target of the module's
Mx and My; golden picks Surelog's order, Ux (13:9), the same first as
this law's.  It is the same rule at pass 442's site (module-scope
typedefs of a class): not modelled here, named as a residue.

## Item 4: § ifaceClsTpNoLeak741

Pass 514's law (ifaceClassTypeParamLeaks514) fires, on the base, when the
module (not a package, not a subroutine scope) lists NO parameter of its
own and its definition has, as a direct member, an `interface class` with
`type` parameter declarators with a default.  That separates B/b6 from the
master's x04 and x07: both modules declare parameters of their own (W, T),
so pass 514 abstained on the base and the base was already golden's.  With
this pass in, pass 514's law never fires (its guard carries the new
switch): its code is dead under the v1.96 pin unless
R11U741_IFACECLSTPNOLEAK_OFF is set.  No form was found on which golden
v1.96 still lists an interface class's type parameter at the module:
`type T = d` (b1, b6, vb01), `parameter type` and a chained default
(BT b12, vb03), two classes and repeated names (b7, q01, q06, q09), an
extending or implemented class (b4, vb08, q07), a value parameter before a
type parameter (vb07), a non-top module, two instances, nested and
generate instances (q03, q08, q10, vb05).

One-property pair: B/vb01_tp_on_iface_cls against B/vb02_tp_on_module,
the same parameter port list `#(type T = int)` written on the interface
class or on the module: golden lists `T` at the module only in vb02.

Residues: vb03 (`type U = T` inside the interface class: golden writes an
unsupported_typespec `T`, ours an int copy; inside the class, not this
law's; ours nearer than the base), vb05 elaborated (the class_defn full
name, as q03).

## Item 5: sv-tests rows with two `$unit` typedefs of one class

A scan of every sv-tests row's sources (the `:files:` of the generated
rows included, through the fence) finds two rows:
hdlconvertor_std2012_p58 and hdlconvertor_std2017_p94, the law's two
conversions.  No other row holds two compilation-unit typedefs of one
class.

## Item 6: Surelog output that contradicts IEEE 1800-2017

Confirmed, each on golden v1.96 (cases tools/probe/r11u741repro/cases/L):

- l1 against l2: golden's out-of-body return `class_var (C::f)` 6:10 binds
  `real_typespec` 1:9-1:13 (the `$unit` `typedef real T`) in l1 and
  `unsupported_typespec (C::T)` 6:10-6:13 in l2 (the `$unit` typedef
  renamed U); the prototype's own return binds `int_typespec (T)` 3:11.
  IEEE 1800-2017 8.24: `C::T` is the class's `int`.
- l3 against l4: in l3 Surelog prints
  `[WRN:EL0515] dut.sv:9:12: Defparam does not match any design object: "work@top.m1.size".`
  and the elaborated `work@top.m1.size` reads UINT:1 with no 5 anywhere; in
  l4 (the defparam inside top) the param_assign reads UINT:5.  IEEE
  1800-2017 23.10.1: a defparam in another top-level module reaches
  top.m1 (no generate scope in between), so size is 5.
- l5 against l6: `a1: assert property (p1);` in the module binds
  `ref_obj (work@top.a1.p1)` 11:24 with vpiActual `property_decl
  (work@top.p1)` 4:14-4:16, the clocking block's p1 (declared on line 4),
  not the module's (line 8).  IEEE 1800-2017 14.3 (clocking items) and
  16.12: a property declared in a clocking block is in the clocking
  block's scope (`cb.p1`); the module's `p1` is meant.

## Item 7: the rows left

| Row | First difference on the verified binary | The report's reason holds |
|---|---|---|
| 8.26.3--type_access_extends | the formal binds golden's per-formal `int_typespec (int_t)` 18:36 copy, ours the typedef 17:11 | yes (739's copy) |
| 8.26.3--type_access_implements | `ihello::int_t`: golden `int_typespec (int_t)` 19:11, ours `unsupported_typespec` 24:31; then the same copy | yes |
| hdlconv_std2017 p190, std2012 p154_1 | return of `C::f`: golden `real_typespec` 1:9, ours `unsupported_typespec (C::T)` | yes (l1) |
| hdlconv_std2017 p482 | golden lists the clocking block's `property_decl (work@A.p1)` 5:14 at the module | yes |
| hdlconv_std2017 p733 | `size` 1 in golden, 5 in ours | yes (l3) |
| hdlconv_std2017 p737 | design `work@M` against `unnamed` | yes |

## Item 8: beside passes 738 and 736

Their verified patches touch ParamEmit.cpp at 994, 24223, 35436 and
UhdmExporter.cpp at 32195, 33695 (their bases' lines); this pass touches
ParamEmit.cpp at 43028 (pass 514's guard) and UhdmExporter.cpp at 22055,
23316 and 23604 (the `$unit` typedef loop).  No hunk stands beside theirs;
the patch applies to the branch head's two files (checked with
`patch --dry-run` on `git show 7e30561d5f:<file>`).

## Switch-off identity

On the verified binary, per cell and mode: with R11U741_OFF=1 the
database equals the base binary's byte for byte, and with R11V741_OFF=1
it equals the implementer's binary's.  Cells: the probe cases of passes
202, 206, 414, 442, 514, 595, 692, 698, 737 (implementer and verifier,
tests and tools; the two runaway cells of pass 727 not included) and
of this pass, 1496 cells x 2 modes = 2992 SAME / SAME; the cells written
after that run (B vb01 to vb08, V v17, v18) 20 SAME / SAME; the five
multi-file cells 10 SAME / SAME.  Exit status: 0 everywhere except six
cells where all four binaries exit 4 alike (r11u442 AQ aq03, aq04, PA
pa04, pa05; v11u442 VA va06; v11u514 VL l02) and two where slang rejects
the source on every binary (v11u206 C c12, v11u514 VR r03).  Surelog gave
no golden on C c11 (v11u206), VE ve02 (v11u442) and
landing_i18_nested_in_class (v11u595, default mode): not evidence.

Neighbour movers (pristine against verified, cells whose bytes moved):
this pass's cases, the ten pass-514 probe conversions, and two residue
cells of v11u595 (I c10_mod_param_impl, T m02_param_iface_in_mod_noimpl:
CMP_FAIL to STRICT_EQUAL both modes, law B).  Object identity
(lcobjects): no FLAG except R/r05 (above: the design's Y listing moved to
golden's line, its parent the base's).

## Grid invariants and what flips them

Class always `B #(parameter p = 1)` with one member: flipped by v12 (a
plain class), v13 (a derived class), a17 (a package class), a16 (type
parameter, abstention).  Typedefs always at `$unit`: x05, a6 (module),
a7, a11 (package).  One file: cases/F.  Readers always module variables:
cases/R.  Two typedefs: v06 (four), v07 (five with others between).  No
initializer: e01 to e04, a12, a13.  Default mode: every cell in both modes.

## Gate

Prediction (written before the gate): probe: conversions=10 (r11u514
BT b10, b12; v11u514 VQ q01, q02, q03, q06, q07, q08, q09, q10),
only-fresh=68 (the implementer's 34 cases and this pass's 34), no other
mover; surelog: none; uhdm2rtlil: none; sv-tests: conversions=3
(8.26.6.2--parameter_type_conflict, hdlconvertor_std2012_p58,
hdlconvertor_std2017_p94).

Gate on the verified binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, under the sweep lock): exit 0.

    probe:      regressions=0 conversions=10 changes=0 only-fresh=68 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    sv-tests:   regressions=0 conversions=3 changes=0

The movers are the prediction, row for row.  TIMEOUT: Google with its test
flags and sv-tests uvm_tb_build_ss_tb, both TIMEOUT in the baselines and
in the control sweep; Earlgrey_0_1 read CMP_NOTEQUAL in both modes (no
timeout).

Content scan of the gate against the control sweep of fc372bdca
(scripts/content_scan.sh): 56392 pairs with different bytes; 56312
STRICT_EQUAL; 2 RAW_STRICT_EQUAL (r11u123canon t07 and sv-tests tnoc, as
in every scan of this branch); 10 NOT_EQUAL, exactly the ten pass-514
probe conversions; 68 ONLY_SWEEP, the new cases of r11u741 and v11u741.
No open row moved: every not-equal row of the four stages (the 165
DIFFERENT sv-tests rows included) holds the control's content.  No
uhdm2rtlil row's database moved, so no downstream verdict can move.

## Landing check (master, land-change 1a)

The verified patch on the head three landings later (passes 738, 736
and 739 beneath it; no conflict). Seven held-out cells of the master
(`landing/x01` to `x07`: three typedefs out of name order, a forward
typedef, a derived class with a chain of typedefs, interface class
forms in a parameterized module, typedefs in a module beside the
compilation unit's, class typedefs mixed with vector and struct
typedefs, interface classes without a method under a generate loop)
and the 4 single-file cases of the first pairs, in the default mode
and with `-elabuhdm`, control binary of the head against the landing
binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No key above golden's and the control's count; no new
  object; no cell holds fewer of golden's objects.
- x01, x02, x03 and x06 go from CMP_FAIL to STRICT_EQUAL in both
  modes. x05 stays CMP_FAIL, nearer (golden's objects ours lacks 4
  to 2; the residue of item 2: pass 442's first typedef by source
  order). x04 and x07 give the control's bytes (pass 514's law did
  not fire there on the base either).
- The multi-file cells cases/F (f01 to f05) by `runfiles.sh` on the
  landing binary: STRICT_EQUAL in both modes, the verifier's bytes.
- The pass's own 81 single-file cases (both directories, tests and
  tools) on the landing binary against the verifier's binary: the
  same bytes in both modes, all of them.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. The movers are the predicted ones and
no other: sv-tests chapter-8/8.26.6.2--parameter_type_conflict.sv,
generated/hdlconv_std2012/hdlconvertor_std2012_p58.sv and
generated/hdlconv_std2017/hdlconvertor_std2017_p94.sv DIFFERENT to
EQUAL; ten probe cases of pass 514 (r11u514repro BT/b10, b12;
v11u514repro VQ/q01, q02, q03, q06 to q10) NOT_EQUAL to EQUAL; the 68
new probe cases read EQUAL. Content scan against the control sweep of
the head: those ten probe cases and nothing else (the sv-tests stage
keeps no database of a row that reads EQUAL, so the three converted
rows have no pair to compare); no open row moved.
