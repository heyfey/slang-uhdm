# Pass 710 (r11u710repro): six laws, one suite row

Implementer pass on eight open rows (base: the tree after pass 704, commit
924304740). Six causes taken, six laws, each switched under
`R11U710_<NAME>_OFF` (all of them under `R11U710_OFF`). One row reads
equal under both comparators in both modes. Two rows move toward golden.
The other five are read to their chains and left, with the reason for each.

No independent verifier has run on this pass yet (implementer's record).

## Table by cause

The distances come from the row's own command line, run in both modes:
- `all` = object keys (kind, name, line, parent kind) that golden and ours
  do not share, unreached objects included.
- `vis` = the same keys without the parent part.

"Before" is the base binary; "after" is this pass's final binary. The two
modes read the same except where both values are given.

| row (suite) | before all/vis | after all/vis | status after (both modes) |
|---|---|---|---|
| ff_reset_loop_named_pattern_cfg_index (u) | 722/660 | 714/656 | STRICT_EQUAL (uhdm-cmp equal) |
| const_func_case_chain (u) | 43/41 | 33/31 | CMP_NOTEQUAL |
| typedef_packed_alias_elem_dyn_row_select (u) | 32/28 | 18/18 | CMP_NOTEQUAL |
| param_dyn_elem_select (u) | 49/39 | unchanged | CMP_NOTEQUAL |
| param_2d_unpacked_default_map (u) | 128/112 | unchanged | CMP_NOTEQUAL |
| ParamUnpacked2DDefault (s) | 79/67 (default); 93/75 (testflags) | unchanged | CMP_NOTEQUAL |
| struct_param_member_bit_select (u) | 151/137 | unchanged | CMP_NOTEQUAL |
| loopvar_param_struct_elem_guard (u) | 121/119 | unchanged | CMP_NOTEQUAL |

What is left of `all` on ff_reset_loop_named_pattern_cfg_index is objects
no walk reaches. The writer's collection drops them, and both comparators
read the pair equal.

| cause | law | rows it moves |
|---|---|---|
| a child output port typed `pkg::struct_t [N-1:0]` and driven by the child's own continuous assignment is written as a variable; golden writes a net | § childOutScopedPortStaysNet710 | ff_reset_loop_named_pattern_cfg_index (the whole row) |
| the replay of a function body stops at a select write whose right side holds a call | § storeCallValued710 | const_func_case_chain (43 to 36) |
| the replay stops at a compound select write `s[f] \|= e` | § compoundSelWriteGoesOn710 | const_func_case_chain |
| the replay stops at a select write of a callee local that the caller's stored local shadows | § shadowSelWriteValued710 | const_func_case_chain |
| a BIN-folded parameter and the continuous assignment reading it are written as two objects; golden writes one | § binParamContShares710 | grid cells (S, M, B); no row on its own |
| an elaborated port actual `cond ? a : b` with a constant condition is kept as an operation; golden writes the taken arm | § connTernConstArm710 | typedef_packed_alias_elem_dyn_row_select (32/28 to 18/18) |

## Chains, row by row

Both modes read the same.

### ff_reset_loop_named_pattern_cfg_index

1. The child's output `o`, typed `pkg::cfg_t [N-1:0]` and assigned by the
   child, is a variable in ours and a net in golden.
   Fixed by § childOutScopedPortStaysNet710.
2. Nothing is left: STRICT_EQUAL, and uhdm-cmp reads the pair equal.

### const_func_case_chain

1. The literal typespec stamps of the function replay stop early. This has
   four reasons:
   - a select write with a call on its right side;
   - a compound select write;
   - a shadowed callee local;
   - a local valued by a call.

   Fixed by the three replay laws.
2. Mid's `ICFG` override is a UINT constant, and the continuous assignment
   holds a copy of it. Golden writes the BIN form, shared with the
   assignment. Reproduced by `cases/OV/v01`, `v02` and `v04`.
   - Not taken: the override value is folded in the parent, and golden
     writes it through adjustSize in the child scope. The rule for the
     override path is not proven.
   - § binParamContShares710 covers the declaration's own fold, not an
     override.
3. The evaluator's typespec copies of `fmt_logic_t` and `ifmt_logic_t`:
   golden parents one copy at `CPK_FORMATS` and folds the ranges. Not taken
   (pass 695/701 ground).

### typedef_packed_alias_elem_dyn_row_select

1. The elaborated port actual `seed ? x : y` under a constant generate
   condition: golden writes the taken arm as a ref_obj with no actual.
   Fixed by § connTernConstArm710 (32/28 to 18/18).
2. The `$unit` typedef `LineT` (a named-dims listing). Golden writes ONE
   listing object, spanning 23:3 to 23:29, which is also bound by
   unpacked-array variables. Ours writes a clone at the first use's span
   (10:9) and a copy at 13:44.
   - The span rule was measured on `cases/UD` u02, u05, u10, u11 and u12:
     each module's first data declaration sets the start and end, and later
     unpacked declarations extend the end.
   - Not implemented: this is pass 695's residue.
3. The InsnPath element clones (9:9, with ranges 9:15 and constants 9:16 and
   9:19) are what remains of cause 2: the element binds the listing's clone.

### param_dyn_elem_select

1. The `typedef ut_e [0:NFMT-1] fmt_ut_t` listing: golden writes a
   packed_array_typespec, ours a logic_typespec.
2. The enum typespec copies under it.
3. The parents of operands that read it.

Pass 695/701 ground; not taken.

### ParamUnpacked2DDefault and param_2d_unpacked_default_map

1. `ret` should be a ref_var with an implicit net `ret` at 24:12.
2. `'{default:}` should be expanded to an array_expr.
3. `build_map()` should fold to a 64-bit BIN constant.
4. The `map_t` and `ent_t` typespec copies.

Not taken: each needs the unpacked-array replay that the base does not have.

### struct_param_member_bit_select

1. `CFG_FN = build(CFG)` is a struct parameter valued by a call, which is
   pass 706's ground. Golden keeps it as an operation.
2. The `cfg_t` copies.
3. The member select parents.

Not taken (overlaps 706).

### loopvar_param_struct_elem_guard

1. The import copy of `Info` should be the full pattern tree (pass 694's
   ground).
2. The `info_t` struct copies.
3. The guard's select parents.

Not taken.

## Laws

### § storeCallValued710 (R11U710_STORECALL_OFF), src/TaskFuncEmit.cpp

The rule: a select write `s[f] = e` in a function the replay runs stores a
value when `e` holds a call that the replay ran to a value. Every later
literal of the body is then stamped.

Why: evalFunc evaluates the right side with the callee folded, and
setValueInInstance writes the bit. The predicate is "every call under `e`
was run by nestedCalls and did not fail" (`ranOk710`).

Golden cases:
- `SW/s04`, `s05`, `s06`, `s11`, `s16`, `s17`: plain form;
- `SW/s04_ov2` and `s04_ov3`: override, two and three instances;
- `SW/s04_gf1`, `s04_gf2`, `s04_gf3`: generate-for of 1, 2 and 3
  iterations;
- `SW/s04_gi`: generate-if;
- `SW/r01_reduction`.

Pair: `SW/s06` (a select write of a call) against `SW/s12` (a whole store of
the same call, which the base already values).

### § compoundSelWriteGoesOn710 (R11U710_COMPOUNDSEL_OFF)

The rule: a compound select write `s[f] op= e` reads the local and goes on,
like a plain one.

Cases: `CS/s13`, `s15`, `s18`, `s13_ov2`, `s13_ov3`, `s13_gf2`, `s13_gf3`
and `s13_gi`.

Abstains where the local holds no value when it is read. Golden reads that
local as 0, where IEEE 1800-2017 6.8 gives x (residue
`tools/probe/r11u710repro/cases/CS/s14_unvalued`, golden 5'b00011).

### § shadowSelWriteValued710 (R11U710_SHADOWSELVAL_OFF)

The rule: a select write of a callee local whose name the caller has stored
writes into the caller's value (evalFunc's Frame shadow). The call
therefore does not fail, and the caller goes on.

Cases: `SH/h05`, `h05_ov2`, `h05_gf2`, `h05_gi` and `r02_reduction`.

Pair: `SH/h05` (the callee's `res` is shadowed by the caller's `res`; with
the law off, the cell reads CMP_FAIL) against `SH/h06` (the callee's local
is named `q`; equal with the law off).

Abstains where a bit of the local is never written. Golden starts from the
caller's bits, and the replay keeps no value. Residues: `SH/h07_unwritten_bit`
and `SH/h01_unwritten_bit` (golden folds h01 to 1).

### § binParamContShares710 (R11U710_BINCASHARE_OFF)

The rule: when paramFoldSelBin575 rewrites a parameter's fold to its BIN
form, the same scope's continuous assignment `assign y = P` holds THE
PARAMETER'S OWN constant object, parented by the assignment.

Why: adjustSize rewrites a BIN constant in place and clones only a UINT one
(Surelog CompileHelper.cpp:4600-4612; UhdmWriter.cpp:2276-2290).

Cases: `BS/s09` (plain), `BS/s04_ov1` (override), `BS/b03_wider` (a left
side wider than the parameter), and the generate-if and override cells under
`SW` and `CS`.

Pair: `BS/s09` (BIN fold, one object) against `BS/s03` (UINT fold, two
objects in golden).

Abstains:
- where two continuous assignments read the parameter
  (`BS/b01_two_readers`, the base's type difference kept);
- where the left side is narrower than the BIN width, since adjustSize
  truncates the shared object (`BS/b02_narrower`).

The value is not computed by this law: the shared object is the 575
constant, and its bits were compared with golden's in every S cell.

### § childOutScopedPortStaysNet710 (R11U710_CHILDOUTNET_OFF), src/ModuleEmit.cpp

The rule: a child's output port is a net in golden, as an input read in a
generate scope already is (genReadScopedPortStaysNet704), when all of the
following hold:
- it is declared without `var`;
- its type is written `pkg::struct_t [d]`;
- the struct passes the strict net scan;
- the child's own continuous assignment drives it.

Cases: `NT/n01`, `n04`, `n05`, `n06`, `n_in2`, `n_in3` and `n_ov`.

Pairs and abstentions:
- `NT/n01` against `NT/n02`: a name imported in the module header is a
  variable in golden;
- `NT/n07`: a `$unit` typedef is a variable;
- `NT/n08`: `output var` is a variable;
- `NT/n09`: a struct with a struct member is a variable (the strict scan);
- `NT/n03`: a port not driven by a continuous assignment of the child is a
  variable (the base already writes it).

Residues:
- `NT/n10_alias`: a package typedef OF the array;
- `NT/n11_pass_through`: a mid module that only passes the port on;
- `NT/n_gf1`, `n_gf2`, `n_gf3` and `n_gi_parent_gen`: the parent's
  generate-scope variable connected to the child stays a variable in ours.
  The child's own objects are equal there.

### § connTernConstArm710 (R11U710_CONNTERNARM_OFF), src/ModuleEmit.cpp

The rule: the elaborated actual of a port `cond ? a : b` whose condition is a
known constant in the instance is the taken arm, recursively through nested
conditionals.
- A name arm is a ref_obj named `<parent scope>.<name>` with no actual.
- An operation arm is written as an operation actual.

Cases:
- `TA/g01`, `g02`, `g07`: generate-for of 2;
- `TA/g03`: a nested conditional;
- `TA/g05`: a parameter condition;
- `TA/g09`: generate-if;
- `TA/g10`: three instances with overrides;
- `TA/g11`: generate-for of 3 with a part-select arm;
- `TA/g_gf1` and `g_gf2`: generate-for of 1 and 2;
- `TA/g_in2`: two instances.

Pair: `TA/g01` against `TA/g12` (a condition that is an input stays an
operation in golden). `TA/g06` has no conditional.

## Residue cases (tools/probe/r11u710repro/cases)

- `CS/s14_unvalued`
- `SH/h07_unwritten_bit`
- `SH/h01_unwritten_bit`
- `BS/b01_two_readers`
- `BS/b02_narrower`
- `NT/n10_alias`
- `NT/n11_pass_through`
- `NT/n_gf1_parent_gen`, `n_gf2_parent_gen`, `n_gf3_parent_gen`,
  `n_gi_parent_gen`
- `OV/v01`, `v02`, `v04`: the override's BIN form and its sharing.
- `UD/u02` to `u12`: the `$unit` named-dims listing object and its span.

## Checks

- `R11U710_OFF` gives the base's bytes on all 128 cell runs (64 cells × 2
  modes).
- `lcobjects.sh` over every grid in both modes raises no FLAG: no idnew, no
  new unreached object, and no golden object lost.

## Predicted movers (written before the gate)

- ff_reset_loop_named_pattern_cfg_index (uhdm2rtlil, default and testflags):
  to EQUAL.
- No other row is predicted. Any other row the gate reads as moved is read
  against this list in the final report.

## Gate (probe, surelog and uhdm2rtlil stages, final binary)

- probe: regressions=0, conversions=0, changes=0, only-fresh=57. The 57
  new cases all read EQUAL and strict-equal.
- surelog: regressions=0, conversions=0, changes=0.
- uhdm2rtlil: regressions=0, conversions=2, changes=0. The two conversions
  are ff_reset_loop_named_pattern_cfg_index, default and testflags, both
  CMP_NOTEQUAL to CMP_EQUAL. This is the prediction exactly.
- Exit status: 0.

## Content scan against the control sweep of 924304740

Outside this pass's own cases, 54 pairs moved:
- 6 are the target rows: ff_reset_loop_named_pattern_cfg_index,
  const_func_case_chain and typedef_packed_alias_elem_dyn_row_select, in
  both modes.
- The other 48 are path noise. The base binary was rerun on each row's own
  command line in this worktree:
  - The 36 ibex and prim rows of uhdm2rtlil, plus SimpleUVM, MiniAmiq,
    SeqDriver, ApbSlave and Scoreboard in surelog, read STRICT_EQUAL under
    `--canon-fullname 2`.
  - Tnoc (both modes) and probe r11u123canon t07 are byte-identical to the
    rerun.
