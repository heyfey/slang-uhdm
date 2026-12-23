# v11u643: verification of pass 643 (phantomKeepsImportUnderNamedParent643, bitsStructTpDefaultsDef643, boundBindsInDeclBody643)

Verifier, slot E. Base `eea998409` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`,
Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). The implementer's patch was gated on 553e908d0 and
applied here with `git apply -3` (one conflict, the end of `src/law/LawState.h`, both sections kept).
Direction everywhere: LHS, `<`, golden = Surelog v1.96; RHS, `>` = ours.

## Verdict

| law | verdict | what broke | fix (switch) |
|---|---|---|---|
| § boundBindsInDeclBody643 | **ACCEPT-WITH-FIX** | the law repaired a symptom: it re-bound only a FAILED bind. When the stale `currentScope` (the child compiled last) DECLARES the bound's name, the bind succeeds against the child's parameter and ours wrote the child's width (8, 1, 64, 16) where golden has the declaring module's (11 cells a01-a08, both modes, CMP_FAIL on both binaries). A generate block's declaration abstained although golden applies the same rule there (a34). | § boundBindsInDeclBody643v: bind in the declaration's own scope whenever it is not `currentScope` (`R11V643_DECLSCOPE_OFF`), and in a generate block too (`R11V643_GENBLK_OFF`) |
| § bitsStructTpDefaultsDef643 | **ACCEPT-WITH-FIX** | (1) a right-to-wrong cell: `sub #(.N($bits(entry_t))) s` (the parent's struct as a child's override actual) read STRICT_EQUAL on the base and CMP_FAIL patched: the parameter site wrote the parent's default width (2) on the child's elaborated param_assign, golden 45 (s07, s07c). (2) the width model wrote numbers neither golden nor the base has: a default `p::s6_t [1:0]` (golden 7, base 45, patched 13; `[2:0]`: 19), and a member typed by an alias of the type parameter (golden keeps the `$bits` call, base 45, patched 2). | § bitsStructTpDefaultsDef643v: the argument must be declared in the scope whose parameter it initializes (`R11V643_BITSHOME_OFF`); the model abstains on a default that is a packed array of a struct and on an alias of a type parameter (`R11V643_BITSMODEL_OFF`) |
| § phantomKeepsImportUnderNamedParent643 | **ACCEPT-WITH-FIX** | a right-to-wrong cell: the package declares the name `parameter`, not `localparam` (q28, q28b, q28d): golden's phantom holds the own value, patched kept the import's | § phantomKeepsImportUnderNamedParent643v: the import is kept only when the package declares the name with the `localparam` keyword (`R11V643_PKGPARAM_OFF`) |

The master's suspicion on the parent clause of PS (note 4) did not hold: golden decides by the
instantiating scope in every cell (one definition under two parents gives two answers, q11, q11b;
a parent's generate block that holds the instance counts and a sibling one does not, q07b / q07; a
variable, function, port or type parameter of the name does not count; any value parameter does,
whatever its type or value, overridden or not). It is Surelog's quirk, and the clause stays.

## 1. Reproduction (patched binary of the implementer's tree on this base)

`build/slang-uhdm` = `rebased.bin` (md5 1fe9b361b179). The implementer's grid, 82 cells, both modes:
every verdict as the implementer reports it (BT 11 of 16 golden-differs cells STRICT_EQUAL, RS 5 of
5, PS 23 of 24 plus p30 STRICT_NOTEQUAL fullname), `idnew.py` nothing in any cell.
Switch identity on the rebased binary: `R11U643_OFF` 164 of 164 databases (82 cells x 2 modes)
byte-identical to the pristine binary's; the three law switches together 164 of 164; each single
switch differs only in cells of the other two laws (BT, PS, RS groups).

## 2. Held-out grid (built from the construct's axes; case directories under tests/probe/v11u643repro/cases and tools/probe/v11u643repro/residue)

Every cell runs golden, pristine and patched in both modes (`-parse` and `-elabuhdm` /
`--elabuhdm`, `--nobuiltin`), judged by the strict comparator and by `idnew.py` (objects the
patched database has that neither golden nor the base has), and the moved constants read value
by value (`bin/constsz.py`: location, size, value; golden / base / patched).

### RS (boundBindsInDeclBody643): 68 cells

Axes and the cells that vary them:
- a parameter of the same name in the stale scope: the child's `W` typed `logic [7:0]`, `longint`,
  `bit`, untyped `8'd3`, `int`, `shortint` (a01-a05b); child declared after the parent (a06);
  parent untyped / child longint and the reverse (a06b, a06c); two children, the second with `W`
  (a07); a grandchild with `W` (a08); the swap pair (a01 / a01s).
- the bound parameter's type: longint, `logic [7:0]`, shortint, byte, integer, `bit [15:0]`,
  untyped sized, `int signed`, untyped, `logic signed [7:0]` (a09-a16c), each with a no-child twin.
- the bound's form: `[0:W]`, `[W:L]`, `[W+0:0]`, `[(W):0]` (a17-a20); a body localparam (a21);
  `p::W` and an imported `W` (a22, a23); an overridden parameter (a24); two instances, one
  overridden (a35); non-ANSI (a36).
- where the declaration stands: an output port (a25), a net (a26), a variable (a27), a typedef
  (a28), a struct member (a29), a function argument (a30), unpacked `[W]` and `[0:W]` (a31, a32),
  an interface holding an interface and its no-child twin (a33b, a33c), a generate block (a34), a
  generate loop (a34b), a generate block's own localparam (a34c), nested generate blocks (a34d), a
  generate block with a child `W` (a34e), a function local (a38), a named-block local (a39).

| cells | pristine | implementer's | verified |
|---|---|---|---|
| child declares `W` (a01-a04, a05b, a06, a06b, a06c, a07, a08, a01s) | CMP_FAIL | CMP_FAIL (child's width) | STRICT_EQUAL |
| generate block, child at module level (a34, a34b, a34d, a34e) | CMP_FAIL | CMP_FAIL | STRICT_EQUAL |
| the parameter's type (a10-a14, a16b), forms (a17, a18), places (a25-a27, a29-a32, a35, a36) | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL |
| a20 `[(W):0]` | CMP_FAIL | STRICT_NOTEQUAL col | STRICT_NOTEQUAL col (its no-child twin is the same: the column of a parenthesized bound, the base's) |
| a15, a16c, a22, a28 | CMP_FAIL | CMP_FAIL | CMP_FAIL; their no-child twins CMP_FAIL too (the base's causes); the moved constants carry golden's sizes; a28's typedef-range constants (5:18), which golden does not list there, change 64 to 32 as in the no-child twin; no object added |
| a33b (interface holds an interface) | CMP_FAIL | CMP_FAIL, bytes unchanged | unchanged: golden writes `W` = 1 on the interface (interface parameter values, pass 640's ground) |
| a38 (function local) | STRICT_NOTEQUAL / CMP_FAIL | same bytes | same bytes: golden inlines the call into the child's port actual (another cause) |
| controls equal on both (no-child twins, a05, a09, a16, a19, a21, a23, a24, a34c, a39) | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL |

Golden's size is the declaring module's parameter's width (8 for `logic [7:0] W`, 16 for shortint,
64 for longint), not 32 for every type; the implementer's text says 32 because its grid had only
`int unsigned`.

### BT (bitsStructTpDefaultsDef643): 56 cells

Axes: the default's type (bit, `logic signed`, int, integer, byte, shortint, longint, time, an enum
with and without base, a package struct, a packed array of it with one and two dimensions, a
module struct as the default of a body type parameter, a module typedef, `logic [2:0][1:0]`, no
default, a default naming another type parameter overridden alone and with it); the override
(an enum, a package struct, `int`, narrower than the default, equal to the default, two instances,
a parent passing its own type parameter down); the struct (a typedef of the type parameter as a
member and its alias of alias, an alias of a vector of it, three levels deep, a vector of the type
parameter, an array of a struct over it, signed, unpacked); where `$bits` stands (body
`parameter`, a port range, a variable range, always_comb, a function body, a generate condition,
an instance's override actual of the type and of a variable, an initial block, `$bits` of a
variable and of a member, inside an expression in a parameter and in a continuous assignment, a
parameter typed `logic [7:0]`, a struct typedef in a generate block, a function-local typedef).

| result | cells |
|---|---|
| converts (CMP_FAIL to STRICT_EQUAL, both modes) | c01-c08, c09b, c11d, c12, c12b-e, c14, c18, s01, s07b, s09, s12, s13, s14, s16, s19, s20, s22 |
| break found, fixed: equal again | s07, s07c (instance override actual: base equal, implementer CMP_FAIL) |
| new number found, fixed: back at base bytes | c11, c11b (default `p::s6_t [n:0]`: golden 7), c16, c16b, c16c, c16d (member typed by an alias of the type parameter: golden keeps the call) |
| moved toward golden, other cause left | c11c, c19 (golden defaults the elaborated param_assign of a vector or array member too, as the implementer's b15), c13 and c16e (a module typedef as default: values right, a range typespec of the typedef left), c14b (both type parameters overridden: values right, an elaborated typespec left), s15 (`$bits(entry_t) + 1` in a continuous assignment: the operand right, the folded sum golden's 3 is ours 46) |
| abstains, golden takes the default too (gaps, base bytes) | s04 always_comb, s05 function body, s06 generate condition, s08 initial block, s10 and s10b `$bits(e.tag)`, c09 and c10 enum default, c15 no default (golden 1), s21 unpacked struct, s17 and s18 a typedef in a generate block or a function |
| controls equal on both | s02, s03, s11 |

### PS (phantomKeepsImportUnderNamedParent643): 28 cells

Axes: what the parent has of the name (a body localparam before the instance, a variable, a
function, a port, an enum literal, a localparam in a sibling and in the containing generate
block, a parameter of another type: `logic [3:0]`, untyped, `string`, a parameter overridden by
the top, a parameter named otherwise with a localparam `W` computed from it), the parents of one
definition (two parents in both orders), the child instance overridden by the named parent, a
generate loop, the import (`parameter` instead of `localparam` in the package, untyped, the parent
importing the same package, another package's `parameter W`, an explicit import of another
package's `W`), the shadow (untyped, a body `parameter`, a body localparam, two shadows with one
named by the parent, the name read in a port range).

| result | cells |
|---|---|
| converts | q01, q07b, q11, q11b, q14, q14b, q14c, q19, q19b, q20, q24, q25, q26, q27, q28c, q28z, q31, q32 |
| break found, fixed: equal again | q28, q28b, q28d (package `parameter`) |
| equal on both, golden takes the own value | q03 variable, q05 function, q06 port, q07 sibling generate block, q30 |
| gaps | q23 (an enum literal `W` in the parent: golden keeps the import and gives the own parameter object the import's value too), q29 (a body `parameter` shadow: the phantom right, golden also gives the own param_assign the import's value) |

### Coverage

Of the held-out cells the base does not read STRICT_EQUAL in both modes (RS 44 of 68, BT 51 of 56,
PS 20 of 28), the verified binary reads STRICT_EQUAL in both modes in RS 32, BT 27, PS 18; every
other one is named above with its cause (a base cause its no-child twin shares, a gap, or a
residue of another rule). On every one of the 234 cells (implementer's 82, verifier's 152), both
modes: `idnew.py` prints nothing; no cell equal on the base is not equal on the verified binary.

Parents (`strictcmp.parent.bin --parent 3`, every converted cell, both modes): only the categories
the base-equal controls carry as well: a type parameter's typespec parent (b04), the
import_typespec parents (p01), and in generate-block cells the constant / int_typespec / logic_var
parents the generate controls carry (q07, a34_genblk_nochild, a34c, rs08, b22).

## 3. Switch identity (verified binary)

229 cells x 2 modes = 458 databases: with `R11U643_OFF=1`, and with the three law switches set, every
database is byte-identical to the pristine binary's; with `R11V643_OFF=1`, and with the five
verifier switches set, every database is byte-identical to the implementer's binary's (rebased.bin).

## 4. Prediction of the gate (written before it ran)

- uhdm2rtlil: CONVERSION bits_type_param default/testflags and param_shadows_wildcard_import
  default/testflags (the implementer's four); possibly further rows where a module's bound names a
  parameter that a child of the module declares too (the RS fix), toward equal only.
- probe: the implementer's two conversions (r11u267repro O/o02, o07) and the new cases of
  r11u643repro and v11u643repro.
- surelog: none. svtests: none expected (first run of this patch; a mover would be an RS bound in
  a module with a child, or a `$bits` of a struct over a type parameter).
- Content scan: ff_nested_cfg_guard default/testflags (toward golden, the implementer's), the
  converted rows, and the `__FILE__` path rows (path noise).

## 5. Earlgrey_0_1 (the master's note 6): the laws fire, no byte moves

Run on the verified binary with the pass's trace, against the pristine binary, default mode: the
databases are byte-identical. What fires and why the bytes stay:
- § phantomKeepsImportUnderNamedParent643, 11 phantoms (`u_flash_ctrl.u_flash_mp` MpRegions,
  NumBanks, BankW, AllPagesW; `u_flash_ctrl.u_flash_erase_ctrl` WordsPerPage, PagesPerBank, AddrW;
  `u_rstmgr.i_sys_src` / `i_lc_src` PowerDomains, OffDomains): every parent passes the package's
  value down (`.NumBanks(NumBanks)` under `import flash_ctrl_pkg::*`), so the import's constant the
  law keeps equals the own value § ownParamPhantomElabPa547 would write (same value, size, `int`).
- § boundBindsInDeclBody643 (and the verifier's generate-block extension), 12 binds:
  `usbdev_usbif` `input logic [PktW:0] in_size_i` (§ elabPortBoundIntParamTs109 already writes this
  port's bound from its own scope), `ibex_counter` `logic [63:CounterWidth] unused_counter_load` in
  a generate block (CounterWidth is overridden: the size comes from § rangeBoundStoredWidth82 /
  § overriddenBoundParamNoFoldTs19, not from the bound parameter's type), `prim_gate_gen`
  `logic [NumInnerRounds:0][DataWidth-1:0] inner_data` (an `int` localparam: 32 either way).

## 6. Gate (verified binary, every stage but the downstream one)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

| stage | line | movers |
|---|---|---|
| probe | regressions=0 conversions=2 changes=0 only-fresh=178 only-committed=0 | CONVERSION r11u267repro/cases/O/o02, o07; the 178 new cases (64 r11u643repro, 114 v11u643repro) all EQUAL, strict equal |
| surelog | regressions=0 conversions=0 changes=0 | none |
| uhdm2rtlil | regressions=0 conversions=4 changes=0 | CONVERSION bits_type_param default/testflags, param_shadows_wildcard_import default/testflags |
| svtests | regressions=0 conversions=0 changes=0 (BOTH_REJECT=330 DIFFERENT=173 EQUAL=1786 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 of 2346) | none |

Movers against the prediction (section 4): exactly the predicted ones; the RS fix converts no
further suite row.

## 7. Content scan against the control sweep of eea998409

`scripts/content_scan.sh`: 51343 pairs, 50952 STRICT_EQUAL, 178 ONLY_SWEEP (the new probe cases),
4 RAW_STRICT_EQUAL, 207 NOT_EQUAL, 2 STRICT_NOTEQUAL (213 after the fence).

| rows | reading |
|---|---|
| bits_type_param d/t, param_shadows_wildcard_import d/t, probe o02, o07 | the gate's conversions |
| ff_nested_cfg_guard d/t (open, uhdm2rtlil) | toward golden: `idnew.py` golden / base / verified prints nothing, no object of the base that golden has is lost; dump distance to golden 4190 to 4134 (d), 4092 to 4036 (t); the elaborated phantom holds the package's folded 130-bit constant where the base had the unreduced `buildCfg(setUserCfg())`. Its first difference (the definition view's read of the shadowing parameter, cause DS, not taken) is unchanged |
| 38 ibex rows, prim_lfsr_perm d/t (uhdm2rtlil); SimpleUVM, MiniAmiq, SeqDriver d/t, Scoreboard d, ApbSlave d/t (surelog; ApbSlave STRICT_NOTEQUAL col); Tnoc d/t, probe t07_nested_struct_dag16 (RAW_STRICT_EQUAL); 157 sv-tests rows (UVM and testbench rows) | the checkout path the control sweep embeds: every suite row and a spread sample of 20 sv-tests rows rerun with the PRISTINE binary in this worktree read STRICT_EQUAL against the gate's database (`--canon-fullname 2`; 65 of 65), Tnoc d/t byte-identical (its canonical walk overflows), t07 byte-identical and no law fires in it |

uhdm2rtlil rows whose database moved while their verdict stayed not equal (where a downstream
verdict can move): ff_nested_cfg_guard default/testflags only.

## 8. Residues, ranked by what they would convert

1. BT sites the law does not reach where golden takes the default too: always_comb (s04), a
   function body (s05), a generate condition (s06), an initial block (s08), `$bits` of a member
   (s10, s10b), an unpacked struct (s21), the folded sum around the `$bits` in a continuous
   assignment (s15). One rule (Surelog's definition compile of the struct) with more sites.
2. BT model: an enum default (c09, c10: golden the enum's width), no default (c15: golden 1); a
   default that is a packed array of a struct (c11, c11b: golden without the dimensions, 7); an
   alias of the type parameter as a member (c16, c16b, c16c, c16d: golden keeps the call in the
   definition and, c16d, defaults the elaborated continuous assignment). The model abstains on
   all of them (base bytes).
3. BT elaborated param_assign of a vector or array member (c19, c11c, the implementer's b15) and
   of a union (b18): golden defaults it too.
4. PS: an enum literal of the name in the parent (q23), a body `parameter` shadow (q29): golden
   writes the import's value on more objects than the phantom.
5. RS: none of the law's; a20, a15, a16c, a22, a28 differ for the base's causes their no-child
   twins share; a38 (a function call inlined into a child's port actual), a33b (an interface's
   parameter value under an interface child, pass 640's ground).

## Landing check (master, land-change 1a)

The patch was verified on eea998409 and lands on the head after pass 644
(src/ModuleEmit.cpp, which this patch does not write; the patch applied
without a conflict; the landing binary is built on that head).

Held-out grid on what the verifier's 152 cells left unvaried, 28 cells,
both modes, on the landing binary against the base's, read by the list of
all objects and `idnew.py`; the cells are under `landing/`.

- The range bound (r01 to r14): what the bound names when the child
  declares the same name (a `$clog2` of the parameter, a body localparam,
  an enum literal, a genvar, a member of a struct parameter, two names of
  two types), what the sub-instance is (an interface that declares the
  name, a child in a generate block, a gate primitive, a child overridden
  by the parent's name), where the declaring module stands (the top, a
  generate loop with two overrides, three levels each with its own type
  of the name), a function's return type.
- `$bits` of a struct over a type parameter (t01 to t08): the module two
  levels down, in a loop with two overrides, twice (default and
  overridden), as the top, two type parameters with one overridden, an
  override by a package typedef, the `$bits` in a generate block's
  localparam, the localparam passed to a child.
- The phantom (s01 to s04): three levels with two shadowing modules, the
  shadowing child in the parent's generate loop, as an instance array,
  under a parent that sees the name through another package.
- Where the laws meet (x01, x02): the `$bits` localparam as a range bound
  beside a child that declares the name; the shadowing parameter as a
  range bound beside such a child.

What the grid read:

- No cell is further from golden than the base: in all 56 readings the
  count of objects beyond golden and of golden's objects missing is
  unchanged (the laws change values and bindings, not objects) and
  `idnew.py` prints nothing.
- 15 cells move, in both modes, and every one reaches STRICT_EQUAL from
  CMP_FAIL: r04, r06, r09, r11, s01 to s04, t01, t02, t03, t06, t08, x01,
  x02.
- 13 cells keep the base's bytes in both modes: ten are equal before and
  after (r01, r02, r07, r08, r10, r13, r14, t04, t05, t07) and three are
  not equal before and after (r03 an enum literal as the bound, r05 a
  member of a struct parameter, r12 a bound of two names with a
  `logic [3:0]` localparam: causes of the base the law does not reach).
- Parent records (`--parent 3`) on converted cells: the overridden type
  parameter's typespec (x01, t02) and the import typespecs (s01), both
  the base's own (the control t05, equal on the base, shows the first).

Clause pairs rerun on the landing binary, both modes: the first pair of
every law of both clause tables (12 cells; sources diffed). Each pair
differs in its property alone, except rs01 / rs03, where the top's port
width follows the bound so that `.*` stays legal. Golden's values differ
across every pair as the clause says: b01 holds the default's width 2
where b04 has no such value; a01 and a01s swap the sizes 32 and 8 with
the declaring module; rs03 writes the folded 8 at size 64 where rs01
holds 9 at 32; s07b holds 2 where s07 keeps 45; q28z keeps the import's
10 where q28 has the own 9; p08 keeps 10 where p01 has 9. On each pair
the side the clause names converts and the other side is equal before
and after (a01 / a01s convert both).

### The landing gate

Full gate on the landing binary at the head after pass 644: exit 0,
`regressions=0` on all five stages. uhdm2rtlil 4 conversions
(bits_type_param, param_shadows_wildcard_import, default and testflags, to
CMP_EQUAL); probe 2 conversions (r11u267repro O/o02, O/o07) and 178 new
cases, all EQUAL; Surelog suite and sv-tests no mover; downstream
bits_type_param and param_shadows_wildcard_import EQUIVALENT to IDENTICAL.
Every mover is one the verifier predicted.

Content scan against the control sweep: the six conversions, the new
cases and one open row, ff_nested_cfg_guard (both modes), as predicted.
Read against golden by the list of all objects: nothing added (66 objects
beyond golden before and after), four of golden's objects gained (266
missing to 262), `idnew.py` nothing; dump distance to golden 3688 to 3632
lines (default) and 3634 to 3578 (testflags). Byte comparison: Surelog
suite 0 of 1252, uhdm2rtlil 6 of 3182, downstream 3 of 1595, the same
three tests.
