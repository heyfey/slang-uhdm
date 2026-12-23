# Pass 693, verifier (v11u693repro)

Verifier of pass 693 (`§ castEnumCaCopy693`, implementer README
tools/probe/r11u693repro/README.md). Base 23ba85b55 (Surelog and UHDM
v1.96). The implementer's tree was verified in place; its binary is the
one the implementer froze (`final.bin`, never gated).

## Verdict

`§ castEnumCaCopy693`: **ACCEPT-WITH-FIX**.

One break found on a held-out cell and fixed (`§ castEnumBoundPkgRef693v`,
switch `R11V693_BOUNDPKGREF_OFF`, pass switch `R11V693_OFF`): an enum
whose range names a PACKAGE parameter (`logic [pk::WP-1:0]`, or `WP`
wildcard- or explicitly imported). Golden folds that reference to a
constant in the listing and in every copy; the base writes a reference;
the law's copy duplicated the base's reference and named it
`work@dut.st_t.pk::WP` / `work@dut.st_t.WP`, a name golden does not write
(idnew 1, ours-only 1 -> 2 in both modes, cases V va08, va09, va30). The
fix: a reference in a range bound is copied only when it names a
parameter the instance body declares (`Scope::find` gives a
ParameterSymbol); otherwise the law abstains for the whole cast and the
cell writes the base's objects (the three cells read the base's dump,
idnew 0).

## Reproduction (implementer's binary, both modes)

All 35 EC cells, the master's e01 to e04 and v11u535 tpc/b03: verdicts,
`gn`/`gp` and object counts as the implementer and the master report
(e01 STRICT_NOTEQUAL fullname -> STRICT_EQUAL in both modes; e02 golden's
objects missing 187 -> 134 default, 216 -> 158 elab; e03 124 -> 46,
144 -> 56; e04 98 -> 38 both). No FLAG (lcobjects) in any of these cells.
The target row on its own command lines (`--single-unit`, testflags
`--single-unit --nobuiltin`): STRICT_NOTEQUAL fullname -> STRICT_EQUAL in
both modes, golden-only keys 256 -> 96, ours-only 0 -> 0, idnew 0; also
STRICT_EQUAL under `--parent 1/2/3`. The 96 keys are 16 x (cont_assign
without a parent, its operation, the operation's ref_typespec, var_select
`we`, refs `s`, `i`): golden's clone of each assignment. Correction to
the implementer's report: by the UhdmListener walk (`unreach`) golden has
no unreached object at all; those clones are reached in golden through a
vpiParent edge (golden's copy hangs at the clone's ref_typespec), not
listed under any scope. The comparator reads the row equal in every
parent mode, so the copy's parent is judged equal.
typaram_enum_port_two_statetypes: golden-only 69 -> 43, ours-only 27 ->
27, idnew 0, both modes.

## Master's items

1. e02, per cast site (golden copies? the law?): L20 `x0 = m_e'(a)` yes /
   yes; L35 gen-for `xm = m_e'(a ^ 2'(g))` yes (per iteration) / yes; L21
   always_comb no / no (ec10); L17 net declaration no / no (ec17); L16
   variable initializer no / no (V va03); L24 port actual no / no (va02);
   L27 function return no / no (ec12); L38 `m_e'(M1)` (an enum constant
   operand) no / no (va01 against va06); L22 package enum yes / no (A,
   ec08, ec09); L23 `$unit` enum yes / no (A, va04, new); L8 interface's
   own enum in the interface yes / no (A, va05, new); L34 generate-block
   enum yes / no (A, ec16). Golden 6 `m_e` copies, ours 6 (trace: one per
   instance at L20, one per iteration at L35); the 134 / 158 missing
   objects are the four A gaps (`g_e` 4 copies, `i_e` 2, `u_e` 2, `p_e`
   2) and objects of other causes.
2. e04 line 7 (`nx[i] = (..) ? S0 : st_e'(..)`): no copy is made there
   (trace: six firings, all at line 6, one per iteration) and golden makes
   none there either (golden 6 `enum_typespec st_e ^ref_typespec`, ours 6).
   Both counts (`ref_typespec (work@top.d0.g[0])` 6 against 5, `cont_assign
   line:7:12` 39 against 45) sit entirely in uhdm-dump's
   `weaklyReferenced` tail: in the design part of the dump golden, the base
   and ours print 2 and 21 of them. The tail prints objects in allocation
   order and once each, so where the copy's parent chain is printed moves
   with allocation; the order-free distance falls 704 -> 314 and the
   object lists are clean.
3. e03, per site (one-site cells tools/probe/v11u693repro/cases/E03,
   three instances kept): s12 `alias_e'(a)`: golden copies the alias's
   enum AND a second `m_e` copy per instance; the law writes the first
   only (A, va23, s12; go 61 -> 36). s13 the cast in a struct pattern:
   golden 3 copies, ours 3 (deep, the base's three were shallow; go 31 ->
   6). s14 `T'(a)` (T a vector): no copy in golden, none written. s15
   `n_e'(a)` (N-sized): 3 / 3 (go 34 -> 6). s16 `arr[i] = m_e'(..)`: the
   base already writes golden's 6 copies; bytes unchanged. b03 (T's value
   a `$unit` enum): golden binds the listing enum; the law abstains, bytes
   = pristine.
4. The copy field by field: V va10 (two instances, `[WD-1:0]` with WD
   overridden: references `work@top.u0.st_t.WD`, `work@top.u1.st_t.WD`),
   va15 (two modules each with its own `st_t`, the second moved by an
   unpacked variable) and va35 (two instances, a subroutine formal moves
   the listing's whole span to 4:42): STRICT_EQUAL with `--parent 3` in
   both modes (base: STRICT_NOTEQUAL parent): names, values, sizes, spans
   of constants, base reference names, ranges, parents. The design-final
   step reads the span of the very listing object the copy was made from;
   a second module's same-named enum cannot hand it its span (va15, va36's
   m2 copy at 11:3 as golden). Where the BASE does not move the listing to
   the formal's span (another `st_t` exists: va36, va37), the copies read
   the base's span (5:3) where golden's read 4:42 / 7:42: one key above
   golden's and the base's count, named (A line); golden-only 29 -> 3,
   19 -> 3.
5. typaram_enum_port_two_statetypes: idnew 0, ours-only 27 -> 27, golden
   only 69 -> 43 both modes.
6. Switch-off identity: 77 cells (35 EC, e01-e04, b03, 37 V/E03 of mine)
   x 2 modes: `R11U693_OFF`, `R11U693_CASTENUMCOPY_OFF` = pristine 308/308
   byte-identical; `R11V693_OFF`, `R11V693_BOUNDPKGREF_OFF` = the
   implementer's binary 308/308. The fix changes no implementer cell
   (bytes identical on all 40 implementer and master cells).
7. Gate: below.

## Held-out grid (tools/probe/v11u693repro, tests/probe/v11u693repro)

Template differs from the implementer's in every name (`st_t`, `IDLE`,
`in`/`out`, `WD`), default enum values, mostly a literal range. Axes:
the operand's form (port, enum constant, cast of a cast, `+ 'd1`), the
cast's place (CA, variable initializer, port actual, net declaration
target, output port target, struct member target, concatenation target,
delayed CA), the enum's scope (module, `$unit`, interface, alias
typedef), the base (`logic [1:0]`, signed, sized-constant bounds, `A+B`
bound, a localparam chain, a module port parameter over two instances, a
package parameter qualified / wildcard / explicit import, `int`, `byte`),
generate (if inside for, nested for, for over two instances, a scope-local
target over an operation), several modules with a same-named enum, a
subroutine formal of the type, a package enum of the same name.

| | default | elab |
|---|---|---|
| cells | 36 | 36 |
| golden writes a copy the base lacks | 30 | 30 |
| of these the law reproduces (copy count = golden's) | 22 | 22 |
| not reproduced (A lines) | va04, va05, va08, va09, va30, va11, va12, va23 (1 of 2) | same |
| converted to STRICT_EQUAL | va10, va22, va27, va31 | va10, va21, va22, va31 |
| FLAG after the fix | va29, va36, va37 (the base-span residue, named) | same |
| `--parent 3` worse than the base | 0 | - |

Boundaries golden shows on held-out minimal pairs, all met by the law:
va06 (`st_t'(in)`) against va01 (`st_t'(RUN)`): a cast of an enum constant
gets no copy (Surelog folds it); va06 against va03 / va02: a variable
initializer and a port actual get none; va32: a scope-local whole-name
target over an operation in a generate-for gets none.

Grid invariants left: every cast's operand is unsized-free 2-state
logic of the enum's width or a constant; no cell casts inside a class or
a program; one file per cell.

## The implementer's clauses: the general rule behind each

The clauses of r11u693repro/CLAUSES describe one rule of golden: Surelog
writes an instance's continuous assignment by re-cloning it when the
right side is the cast itself, or when the target is a whole name (the
clone recompiles the cast's enum in the instance: the per-cast copy);
a select target over an operation keeps the definition's assignment and
its listing enum; a procedural statement, a net or variable declaration's
initializer and a port actual are not continuous assignments and are
never re-cloned. Module and generate clauses are that rule at two places
(ec01/ec18/ec26 at module level, ec02/ec28/ec27/ec36 in generate scopes);
ec30 (module level, select target, right side the cast) is the one place
the law does not reach (A). The base clause (ec01 / ec24) and the final
span clause (ec03 / ec29) are fields of the copy, not boundaries of where
it is made.

## Residues (ranked by objects)

1. A gaps where golden copies: package enum (ec08/ec09), generate-block
   enum (ec16), `$unit` enum (va04), interface enum (va05), `int`/`byte`
   base (va11/va12), the alias's second copy (va23, E03 s12), a package
   parameter in the range (va08/va09/va30, the base's own reference),
   module-level select target (ec30), `$clog2` bound (ec37).
2. The base's listing span not moved to a formal's span when another type
   of the same name exists (va36, va37, va29): the copies inherit it.
3. Target row: 96 golden-only keys, golden's parentless clones.

## Predicted movers of the gate (written before it ran)

- probe: CONVERSION r11u184repro/cases/T/t06_header_param_width
  (STRICT_NOTEQUAL fullname -> EQUAL); only-fresh: the 30 r11u693repro
  cases and the 26 v11u693repro cases, all EQUAL; no other change.
- surelog: none.
- uhdm2rtlil: CONVERSION enum_array_unpacked_elem_write default and
  testflags; typaram_enum_port_two_statetypes content only.
- svtests: no verdict mover.

## Gate (the verified binary; the first gate of the pass's final code)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=56 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

    CONVERSION r11u184repro/cases/T/t06_header_param_width STRICT_NOTEQUAL differ:fullname(1) -> EQUAL
    CONVERSION enum_array_unpacked_elem_write default STRICT_NOTEQUAL differ:fullname(16) -> CMP_EQUAL
    CONVERSION enum_array_unpacked_elem_write testflags STRICT_NOTEQUAL differ:fullname(16) -> CMP_EQUAL

The movers are the prediction, row for row; the 56 only-fresh cases
(30 r11u693repro, 26 v11u693repro) read EQUAL. r11u299 ME e03 / e06 (the
first gate's regressions) stay EQUAL; v11u535 tpc/b03 (the first scan's
leak) is byte-identical to the base binary's database.

## Content scan (against the control sweep of 23ba85b55)

56841 pairs differ in bytes; 56557 STRICT_EQUAL, 4 RAW_STRICT_EQUAL,
56 ONLY_SWEEP (the new cases), 199 NOT_EQUAL, 25 STRICT_NOTEQUAL.

- Suite rows (45: SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave,
  every ibex row, prim_lfsr_perm, both modes): the base binary rerun in
  this worktree on each row's own command line reads the gate's database
  STRICT_EQUAL under `--canon-fullname 2`, 45 of 45: the control differs by
  its checkout path, not by this pass.
- svtests (156 NOT_EQUAL, UVM and chapter-18 constraint rows): a spread
  sample of 12 rerun the same way, 12 of 12 STRICT_EQUAL.
- Moved by the law: enum_array_unpacked_elem_write (the conversion) and
  typaram_enum_port_two_statetypes (both modes, still STRICT_NOTEQUAL
  fullname; golden-only 69 -> 43, ours-only 27 -> 27, idnew 0): the one
  uhdm2rtlil row whose bytes moved while it stays not equal.
- Probe (19 cells): all nearer golden or equal in both modes, no FLAG:
  t06 converts; r11u184 t05 / t07 / t11, r11u260 e10, r11u299 e03 / e06 /
  e07, r11u301 c27, r11u32 k9b, r11u493 e07, r11u633 a06, r11u678 t12,
  v11u301 vi15, v11u304 vc07, v11u665 v06, v11u685 ca_port_enum_2 / _3
  stay STRICT_EQUAL with golden-only keys falling (for example 9 -> 0,
  17 -> 0, 25 -> 0, k9b 93 -> 85); v11u299 ve07 stays STRICT_NOTEQUAL line
  (golden-only 11 -> 2).

## Slips

- One shell call of mine held `rm -f /dev/null` (a typing slip inside a
  compound command, silenced); it failed for want of permission and
  /dev/null is intact. No other removal was made.
- The README's gate and scan sections were written after the gate ran
  (the prediction above was written before it).

## Landing check (master, land-change 1a)

The verified patch on the head that holds pass 692, built in the
main tree, against the binary of that head. Four held-out cells
(`landing/`), the clause pair and two of the verifier's cells (va08,
va10), default and `-elabuhdm`: every run exits 0, no object neither
golden nor the base has, no key of golden lost, no key above golden's
and the base's count. Order-free distance of the dumps to golden
(base to patched; golden's objects missing, base to patched),
default / elaborated:

| cell | default | elaborated |
|---|---|---|
| e01 a parameter-sized enum, a bit-based and a baseless enum; casts in a conditional and a concatenation; three instances | 1105 to 252 (187 to 0), STRICT_EQUAL | 1329 to 252 (216 to 0), STRICT_EQUAL |
| e02 the cast in a continuous assignment, a process, initializers, a port actual, a function; package, `$unit`, interface and generate-block enums; two instances | 1230 to 882 (187 to 134) | 1483 to 1102 (216 to 158) |
| e03 an alias typedef, a struct pattern, a type parameter, a parameter-sized enum, array elements; three instances | 751 to 298 (124 to 46) | 925 to 396 (144 to 56) |
| e04 an unpacked array of enums written in a generate-for of four and of two, a cast nested in a conditional | 616 to 208 (98 to 38) | 704 to 314 (98 to 38) |

The clause pair reads as the law states (ec01 converts, ec10 keeps
the base's bytes); va10 converts; va08 (a package parameter in the
range) keeps the base's distance.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil enum_array_unpacked_elem_write converts
(default and testflags, STRICT_NOTEQUAL fullname to equal); the probe
case r11u184repro T/t06_header_param_width converts; 56 new probe
cases, all EQUAL; the Surelog suite, sv-tests and the downstream
stage: no mover. Content scan against the sweep of the previous
head: the converted row, typaram_enum_port_two_statetypes (both
modes, toward golden, still open) and 19 older probe cases with a
cast to a module's enum in a continuous assignment (equal before and
after, or nearer); every other database is identical.
