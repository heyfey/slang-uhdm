# Pass 646, verifier (v11u646repro)

Base 55bd3d0be (`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`),
the implementer's patch (written on 553e908d0) applied with `git apply -3`
(one append conflict in src/law/LawState.h, every section kept). Pins slang
v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4.
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Verdict per law

| law | verdict |
|---|---|
| § typedParamRetLitSize646 | ACCEPT |
| § seqCompoundRetKind646 | ACCEPT |
| § callIntParamRead646 | ACCEPT |
| § pkgEnumArrayTdAgg646 | ACCEPT-WITH-FIX (abstentions § enumArrPkgUseAbstain646v, § enumArrAliasTdAbstain646v; fixes § pkgEnumArrayParamShare646v, § pkgEnumArrayElabRhsTs646v) |
| § pkgAggArrMemberListing646 | ACCEPT |

## Reproduction

- s:CompoundAssignRhsAlias default and testflags: CMP_NOTEQUAL to CMP_EQUAL
  (filtered surelog stage, regressions=0); the uhdm2rtlil target rows stay
  open, regressions=0.
- The implementer's grid, 71 cells, both modes: golden differs from the base
  on 59; 35 STRICT_EQUAL on the patched binary; the 12 equal on the base stay
  equal; every case under tests/probe/r11u646repro STRICT_EQUAL. Reproduced.
- One implementer cell held reached objects neither golden nor the base had
  reached: EA/ea03_enum_param, both modes (the definition parameter bound the
  bare clone `logic_typespec arr_t`, the base `p::arr_t`, golden the
  packed_array listing `p::arr_t`). The same in the two open rows the law
  moves: s:PackedEnumArrayPattern (Def, Idx, Pos, Desc) and
  u:param_dyn_elem_select (UT). Fixed (below).

## Attack grid (held out; generator in the verifier's scratch, cases kept below)

237 cells x 2 modes (R 66, S 46, C 47, E 76 + 9 E2/E3/E4, M 3), axes:

- R (typedParamRetLitSize646): parameter type (byte shortint longint integer
  `bit [3:0]` `bit signed [11:0]` `int unsigned` `logic [15:0]` `reg [5:0]`
  `logic signed [7:0]`, enum, struct, typedef of logic, typedef of int);
  return type (byte shortint longint integer `bit [7:0]` `int unsigned` reg
  logic signed, a typedef of int); literal form (`'d2 'h2 'b10 '0 '1 -2 70000
  2.0 8'h2 'sd2`); return through the function name, `return 2`, two returns
  (either taken), argument returned, local to local, declaration initializer,
  overwrite, store under `if`, under `for`, `b = b + 0`, `b++`; parameter vs
  localparam, typed + untyped, two parameters of equal and unequal width,
  parameter + continuous assignment / process / `assign y = P`; two modules,
  package function from two modules, a module instantiated twice with
  overrides, an overridden parameter, a port default; `$unit`, generate block,
  class static, interface, static function, nested call, range bound.
- S (seqCompoundRetKind646): every compound operator (`+= -= *= /= %= &= |=
  ^= <<= >>= <<<= >>>=`), `++ --` prefix and postfix, two stores in a row in
  seven orders, a store to another variable, `/= 0`, negative result; untyped
  parameter, function-name result, the returned variable not the stored one,
  operand an argument / a parameter / a literal, a loop, unsigned / logic
  variable, byte and logic return, continuous assignment, a sum over the
  parameter, package function, package parameter, shortint and logic
  parameter, an unused argument, a begin block.
- C (callIntParamRead646): every binary operator, unary minus / `!` / `~`,
  conditional, concatenation, `P + P`, `P + Q` and `Q + P` with Q an UINT
  fold, literal first, chains and parentheses, sized and based literal; the
  reader a localparam (typed, untyped), a process, generate if / for, a port
  actual, an override, a range bound, a case item; byte / logic / unsigned /
  untyped parameter, an argument call, a plain parameter, two instances, a
  generate-scope parameter, an interface, a package function, value 0, a
  system call, a cast read.
- E (pkgEnumArrayTdAgg646 / pkgAggArrMemberListing646): enum without base,
  with bit base, of another package by wildcard and item import, a typedef
  of the enum, a union element, two typedefs over one enum, an array of the
  array, an alias of the array, a parameter bound, one element; the use a
  package variable, net, parameter, function argument / return / local, a
  module variable by import, a cast, `$bits`, a module function argument, two
  ports, a child port, an interface variable, a class member, a module
  typedef; members: union, two members, two structs, nested, unpacked struct,
  anonymous struct variable, other members around, struct variable and
  parameter of the struct, struct-element array, descending, used in a
  module, a module struct, qualified in its own package, imported into
  another package, a packed union in another package qualified, a parameter
  bound; a parameter of the typedef read by a constant and by a variable
  select, with an operation bound, through a bare import.
- M: a 643-style cell (`$bits` of a struct in the call's argument, the typed
  parameter a range bound and a child's override).

Every cell judged by object identity (all objects, reached and unreached,
golden / base / patched: `objwalk` + key counts) and against the base.

## What broke and the fixes

1. **Package-scope uses of an enum-array typedef** (E pkg_var, pkg_fn_arg,
   pkg_fn_ret, second_pkg_var, second_pkg_use, m_import_other,
   m_unpacked_struct, m_anon_struct_var; both modes). The law routes the
   enum-element array through emitPackage's struct/union arm, and that arm
   writes, for a package-scope use, a fresh unnamed packed_array tree with
   unlocated ranges where golden has `unsupported_typespec (arr_t)` (the
   definition view) or a packed_array import clone. The base's struct-element
   twins (E s_pkg_var & co.) show the same objects: the arm's own residue,
   which the law extended to enum elements (5 to 15 new objects a cell;
   pkg_fn_ret also left two unreached objects, `packed_array_var` and
   `ref_var` under the function). Fix § enumArrPkgUseAbstain646v
   (R11V646_PKGUSE_OFF, ParamEmit): the law abstains for a typedef any
   package names outside a packed struct/union typedef member of its own
   package or written qualified in another package (the member law's ground,
   ea20/ea21/ea25 and the new m_packed_union_other_qual convert). Base bytes
   in those cells.
2. **An alias of the array** (`typedef arr_t arr2_t`, E alias_of_arr): the
   law fired on arr2_t and wrote its ranges unlocated (golden: located at
   arr_t's). § enumArrAliasTdAbstain646v (R11V646_ALIASTD_OFF): abstains.
3. **The definition parameter of a qualified typedef** (EA ea03 and the two
   open rows): the base's r11u111 share reads the package listing only when
   it is a logic_typespec; with the law's packed_array listing it fell through
   to the bare clone `arr_t`. § pkgEnumArrayParamShare646v
   (R11V646_PARAMSHARE_OFF): the share accepts the law's listing; golden's
   definition parameter binds exactly that listing (one packed_array
   `p::arr_t` in the default-mode golden of ea03).
4. **The elaborated Rhs of a parameter read by a variable select**
   (E param_lp_ports, u:param_dyn_elem_select `UT[sel]`): the definition-share
   reader (f1DefBare111) handed the bare clone to the folded Rhs.
   § pkgEnumArrayElabRhsTs646v (R11V646_ELABRHS_OFF): no bare-clone record when
   the shared listing is the law's packed_array; the Rhs keeps the
   elaborated `p::arr_t` copy, the base's object.

After the fixes no cell holds an object (kind, name, line, parent kind)
beyond both golden and the base, reached or unreached, in either mode, with
one exception that is a location, not an object: E mod_fn_arg (a module
function argument of type `p::arr_t`) reads STRICT_NOTEQUAL `line`, golden's
listing being located at the argument's type (6:30, a Surelog quirk the
base's struct-element twin shows the same way); the count of listings is
golden's.

## Coverage (held-out grid, both modes)

- typedParamRetLitSize646 / seqCompoundRetKind646 / callIntParamRead646:
  103 R/S/C cells converted to STRICT_EQUAL in both modes (with the E cells
  below, 138 of the 237 attack cells per mode are STRICT_EQUAL against 46 on
  the base). No break.
- Gaps (golden does the same just outside a clause, kept as residues):
  RL a `'0` literal (golden resizes it: R lit_fill0), based literals
  (lit_d_based: the kind differs on the base already), a package function
  called from two modules of different widths (golden: 16, the last
  elaborated; pkgfn_two_mods); SQ `++`/`--` (golden INT: S postinc), a loop
  (sub_loop), `|=` & co. (the value, S or); CI the reader `*` (golden INT:
  C op_mul), an override actual (C override), a range bound (C range_bound).
- pkgEnumArrayTdAgg646 + member law: 36 E cells converted in both modes
  (enum without base, bit base, imported element, every module use, members
  in packed structs/unions); the abstentions above keep the base bytes.

## Switch-off identity

`R11U646_OFF=1` (the verifier's fixOn(646) guards included): 572 of 572
runs (286 cells x 2 modes, two cells slang rejects) byte-identical to the
pristine binary. Per switch (each alone): R11U646_RETLITSIZE_OFF returns every
R/RL cell to the pristine bytes (180 runs); R11U646_SEQCOMPOUND_OFF every SQ/S
cell where no other law of the pass fires; R11U646_CALLINTREAD_OFF every C
cell (90) and 22 of 28 CI runs (the 6 others carry the RL law);
R11U646_PKGENUMARR_OFF every enum E/EA cell (the struct-element cells carry
the member law alone).

## Cases

tests/probe/v11u646repro/cases (STRICT_EQUAL on the verified binary, both
modes): R 15, S 9, C 7, E 11. Residues under tools/probe/v11u646repro/cases
(E 16 with the struct twin s_pkg_var and param_bare_import, R 3, S 3, C 3).

## Predicted movers (written before the gate)

- surelog: CompoundAssignRhsAlias default / testflags CMP_NOTEQUAL ->
  CMP_EQUAL; no other row.
- probe: the fresh rows of r11u646repro (47) and v11u646repro (42), all
  EQUAL; no other change.
- uhdm2rtlil, svtests: no verdict mover. Content moved, verdict open:
  PackedEnumArrayPattern (d/t), param_dyn_elem_select, enum_funcsized_
  member_replication, default_pattern_enum_elem_rows (d/t); any sv-tests
  row with a typed parameter folded from a function returning a body
  literal or a compound store.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests; exit 0)

- probe: regressions=0 conversions=0 changes=0 only-fresh=89 (the 47 cases of
  r11u646repro and the 42 of v11u646repro, all EQUAL).
- surelog: regressions=0 conversions=2: CompoundAssignRhsAlias default and
  testflags CMP_NOTEQUAL -> CMP_EQUAL (predicted).
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.
- Not run: downstream (the master's landing gate).

Movers = prediction.

## Content scan (against the control sweep of 55bd3d0be)

51579 pairs differ in bytes; 51275 STRICT_EQUAL, 89 ONLY_SWEEP (the fresh
probe cases), 4 RAW_STRICT_EQUAL (Tnoc d/t and one probe case: the raw walk),
2 STRICT_NOTEQUAL (ApbSlave d/t, the known column noise), 209 NOT_EQUAL.

- The pass's rows: CompoundAssignRhsAlias d/t (the conversion);
  PackedEnumArrayPattern, param_dyn_elem_select,
  enum_funcsized_member_replication, default_pattern_enum_elem_rows (d/t):
  open rows the pass moves, read against golden by every object (reached
  and unreached): no object beyond golden and the base, no golden object
  lost, unreached objects equal or fewer (PackedEnumArrayPattern 25/74,
  param_dyn_elem_select 11 -> 11, enum_funcsized 9 -> 5,
  default_pattern 31 -> 29), dump lines vs golden 1296 -> 1218 / 1626 ->
  1548, 508 -> 476 / 458 -> 426, 556 -> 472 / 506 -> 422, 2577 -> 2515 /
  2527 -> 2465 (dump lines include the checkout path of the control).
- Path noise: every other listed row is a row whose database embeds the
  checkout path (UVM rows SimpleUVM, MiniAmiq, SeqDriver, Scoreboard d/t;
  ibex_* and prim_lfsr_perm d/t; ApbSlave; 156 sv-tests UVM rows). The
  pristine binary rerun in this worktree on each row's own command line
  reads STRICT_EQUAL (`--canon-fullname 2`) to the gate's database on all 46
  suite rows and on a spread sample of 20 sv-tests rows (every 8th); Tnoc is
  past the comparator's re-expanded walk and read RAW_STRICT_EQUAL by the
  scan itself.
- uhdm2rtlil rows whose bytes moved while their verdict stays not equal (a
  downstream verdict can move only there): param_dyn_elem_select,
  enum_funcsized_member_replication, default_pattern_enum_elem_rows.

## Landing check (master, land-change 1a)

The patch was verified on 55bd3d0be and lands on the head after pass 647
(src/ParamEmit.cpp, src/ExprEmit.cpp and src/law/LawState.h are written
by both; it applied without a conflict; the landing binary is built on
that head).

Held-out grid on what the verifier's 237 cells left unvaried: the FORM
of the function and of the design around a call (its cells vary types,
literals, operators and readers on one function shape) and the enum and
the array of the typedef. 26 cells, both modes, on the landing binary
against the base's, read by the list of all objects and `idnew.py`; the
cells are under `landing/`.

- The function (h01 to h05, h13): non-ANSI arguments with the result
  through the function name, declared after the parameter, the literal
  in a nested block, two unused arguments, a case statement before the
  return, a call with an argument.
- The design (h06 to h08, h14, h15): two functions and two parameters,
  the module instantiated twice, a package function called by a
  port-list parameter, an unpacked array parameter of two calls, the
  call as a range bound.
- Two laws in one cell (h09 to h12): the literal return read by a sum,
  the compound store read by a sum, a chain of localparams over the
  call, the sum of two call parameters.
- The enum and the array (e01 to e04, e07, e08, e10): explicit values, a
  name range, a range not from zero, two packages with the same names,
  the enum written inline in the array typedef, a package parameter of
  the element enum, an int base.
- The uses (e05, e06, e09, e11): the struct with the member as a port
  type, the typedef in two modules, the struct as the element of an
  array typedef, a module function returning the typedef (Surelog dies
  of a segmentation fault: no golden).

What the grid read:

- No cell is further from golden than the base: in all 50 readings with
  a golden the count of objects beyond golden and of golden's objects
  missing falls or stays; `idnew.py` prints nothing in 48.
- 19 cells reach STRICT_EQUAL in both modes: h01 to h06, h09 to h13,
  e01 to e06, e08, e10.
- h07 reads STRICT_NOTEQUAL `line` and h08 CMP_FAIL, both nearer by two
  dump lines: the law's literal is right and the base's other
  difference stays (the module twice; a port-list parameter).
- e07, h14 and h15 keep the base's bytes and are not equal before and
  after (an inline enum is not a typedef name: the law's ground ends
  there; an unpacked array parameter; a call that no parameter folds).
- e09, both modes: not equal before and after, nearer (golden's missing
  objects 49 to 13, objects beyond golden 9 to 4), and `idnew.py` prints
  three keys: the packed_array_typespec the law writes where the base
  wrote a logic_typespec, with its range and two references, named
  `p::arr_t` where golden names its copy `arr_t`. Named residue: under a
  struct that is itself the element of an array typedef golden's copy of
  the member's listing carries the bare name and a copy of the enum.
- Parents (`--parent 3`): the function cells are equal with parents
  (h01). In the enum cells that convert (e01, z1, ea20) two parent
  fields differ: golden's listing references a COPY of the enum
  typespec (nine objects: the enum, its three constants, its base
  typespec with range and bounds, a reference) parented at the
  reference; ours binds the package's enum itself, whose parent is the
  package. The walk reads the two equal; the file lacks golden's nine
  objects (the base lacks twenty). A plain package enum without the
  array typedef (`landing/Q_q1_plain_package_enum`) is equal with
  parents before and after. Named residue for the round on parents.

Clause pairs rerun on the landing binary, both modes: the first pair of
each law (14 cells; sources diffed). Two pairs varied more than their
property: ea01 / ea05 (the element and the module's port) and
param_lp_ports / ea03 (the ports and a second read). Written clean
(`landing/Z_z1_enum_element` against `Z_z2_logic_vector_element`;
`W_w1_variable_select` against `W_w2_constant_select`): golden differs
across both (45 objects; 10 and 12); z1 converts and z2 is equal before
and after; w1 and w2 are open before and after, each nearer by the same
objects (the parameter typed by the typedef: the verifier's residue).
The other pairs differ in their property alone and golden differs
across each (sq_sub / sq_add and ci01 / ci02 in the kind of the folded
constant alone, INT against UINT, read in the dump; rl01 / rl02 in four
objects); the side the clause names converts and the control is equal
before and after (rl02, sq_add, ci02) or keeps the base's bytes (ea23,
m_unpacked_struct).

### The landing gate

Full gate on the landing binary at the head after pass 647: exit 0,
`regressions=0` on all five stages. Surelog suite 2 conversions
(CompoundAssignRhsAlias, default and testflags, to CMP_EQUAL); downstream
default_pattern_enum_elem_rows from STATUS_DIFF to EQUIVALENT and
enum_funcsized_member_replication from DIVERGENT to IDENTICAL; probe 89
new cases, all EQUAL; uhdm2rtlil and sv-tests no verdict moved. Content
scan against the control sweep: the two converted rows, the new cases
and four open tests in both modes, each read against golden by the list
of all objects (objects beyond golden, golden's objects missing, before
to after; `idnew.py` prints nothing in any):

| row | beyond golden | golden's missing |
|---|---|---|
| PackedEnumArrayPattern, default | 33 to 29 | 160 to 138 |
| PackedEnumArrayPattern, testflags | 82 to 78 | 160 to 138 |
| default_pattern_enum_elem_rows, both | 63 to 44 | 329 to 320 |
| enum_funcsized_member_replication, both | 31 to 13 | 36 to 21 |
| param_dyn_elem_select, both | 19 to 17 | 54 to 43 |

Byte comparison: Surelog suite 4 of 1252, uhdm2rtlil 6 of 3182 (the rows
above), downstream 4 of 1595: the three uhdm2rtlil tests above and
ibex_lockstep, a test slang rejects in the golden stages and accepts in
the downstream flow (IDENTICAL before and after). Its one difference is
the literal `1` of `prim_util_pkg::vbits`, `return (value == 1) ? 1 :
$clog2(value)`, from size 64 to 32 in one view: § typedParamRetLitSize646
on `localparam int unsigned LockstepOffsetW = vbits(LockstepOffset)`
with the parameter at 1, the literal arm taken. Read on golden with the
minimal pair `landing/T_t2_taken_arm_typed` (golden sizes 32 and 64, the
base 64 and 64, patched 32 and 64) against `T_t1_untaken_arm_typed`
(golden 64 and 64, the law does not act): the law's rule, golden's form.
