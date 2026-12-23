# Pass 763, verifier (v11u763repro)

Base: f7941e39d (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch was written on an older local base (4027cffc7 plus
pass 759 as verified plus pass 760 as delivered) and moved onto f7941e39d by
the master; this verification runs on the moved patch. Verified binary =
the moved patch's build: the verifier changed no source line.

## Verdict per law

| Law | Verdict |
|---|---|
| § clsScopedTdFormalReach763 | ACCEPT. Every cell where it fires holds golden's placeholder; three named gaps where golden writes the placeholder and the law does not reach (the base's bytes) |
| § assocTypeParamKeyLoopVarArr763 | ACCEPT. The implementer's f13 "abstention" is a boundary golden shows (a class of a module or of the compilation unit: int_var); one named gap (two associative dimensions) |
| § pkgRetLaterDpiCalleeStamped763 | ACCEPT. Minimal pair c01/c01p replaces r08/r10 (which also vary the return type and the module); one named gap (a later SV function exported to DPI: golden stamps) |
| § impCopyClsTdVarIsBareLogic763 | ACCEPT. Minimal pair d14/d14p replaces k10/k01 (which differ in the whole design); two named gaps, both the base's (package variables the base writes as nets; a module hoist the base already writes as a typed logic_var) |

No cell of either grid holds an object (kind, name, line, parent kind)
above both golden's and the base's count, none is further from golden in
reached objects than the base, and every run of our binary exits as the
base's does (two neighbour cells of pass 753 exit 4, "unsupported
constructs", on both binaries).

## Item 1: the merge

- The 35 equal cases of the pass: STRICT_EQUAL on the moved build in both
  views (35/35 parse, 35/35 elaborated).
- `R11U763_OFF=1`: base.bin's bytes on all 90 cells of the pass (35 under
  tests/, 55 under tools/), both views.
- Each switch alone: with `R11U763_FORMALREACH_OFF` the U cells (11) give
  the base's bytes and only they change; `R11U763_TPKEYPROP_OFF` the F
  cells (7); `R11U763_LATERDPI_OFF` the R cells (4);
  `R11U763_IMPCLSTDVAR_OFF` the K cells (6 under tools/, 3 under tests/).
  Every other cell keeps the all-on bytes. Both views.
- The verdicts of all 90 cells on the new base are the ones the
  implementer reported on the old one (35 converted or equal, the residues
  as named). The cells that touch a verifier law of pass 760 (the
  specialization cells k04 and n01) read as reported: the base's bytes,
  cause 8 at n01.
- Neighbours, both views, base.bin against the moved build, byte for byte
  (no golden needed for identity): 1008 cells of tests/ and tools/ of
  r11u753, v11u753, r11u758, v11u758, r11u759, v11u759, r11u760, v11u760.
  1005 SAME in each view; two FAIL with exit 4 on BOTH binaries
  (r11u753 L/h3 and L/s08: "unsupported constructs", the base's); one
  DIFF: tools/probe/r11u760repro/cases/U/u01_oob_formal_inherited_scoped,
  pass 760's cause-4 cell, which now reads STRICT_EQUAL in both views
  (base CMP_FAIL).
- Surelog logs: no `ERR:`/`SNT:`/`FTL:` line on any of the 90 cells or the
  master's four, either view.

## Item 2: § clsScopedTdFormalReach763 (the placeholder)

h01 formal by formal, golden / base / patched (both views read the same):

| Formal (as written) | Declared in | Golden | Base | Patched |
|---|---|---|---|---|
| new `leaf::size_t max_size = 256` 15:22 | base | placeholder `leaf::size_t` 15:22-15:28, instance p | listing `int_typespec size_t` | golden's |
| put `leaf::byte_t b` 17:27 | base | placeholder `leaf::byte_t` 17:27-17:33, instance p | two copies `logic_typespec byte_t` 17:27 | golden's |
| put `mid::nib_t n` | mid (own) | listing `bit_typespec nib_t` | the same | the same |
| run `input mid::size_t count` 19:24 | base (inherited by mid) | placeholder `mid::size_t` 19:24-19:35 (direction: whole name), instance p | listing | golden's |
| run `output base::byte_t last` 19:50 | base (own) | listing `logic_typespec byte_t` 4:13 | two copies 19:50 | two copies 19:50 (base's) |
| both `leaf::size_t a` 22:27 | base | placeholder, instance p | listing | golden's |

Keys (parse view): golden's missing 8 to 0, objects beyond golden 30 to 20,
no key above golden's and the base's count. What remains is four copies of
`logic_typespec byte_t` (11:30 and 12:48 at the in-body extern prototypes'
`byte_t b` and `output byte_t last`, twice 19:50 at `base::byte_t last`),
each with range, two constants and a ref_typespec, where golden binds the
listing. They are the BASE's: base.bin writes the same 16 dump lines, and
`R11U763_OFF=1` keeps them. They are not pass 759's or 760's: with
`R11U759_OFF`, `R11U760_OFF` (and every `R11U<n>_OFF`/`R11V<n>_OFF`,
n = 1..762) the base still writes them; only `R11U175_OFF` changes their
spans (16 to 12 lines at those spans: § of pass 175's formal span). The
formal emitter's typedef copy predates the switched laws; it is pass 759's
named residue (its cell A a06).

Held-out grid (tools/probe/v11u763repro/cases/A, tests/probe/v11u763repro/cases/A),
both views:

| Cell | Axis | Golden at the formal | Patched |
|---|---|---|---|
| a01 | typedef inherited through an extending INTERFACE class (`ic2::size_t`, size_t in ic) | placeholder (also at the in-body prototype) | the base's typedef: GAP (A) |
| a01p | the same through the declaring interface class | fresh int_typespec | the base's (base residue) |
| a02 | `extends base #(int)` | placeholder | golden's, EQUAL |
| a03, a03p | root a typedef of the class (`typedef leaf leaf_t`, and of base) | placeholder in BOTH | the base's typedef: GAP (A) |
| a04 | in-body task, `input leaf::size_t` | placeholder | EQUAL |
| a05 / a05p | another class's out-of-body method, `leaf::size_t` / `base::size_t` | placeholder / typedef | EQUAL / the base's |
| a06 / a06p | module function, class root from `import p::*` | placeholder / typedef | GAP (A) / EQUAL |
| a07 / a07p | enum typedef | placeholder / typedef | golden's placeholder (the enum listing elsewhere is the base's) |
| a08 / a08p | packed struct typedef | placeholder / typedef | EQUAL / EQUAL |
| a09 / a09p | shadowing: leaf redeclares size_t | leaf's own typedef / base's typedef | EQUAL / the base's |
| a10 / a10p | class of a module | placeholder, no instance / typedef | golden's (the module class's method listing is the base's) |
| a11 | typedef of a type parameter (`typedef T elem_t`, `extends base#(byte)`) | placeholder | golden's (prototype's binding the base's) |
| a12 | `ref leaf::word_t` | placeholder | golden's (prototype copy the base's) |
| a13 | another class's in-body function | placeholder | EQUAL |
| a14 | package function, inherited enum | placeholder | golden's |
| a15 | base in another package | placeholder | EQUAL |
| a16 | generic class's own typedef `lru::size_t` | fresh int_typespec (resolves) | not fired: the base's |
| a17 | generic derived class, typedef in its generic base | placeholder | EQUAL |

Coverage: of the 17 cells where golden writes the placeholder, the law
writes it in 13; the four others (a01, a03, a03p, a06) are the gaps named
in CLAUSES, each the base's bytes. The law never fired where golden
resolves the type (a05p, a06p, a07p, a08p, a09, a09p, a10p, a16: pn
SAME or the patched reading equals golden's at the formal).

Surelog: no message on any A cell in either view (a14's first version
called `p::base::X1` from the module and drew `[ERR:UH0748] "p::X1" names
no member of its package`; the call was taken out and the cell rerun).

## Item 3: § assocTypeParamKeyLoopVarArr763

h02 converts in both views. Held-out grid B (both views):

| Cell | Axis | Golden | Patched |
|---|---|---|---|
| b01, b02 | queue / dynamic array of a type-parameter element | the base's loop variable | EQUAL (not fired) |
| b03 | `int m[K][string]`, two loop variables | array_var for both | the base's int_vars: GAP (A) |
| b04 | nested foreach over two properties keyed by type parameters | array_vars | EQUAL |
| b05 | loop in an out-of-body constructor | array_var | EQUAL |
| b06 | derived class's out-of-body method over the inherited property (`extends lru#(string)`) | array_var | EQUAL |
| b07 | specialization with a class type as key | array_var | EQUAL |
| b08 | package function over `o.m_hash[key]` | array_var | EQUAL |
| b09 | the key read in the body | array_var | EQUAL |
| b10 | two declarators `m_a[K], m_b[K]` | array_var | EQUAL |
| b11 | static property, static out-of-body function | array_var | EQUAL |
| b12 | key the class itself (not a type parameter) | the base's | EQUAL (not fired) |
| b13 | key `K` a package typedef, class not parameterized | the base's | EQUAL (not fired) |
| b15 | task, key type parameter defaulting to a class | array_var | EQUAL |
| b16 | the class in the compilation unit | int_var (the base's) | EQUAL (not fired) |

A cell of an in-body method of a derived class over the inherited property
drew `[ERR:CP0317] Undefined type "K"` from Surelog (both views): not
evidence, removed. The implementer's f13 (a class of a module) is a
boundary, not an abstention: golden writes the int_var there and in the
compilation unit (b16), the array_var in a package (f02); the law's
`classPropRes21` gate carries it. Coverage: of 11 cells where golden makes
the array_var, the law makes it in 10 (b03 is the gap).

## Item 4: § pkgRetLaterDpiCalleeStamped763

h03 converts in both views. The implementer's pair r08/r10 differs in
more than the callee (return types chandle/int, the module's call): the
minimal pair is C/c01 (a DPI import declared later: stamped) against c01p
(an SV function of the same signature declared later: bare), and c02
(the import declared earlier: stamped, the base's) against c01: the order
does not matter for an import. Held-out grid C (both views):

| Cell | Axis | Golden | Patched |
|---|---|---|---|
| c03 | an SV function declared later and `export "DPI-C"`ed | stamped | bare (the base's): GAP (A) |
| c04, c05 | `context`, `pure` import declared later | stamped | EQUAL |
| c06, c07 | the call in a package class method (in-body, out-of-body) | not stamped | EQUAL (not fired) |
| c08 | module function through `p::re_comp` | the base's | EQUAL (not fired) |
| c09 | the later import's call as an argument of an earlier SV function | the outer call stamps the inner func_call (the base's rule, missing in ours) | inner actuals stamped as golden; the outer stamp the base's residue |
| c10 | a later SV function and a later import in one return | import's actuals stamped, function's bare | EQUAL |
| c11 | a default argument of a later import | parse view: golden stamps the default's constant (the base's residue); elaborated EQUAL | nearer |
| c12 | part-select, concatenation, sized literal, operation actuals | stamped | EQUAL |
| c13 | a task assigning the same call beside the function | the function's actuals stamped, the task's bare | EQUAL |
| c14 | compilation-unit function | the base's | EQUAL (not fired) |
| c15 | the import declared in another package, wildcard-imported | the base's | EQUAL (not fired) |
| c16 | the call in a conditional operand of the return | stamped | EQUAL |

## Item 5: § impCopyClsTdVarIsBareLogic763

h04, key by key (golden / base / patched), parse view: the copies
`class_var rq` in ap, bp and the module 2/2/1 to 0 and `logic_var rq`
0 to 2/2/1 (golden's); `int_var n` in ap and bp to `logic_var n` (golden's:
the importing package's copy of the int-typedef local IS golden's bare
logic_var, h04 lines 160 and 332 of golden's dump). What remains is all the
base's (identical in base.bin's database):

- `import_typespec up` 33:10: golden one, unparented; ours two, parented at
  the module instance.
- golden's home placeholders `unsupported_typespec rt::q_t` 13:5 and
  `rt::cnt_t` 14:5 (unparented): ours none.
- `unsupported_typespec rt::q_t` 17:5 (the method local `bq` in each
  importing package's clone): golden 8 parented at a ref_typespec, ours 4
  there and 4 unparented; the clones' placeholder spans are 13:5-13:12 in
  ours, 13:5-13:9 in golden.
- the module's hoisted `n`: the base already writes it as a logic_var but
  keeps a ref_typespec to `int_typespec cnt_t`; golden writes no typespec
  (cell D/d15 isolates it: a named gap of the law, which leaves a variable
  already a logic_var untouched).
- the home `int_var n`'s typespec: golden an unnamed int_typespec 6:13,
  ours `cnt_t` (the base's; the implementer's k03/k09).

Held-out grid D (both views):

| Cell | Axis | Golden copy | Patched |
|---|---|---|---|
| d01, d07, d11, d12 | package variable typed by a class typedef of a vector, packed struct, string, an inherited one | bare logic_var | the base's logic_net with typespec: GAP (A), the law's road (emitPackageVar) is not taken for a net |
| d09, d13 | the same imported by a module, in a generate block | bare logic_var | the base's net |
| d02, d03, d04 | a local of a method, a task, a package function | no copy | not fired (the base's) |
| d05 | three importing packages | bare logic_var each | EQUAL |
| d06 | `import up::comp;` (explicit) | no copy | not fired |
| d08 | enum class typedef, package variable | bare logic_var | golden's (the enum listing the base's) |
| d10 | a module importing the ctor local of a specialization typedef | bare logic_var | golden's copy (home placeholder the base's) |
| d14 / d14p | ctor local typed by a class typedef / by a package typedef | bare / typed class_var | EQUAL / the base's elsewhere |
| d15 | module hoist of an int class-typedef local | bare logic_var | the base's typed logic_var: GAP (A) |

## Item 6: cause 8 (N/n01)

Confirmed in both views by object keys: golden three `type_parameter T`
with `param_assign` under `class_typespec res` (and three
`logic_typespec it_t` under the type parameter), ours one; golden two
`class_typespec` 10:7 parented at a ref_typespec, ours four unparented.
Base and patched identical. Not fixed here.

## Item 7: `--parent 3`

97 cells of both grids that `uhdm-cmp` reads equal on the base: the
strict comparator's `--parent 3` count against golden is 54 on the base
and 54 on the patched build; no cell rises.

## Axes of the grid and what all cells share

Varied: where the construct stands (package class, module class,
compilation unit, package function, module function, another class, in-body,
out-of-body, constructor, task, static method), the typedef's target
(int, vector, struct, enum, string, class specialization, type parameter),
the path of inheritance (one, two levels, another package, interface class,
generic base), the root's spelling (class, typedef of a class, wildcard
import), shadowing, the callee kind (import, context, pure, export, SV
function), order, actual forms, number of importers, explicit import,
generate block. Shared by every cell and not varied: one source file; one
top module; no class instantiated more than once.

## Gate and content scan

Prediction (written before the gate): probe `regressions=0
conversions=0`, only-fresh = 76 (the implementer's 35 and these 41
cases), no change of a committed row; surelog `regressions=0
conversions=0`, BuildUVMPkg stays NOT_EQUAL in both modes, SimpleUVM,
SeqDriver, MiniAmiq, ApbSlave, Scoreboard keep their verdicts; uhdm2rtlil
no mover; svtests `regressions=0 conversions=0` (the 156 UVM rows stay
not equal). Content scan: the 156 UVM rows and BuildUVMPkg (both modes)
move, plus the scan's standing noise (seven generated/ rows, t07, tnoc).

Gate on the frozen verified binary (md5 777c89441fbdbeca00709ba05011f2dc,
the moved patch's build), `tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, exit 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=76 only-committed=0`
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`;
  SimpleUVM, SeqDriver, MiniAmiq, ApbSlave (both modes) and Scoreboard
  (default) CMP_EQUAL/equal; BuildUVMPkg CMP_NOTEQUAL in both modes, its
  first divergence `constant` 47752:48 on base and verified alike.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1796 of 2346)

Movers against the prediction: as predicted, none.

Content scan against control/f7941e39d (strict comparator
strictcmp.bin): 59858 pairs differ in bytes, 59622 STRICT_EQUAL, 76
ONLY_SWEEP (the 76 fresh cases), 158 NOT_EQUAL, 2 RAW_STRICT_EQUAL.
The moved rows are exactly the 156 UVM rows of sv-tests, BuildUVMPkg in
both modes, and the two standing-noise rows (generated/tnoc and probe
r11u123canon t07, RAW_STRICT_EQUAL). No uhdm2rtlil row moved bytes, so no
downstream verdict can move. None of the five equal UVM-style Surelog rows
moved content.

First divergence of the 156 UVM rows (uhdm-cmp, base = control databases,
verified = the gate's):

| First divergence | Base | Verified |
|---|---|---|
| `constant` 3426:48 (pass 762's) | 118 | 148 |
| `unsupported_typespec (uvm_lru_cache::size_t)` 150:66 (cause 4) | 16 | 0 |
| `array_var (uvm_pkg::uvm_lru_cache::keys::key)` 277:18 (cause 5) | 18 | 0 |
| `logic_var (abc_pkg::ABC_layering::rq)` 1694:32 (cause 7) | 1 | 0 |
| `class_typespec (uvm_resource)` 53:3 (cause 8, next) | 0 | 5 |
| `decompile:` | 2 | 2 |
| `package uvm_pkg` | 1 | 1 |

35 rows moved their first divergence (the implementer's 34 plus the base's
`rq` row). Object keys (golden / base / verified) of all 35 and a sample
of five unmoved rows (16.10 property-local-var, 18.11, 18.5.1,
uvm_env_class_0, uvm/uvm_files): in all 40 the objects beyond golden fall
(e.g. uvm_test_init 142507 to 142097) and golden's missing objects fall
(229300 to 229095); no key above golden's and the base's count, no key
further from golden's count than the base's.

## Landing check (master, land-change 1a)

The verified patch stands on the head it is landed on; the four
sources equal the verifier's tree. On the landing binary, against
the control binary of the head, both modes, every run of our binary
exits 0 and no Surelog log of a cell holds an error:

- The 76 equal cases of this pass (implementer's 35, verifier's
  41): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Four held-out cells of the master, one per law. `landing/z02`
  (two type parameters, three properties, two out-of-body methods
  with four loops) and `landing/z03` (package functions returning
  DPI imports declared later and earlier, with three arguments and
  as an operand) convert in both modes. `landing/z01` (formals
  written through a derived, a middle and the declaring class of a
  three-level hierarchy) and `landing/z04` (constructor and method
  locals typed by class typedefs, two importing packages and an
  importing module) stay not equal and move nearer golden in both
  modes (order-free distance 210 to 124 and 202 to 131 dump lines
  in the parse view, 219 to 125 and 248 to 177 elaborated), with no
  key above golden's and the control's count and no golden object
  lost; what remains in them is the base's, read by the verifier
  (items 2 and 5).
- A held-out cell of pass 747 (a class reading imported variables
  typed by class typedefs) moves nearer in both modes (552 to 531,
  629 to 608). 42 further held-out cells of passes 745 to 761 and
  seven pair cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No row changes its verdict in any stage; the 76 new
probe cases read EQUAL. Content scan against the control sweep of
the head: BuildUVMPkg in both modes and the 156 UVM rows of sv-tests
(not equal before and after, nearer golden by the verifier's
reading) and the new cases; no equal row moves, no row of the
uhdm2rtlil suite moves.
