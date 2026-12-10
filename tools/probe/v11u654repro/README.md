# Verifier of pass 654 (v11u654repro)

Base feccfdfdd (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4); the
implementer's patch (written on ba5be75b3) applied with `git apply -3`.
Direction everywhere: LHS / `<` / golden = Surelog; RHS / `>` = ours.

## Verdict

| Law | Verdict |
|---|---|
| § varInitPatEnumFold654 | ACCEPT-WITH-FIX (§ varInitPatEnumElemWidth654v, `R11V654_ENUMELEMWIDTH_OFF`) |
| § keyValuePatKeepsSize654 | ACCEPT |

`R11U654_OFF=1` drops both laws and the fix (the base's bytes);
`R11V654_OFF=1` drops the fix alone (the implementer's bytes).

## 1. Reproduction

- PatternIndexKeyArray, both modes, `verify_golden.py --filter
  '^PatternIndexKeyArray$'`: the implementer's binary CMP_EQUAL / strict
  equal in default and testflags (CONVERSION against the committed
  CMP_NOTEQUAL rows); the pristine binary CMP_NOTEQUAL in both.
- The implementer's grid (cases pk, ks; 58 cells, both modes): 42 strictly
  equal per mode (10 on the base), no equal cell lost, no key above both
  golden's and the base's count; summed excess over golden 76 + 134 = 210
  on the base, 43 + 101 = 144 patched. All as reported.

## 2. What broke: the element width of a folded enum constant

The law states that an enum constant folded as an outermost positional
element of an array takes the element width.  The code reached that size
only through the base's outermost resize, which resizes a constant of size
64 (an unsized literal, an `int` enum's enum_const) and nothing else.  A
folded enum whose own size is not 64 kept its own size:

| cell (cases/ew) | golden | implementer |
|---|---|---|
| `logic [7:0] v[2] = '{A2, A1}`, 4-bit enum | 8 8 | 4 4 |
| `int` / `byte` / `shortint` / `logic [1:0]` element | 32 / 8 / 16 / 2 | 4 |
| `int` element over a `byte` enum | 32 | 8 |
| a queue of `logic [7:0]` | 8 | 4 |
| `'{A2, 5, 4'd3}` | 8 8 4 | 4 8 4 |
| `'{0: A2, 1: A1}`, `'{default: A2}`, a nested positional row | 4 (own) | 4 |
| `'{4'd2, 4'd1}` (sized literals) | 4 4 | 4 4 |

The same rule produced the attack-point-3 finding: in `sub #(4) a(); sub
#(8) b();` with `enum logic [W-1:0]` and `k_t v[2] = '{A2, A1}` golden writes
8 in `b` (the element width there), where the implementer wrote 4 (the size
remembered from `a`).  It is not the remembered size that is wrong: with a
string member beside the enum in a struct golden keeps 4 in both instances
(its one enum_const, elaborated at the parameter's default, cases
in/param_width_struct2, ws/s_def_8), as the remembered size gives.  A first
fix of the verifier (use a remembered size only at the same enum width)
lost that cell and was withdrawn before any gate.

Fix, § varInitPatEnumElemWidth654v (src/ExprEmit.cpp, the outermost
resize in `SimpleAssignmentPattern`): a constant the element fold wrote
(`enumFoldSize654` holds it), as an outermost positional element of an
unpacked array target, not a key value, takes `el->type`'s width whatever
its own size.  An overridden type parameter in the element type's alias
chain or the enum's base type abstains: golden sizes at the default's width
there (in/typeparam2: `typedef enum T`, `#(.T(byte))`, golden 4; tp/
elem_T_override: element `T`, golden 8, the default `logic [7:0]`), slang's
type is the override's.  No state.

After the fix: the eight ew cells convert in both modes, in/param_width2,
in/param_width2_rev and ws/a_8_12 carry golden's size in every instance
(open by the base's `logic_var` of the second instance), in/typeparam2 is
back at the implementer's bytes.

## 3. Attack grid (held out; 124 cells, both modes)

Axes, one group each (cases under tests/probe/v11u654repro/cases when
strictly equal in both modes, else tools/probe/v11u654repro/cases):

| group | axis | cells |
|---|---|---|
| ef | the enum's form: sized base, anonymous, `byte`, `shortint`, 1-bit, package enum by wildcard import and by qualified name, an `int` array of enum constants, a cast element | 9 |
| pf | the pattern's form: positional with a literal and a variable, nested 2 and 3 deep, index keys, index key with `default:`, member key, type key, struct `default:`, replication | 9 |
| vt | the variable's type: queue, string-keyed associative array, dynamic array, struct in an array, array in a struct, struct of logic members, enum second member, three members, a real member, a nested struct | 10 |
| pl | where the variable stands: package, `$unit`, program (instantiated and not), generate block (if and for), interface, task local, class property, static block variable, `static` and `const` module variable, a module instance, the `$unit` pair's module partner | 15 |
| bd | not a declaration initializer: procedural and continuous assignment, parameter, localparam, port default, function argument, return value, default argument | 8 |
| bc | not an enum constant: a parameter element, a concatenation, a conditional, `.first()` | 4 |
| in | instances: a value parameter changing the enum's width (both orders and equal), the element width, the struct member width, a type parameter, two variables of one typedef, three instances, nested instances, one package enum in two modules, a package parameter width | 11 |
| ws, tp | parameterized widths under a string member; type parameters as element and as enum base | 4 + 4 |
| ew | the element-width arm (section 2), sized-literal partner | 17 |
| ks | § keyValuePatKeepsSize654: element types `shortint`, `logic [7:0]`, `bit`, `byte`, `real` (with real and integer literals), struct, string; element forms parameter, variable, concatenation, negative, based, unbased, string, enum constant; depth 3 with keys and mixed; `default:` key; placement package, interface, generate, class property, two instances, parameter, continuous and procedural assignment, return value; a cast key value; a queue element; a replicated outer pattern; a member key | 33 |

Two ks cells slang rejects (a `default:` over a nested pattern, a struct
`default:` over a nested pattern) are dropped.

| per mode (default and --elabuhdm alike) | my grid | implementer's grid |
|---|---|---|
| cells | 124 | 58 |
| strictly equal on the base | 15 | 10 |
| strictly equal on the verified binary | 78 | 42 |
| equal on the base, not on the verified binary | 0 | 0 |
| cells further from golden than the base (dump lines) | 0 | 0 |
| cells further from golden than the implementer's binary | 0 | 0 |
| cells whose per-key excess over golden rises | 0 | 0 |

Summed excess over golden (all objects, per key, golden / base / verified
listed by the object lister), all 182 cells: default 464 base, 261
verified; --elabuhdm 756 base, 541 verified.

Objects above both golden's and the base's count: one key in one cell,
both modes: pf/typekey (`rec_t r = '{k_t: A1, int: 3}`), `constant 4:20
^operation`.  The fold's value and size are golden's (INT:1, 64); golden
holds it unparented under a tagged_pattern, ours writes no tagged_pattern
for a type key and parents both values at the operation (the literal `3`
beside it is parented the same on the base).  The base's ref_obj stood in
the same slot with the same parent; the excess of the cell stays 3.  Named
(CLAUSES), not fixed: the defect is the base's type-key route.

Parents (`strictcmp --parent 3` on every moved cell, both grids, both
modes): the only parent records that differ are typespec parents of the
base (enum_typespec under the variable, import_typespec under the
module) in pk/assoc_int, pk/struct_var_import, ef/pkgwild, vt/queue,
vt/dyn, vt/assoc_str; none on an object the laws or the fix write.

Byte movers among cells equal before and after: ef/pkgqual,
in/pkgenum_two_mods, in/pkg_width_param: the base's unreachable `ref_obj`
leftovers of the folded names are gone, nothing added.

What every cell has in common, and the cell that flips it: one source file
(not varied: a law of one expression); module `top` as the top (pl/program_*,
pl/module_inst_arr, in/* make another module the carrier); a typedef'd enum
(ef/anon flips it); the enum declared in the same scope (ef/pkgwild,
ef/pkgqual, in/pkgenum_two_mods, in/pkg_width_param flip it); one variable
(in/two_vars); one instance (in/*, ks/two_inst); implicit enum values
(ef/sized4, ef/shortint_enum, ew/l8_arr_l4enum_hex flip it).

### Clauses of § varInitPatEnumFold654 measured on golden

- the container (cont654): module, interface (pl/iface_arr), package
  (implementer pk/pkg_var), generate block (pl/gen_arr, pl/gen_struct_loop),
  program instance (pl/program_inst) fold; `$unit` keeps the ref
  (pl/unit_arr against pl/mod_arr), a program never instantiated keeps it
  (pl/program_arr), a task local, class property and static block
  variable keep it (pl/task_local, pl/class_arr, pl/always_static).
- a declaration initializer: function argument, default argument, return
  value, procedural and continuous assignment keep the ref in golden
  (bd/*); a parameter and a localparam fold in golden by the parameter
  route (bd/param_arr, bd/localparam_struct: open, not this law's ground);
  a port default folds in golden (bd/port_default: abstention).
- inside an operation (cast, concatenation, conditional): golden folds the
  whole operation (abstention, as the implementer's `OFF + 1`).
- the implementer's generate-scope and interface abstentions hold for
  struct variables only; arrays there fold and are equal (CLAUSES of
  r11u654repro narrowed).

Coverage (per mode, both alike): of my 124 cells the verified binary
changes 94: 63 convert to strictly equal, 28 stay open, 3 were equal.  In 23 of the 28
every line the laws change reads golden's value (the cell is open by a
base cause: the second instance's `logic_var`, the member-key end column,
golden's whole-operation fold, the strict fields of a class or a
variable element); in 5 an object the laws write differs from golden's in
one field, each a named abstention: in/typeparam2 and tp/elem_T_override
(an overridden type parameter, size), ws/one_8 and ws/s_8_12 (golden's
enum_const at the parameter's default, size), pf/typekey (parent).  Three
cells equal on both binaries move in bytes only (ef/pkgqual,
in/pkgenum_two_mods, in/pkg_width_param: the base's unreachable ref_obj
leftovers are gone).  30 cells are not moved: 12 equal on both binaries
(bd/cont_arr, bd/proc_arr, pl/always_static, pl/program_arr, pl/unit_arr,
six ks cells whose elements are outermost, packed, real or unbased or a
nested positional row, ew/l8_arr_sized_lit) and 18 open on both: the
boundaries where golden keeps
the reference (bd/func_arg, bd/func_default_arg, bd/func_return,
pl/class_arr, pl/task_local), golden's folds outside the law (bd/param_arr,
bd/localparam_struct by the parameter route, bd/port_default,
bc/param_el, bc/concat_el, bc/ternary_el, ks/concat_el: golden folds a
concatenation element to one constant), and base routes (ef/anon,
ew/pkg_l8_arr_l4enum, ks/pkg_var, ks/queue_el, ks/repl_outer,
ks/struct_member_key_arr).

## 4. Switch-off identity

Every cell of both grids and the implementer's (180 directories, both
modes, `bin/swoff1.sh`): `R11U654_OFF=1` on the verified binary writes the
pristine binary's bytes in 360 of 360 runs; `R11V654_OFF=1` writes the
implementer's binary's bytes in 360 of 360.

Whole probe set, before the gate: `R11U654_OFF=1` on the verified binary,
`tests/sweep.sh --corpus probe`, then `scripts/content_scan.sh` against the
control sweep of feccfdfdd: of 47,571 databases, 47,450 STRICT_EQUAL and 1
RAW_STRICT_EQUAL (the r11u123canon case, read by the raw walk as in earlier
passes) in content, 120 ONLY_SWEEP (the 42 + 78 new cases); no content
moved.  The probe compare: 95 ONLY-FRESH not equal, all cases of this pass
(the 25 others are equal on the base too), no other line.
`R11V654_OFF=1` (the fix off), the same probe stage: 9 ONLY-FRESH not
equal, the eight ew conversions and tp/elem_T_default, the cases that need
the fix; no other line.

## 5. Predicted movers of the gate

- probe: no existing case moves; ONLY-FRESH: the 42 cases of
  tests/probe/r11u654repro and the 78 of tests/probe/v11u654repro, all
  EQUAL.
- surelog: PatternIndexKeyArray default and testflags convert
  (CMP_NOTEQUAL to EQUAL); nothing else moves in status.
- uhdm2rtlil: nothing moves in status.
- svtests: nothing moves in status (not run by the implementer).
- content scan: the two conversions and the new probe cases; open rows
  holding a module, interface, package or program variable initialized by
  a pattern with an enum constant, or a key over a positional pattern, may
  move toward golden; none is known by name.  Rows that embed the
  checkout path (ibex, prim, the UVM rows, Tnoc) differ in bytes only.

## 6. Not taken by the implementer (one line each)

- yosys_issue_4318_package_param_cross_ref: agree, a package-qualified
  parameter in a package subroutine (cases/qp), plus two call-evaluator
  causes next to pass 651.
- func_default_args: agree, UHDM v1.96's evaluator binds omitted defaults
  against the older law evalFuncOmittedDefaultKeepsCall196, plus the
  constant's type.
- func_struct_array_member_cond_write: agree, packed array of struct
  typespec (passes 653 and 648).
- unit_scope_param_slice: agree, several causes beginning with `$unit`
  parameters left unbound in a generate-scope assignment.
- ff_nested_cfg_guard: agree, a struct parameter folded from a call of a
  call, long tail.
(Read from the implementer's README and dumps; not re-measured.)

## 7. Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit 0.

- probe: `regressions=0 conversions=0 changes=0 only-fresh=120` (the 42
  + 78 new cases, all EQUAL).
- surelog: `regressions=0 conversions=2`: PatternIndexKeyArray default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL, as predicted.
- uhdm2rtlil: `regressions=0 conversions=0`, as predicted.
- svtests: `regressions=0 conversions=1`:
  generated/hdlconv_std2017/hdlconvertor_std2017_p633.sv DIFFERENT to
  EQUAL.  Not in the prediction: its source is PatternIndexKeyArray's
  (`pair_t va[int] = '{10:'{OFF, "switch10"}, 20:'{ON, "switch20"}};`),
  the pass's own target construct, carried by the sv-tests corpus too; the
  implementer did not run this stage.

## 8. Content scan (gate against the control sweep of feccfdfdd)

52,168 pairs differ in bytes: 51,841 STRICT_EQUAL, 4 RAW_STRICT_EQUAL
(Tnoc in both modes and in sv-tests, the r11u123canon probe case), 120
ONLY_SWEEP (the new probe cases), 201 NOT_EQUAL and 2 STRICT_NOTEQUAL.
Of these 203: PatternIndexKeyArray in both modes (the conversions; the
sv-tests conversion keeps no database), and 201 rows of the known
checkout-path families: the Surelog UVM rows (SimpleUVM, MiniAmiq,
SeqDriver, Scoreboard, ApbSlave at a column), 18 ibex and prim rows of
uhdm2rtlil per mode, 157 sv-tests UVM and chapter-18 constraint rows.  The
pristine binary rerun on each row's own command line in this worktree
writes the gate's bytes exactly on all 9 Surelog UVM rows, both Tnoc rows,
all 36 uhdm2rtlil rows and a spread sample of 20 sv-tests rows (every
eighth of the list, UVM and constraint rows both); so no open row moved in
content, and no uhdm2rtlil row moved in bytes by the pass (no downstream
verdict can move).

The fix alone, probe stage: the sweep with `R11V654_OFF=1` and the gate's
probe stage differ in 9 of 47,571 databases, the 9 cases of section 4.

## Landing check (master, land-change 1a)

Held-out cells on the axis the grids varied least: the FORM of the enum
constant's value (the grids' enums are implicit but for three cells) and
the number and combination of things one pattern holds. 25 cells under
`landing/` (a 26th, an x/z value with a successor, slang rejects), one
base (`typedef enum logic [3:0] {A1 = <value>, A2} k_t; k_t v[2] = '{A2,
A1};`) with one thing changed, both modes, read by the list of ALL objects
(golden, base, landed binary) and by `idnew.py`.

| reading, per mode (default / --elabuhdm) | cells |
|---|---|
| strictly equal on the base | 0 / 0 |
| strictly equal on the landed binary | 5 / 5 (v01 sized hex, v05 plain decimal, v06 signed sized, v07 underscores, n10 `int` elements) |
| nearer golden, not equal | 17 / 17 |
| at the base's bytes | 3 / 3 (n01, n07, n08: every element is `A1 = 'hA`) |
| objects beyond golden rise, golden's objects lost, or a key above golden's and the base's count | 0 / 0 |

What stays open in them, each no worse than the base in any object:

- **An enum constant whose value is an UNSIZED based literal** (`'hA`,
  `'b101`, `'d5`, `'HA`; v02, v03, v04, v08, v13, n01 to n09, n11): the
  fold abstains and the element stays the base's `ref_obj`; golden folds
  it (`'hA`, HEX, the enum's size). The implicit successor beside it
  folds and is golden's.
- **A value written as an expression or a parameter** (v09 `1+2`, v10):
  the folded constant has golden's value, kind and size; its decompile
  is the enum_const's text (`1 + 2`) where golden writes the value (`3`).
- **Base causes the fold copies**: an octal value (v11: golden's
  enum_const is `UINT:7` / `7`, ours `OCT:7` / `4'o7`), the successor of
  an expression or a negative value (v09, v12: golden's enum_const is 1,
  ours the successor), the range span of a third dimension (n12).

Clause pairs rerun (first B pair of each law, both modes, base against
landed binary): pk/arr_enum_one against pk/enum_var (the source differs
in `v[1] = '{OFF}` against `v = OFF`; golden folds the first, keeps the
reference in the second); ew/l8_arr_l4enum against ew/l8_arr_l4enum_idx
(positional against index keys alone; golden 8 against 4). The pair of
§ keyValuePatKeepsSize654, ks/arr2_idx against ks/arr1_pos, varies the
depth and the keys together; the twin `landing/twin_ks_pos_outer`
(`'{'{1, 2}, '{3, 4}}`, the same depth without keys) reads 64 in golden
like ks/arr2_idx, where ks/arr1_pos reads 32: the boundary is the
outermost pattern, as the clause says, and the key is not part of it
(the base wrote the positional twin right already).

### The landing gate

Full gate on the landed binary (all five stages): exit 0, `regressions=0`
in every stage. Movers: PatternIndexKeyArray default and testflags
(Surelog suite, CMP_NOTEQUAL to CMP_EQUAL) and
`hdlconvertor_std2017_p633.sv` of sv-tests (DIFFERENT to EQUAL; the same
source), as the verifier's gate read them; 120 new probe cases, all
equal; no downstream verdict moved. Byte movers whose verdict did not
move: EnumArray and EnumArrayListedElements of uhdm2rtlil, both modes,
equal before and after: the base's unreachable `ref_obj` leftovers of the
folded names (one and two per row) are gone, the list of all objects is
golden's (135/136/135, 51/52/51, 145/147/145, 61/63/61 objects in golden /
before / after), `uhdm-strictcmp --parent 2` reads equal before and
after. Content scan against the control sweep: the two converted rows and
the new cases; every other pair strictly equal.
