# v11u589repro: adversarial verification of pass 589

Verifier of r11u589 (§ progDefPortTyped589, § dirlessAtomPortTyped589).
Base dfc66df37 (the implementer's base 333ef1500 plus the CLAUSES gate
commit, no exporter change). Matrix slang v12.2, Surelog / UHDM v1.94.
Direction in every diff: LHS / `<` / golden = Surelog v1.94; RHS / `>` = ours.

## Verdict

| law | verdict | what was wrong | fix (switch) |
|---|---|---|---|
| § progDefPortTyped589 | ACCEPT-WITH-FIX | (1) a program port written with a `type T` declared WITHOUT its own `parameter` / `localparam` keyword (`program p #(type T = logic [3:0]) (input T a)`): golden's program does not know T (lists no parameter) and types the port with an `unsupported_typespec` `T` spanning the written type; the law added a vpiTypedef to T's DEFAULT logic_typespec (PQ/q16, q16b, q16c, q16e, q16f, q16h, q16l: an added object pointing elsewhere). `parameter type T` and `localparam type T` keep the default (r11u589 PT/t11, t31; PQ/q16p, q16j, q16k). (2) an uninstantiated program's keyword-typed port bound reading a package or `$unit` parameter (`logic [pk::L-1:0] a`): golden leaves the reference unbound, the law bound it to the parameter (PQ/q27, q27d, q27f); an instantiated program binds it (q27b, q27e) | (1) `R11V589_PROGTP_OFF`: in emitPorts' program-definition road, such a port's typespec is an unsupported_typespec named T at the header's data-type span; (2) `R11V589_PROGUNBOUND_OFF`: materializeDefNetTs clears the actuals of the references in the deferred port typespec's ranges when the program is a design top (never instantiated) |
| § dirlessAtomPortTyped589 | ACCEPT-WITH-FIX (restated) | the predicate "one of six integer-atom keywords, after some direction keyword" is a list and a position, not golden's rule. Golden v1.94 types EVERY directionless ANSI variable header: the implementer's own boundary pairs (DN/d06_int vs d01_logic, d05 vs d03, d09 vs d04) show golden typing BOTH sides (the `logic` / `reg` / `bit` side was already typed by older laws, § ansiGroupedVecPortDirected514); `real`, `string` (DN d21, d22), `shortreal`, `realtime`, `event`, anonymous `enum` / `struct` (DV h07-h09, h15, h16, k05, k06, k08, k09) and the first ports of a list (DN f05, f10, DV k10) are typed with the same typespec. The narrow law left 33 of the 46 cells where golden types such a port untyped | the law is restated as the general rule: with the law on, `ansiDirectionlessVarPort` no longer withholds the port's vpiTypedef (both port writers of src/ModuleEmit.cpp); the EmitHelpers.h helper `dirlessAtomPortTyped589` is gone. Same switch `R11U589_DIRLESSATOM_OFF` |

No cell was pristine-right and patched-wrong on the implementer's binary
(its own grid, 121 cells, and this grid): the two breaks of law 1 are added
objects golden lacks or has pointing elsewhere, in cells that were wrong
before. Law 2's narrowness is a shaped predicate, not a break.

The older laws law 1 takes over are two unnamed comment rules of
src/ModuleEmit.cpp (no § name, no switch): "A `program` DEF port is bare"
(the interface-port branch of emitPorts) and "neither does a def-view
PROGRAM port of any kind" (the ordinary-port gate). Both are what v1.92
wrote; with `R11U589_PROGPORTTS_OFF` they write it again (identity below).

## Reproduction

- My build of the implementer's patch is byte-identical to its frozen
  binary (same md5), so every number below compares the same code.
- The implementer's grid (121 cells) reproduces exactly: PT 27, DN 23,
  MT 29, IT 3, PC 1 cells STRICT_EQUAL; no pristine-right patched-wrong cell.
- On the verified binary: PT 27, DN 24 (d21_real converts), MT 29, IT 3,
  PC 1; every cell that differs from the implementer's binary moves toward
  golden (DN d21, d22, f05, f10: the typedef now golden's).

## Held-out grid (written from the construct's axes; `run.sh OUTDIR`)

Law 2 (DV, `module m (input logic [1:0] a, <header> b)` unless named):
- type form: `int unsigned`, `integer signed`, `byte unsigned` (h01-h03),
  typedef of int (h04), enum / struct typedef (h05, h06), `shortreal`,
  `realtime`, `event` (h07-h09), anonymous enum / struct (h15, h16),
  `var int`, `var` (h13, h14), type parameter (h28), package type (h29),
  `int signed b [1:0]` (h39);
- the port: unpacked dimension (h11), default value (h12, h34), two in a
  row (h17), followed / preceded by `logic` (h18, h19), continuation with
  defaults (h34), used in an assign (h35);
- what precedes: `output logic`, `output int`, `input int`, `ref`
  (slang rejects), `inout wire`, a bare `input` (h21, h22, h33, h40), an
  interface port (slang rejects), an explicit port `.x(a)` (h31), a
  directionless net header `wire w` (h36), nothing (k10, first port);
- where: interface header (h23), program header (h24, h37), nested module
  (h38), names other than a/b (h32);
- views: instantiated once / twice with different parameters (h25, h26,
  k06, k08, k09).

Law 1 (PQ, program definitions; `m*` the module twins):
- parameters in bounds, two instances with different values (q01),
  expression bound in a top program (q24), keyword-less value parameter
  (q16i), `parameter int W` in the header (q16d);
- where: nested in a module (q02), instantiated in a generate block (q03),
  uninstantiated beside an instantiated one (q04);
- port types: struct, enum, typedef (q05-q07), unpacked array (q08),
  string (q09), real / shortreal (q10), inout wire (q12), defaults (q14),
  package typedef / struct (q15, q29), implicit and signed implicit (q17),
  2-D packed (q19), `var` (q20), `wire signed` (q21), unpacked array of a
  packed struct (q22), a directionless `int` (q23), class (q25), `bit` and
  `byte` with two instances (q26);
- type parameters: keyword-less `type T` bare, vector, unpacked, two of
  them, after `parameter int W`, after a keyword-less one (q16, q16b,
  q16c, q16e-q16h, q16l) against `parameter type T` / `localparam type T`
  (q16p, q16j, q16k);
- bound references: package parameter uninstantiated / instantiated /
  through an import / two ports (q27, q27b, q27c, q27f), `$unit`
  parameter uninstantiated / instantiated (q27d, q27e), module twins (m27,
  m27b, m27g, m16);
- interface ports: modport + typed ports instantiated (q18), generic +
  modport + typed (q28).
Not run: a non-ANSI program header (Surelog v1.94 rejects port
declarations in a program body with a syntax error).

| grid | cells | golden shows the behaviour | law reproduces it | STRICT_EQUAL verified (pristine) |
|---|---|---|---|---|
| DV (law 2) | 41 | 33 typed directionless variable ports (h05, h06, h28, h29 are named types already typed; h13, h14 `var`: golden untyped; h04 typedef; h23 interface) | 33 | 23 (4) |
| DN (implementer's, law 2 as restated) | 41 | 13 variable headers (d05-d10, d21, d22, d24-d26, f05, f10) + 13 net headers | 13 of 13 variable headers; net headers abstain | 24 (15) |
| PQ (law 1) | 48 (44 programs, 4 module twins) | 44 program cells typed | 44 | 36 (4: the module twins) |

Coverage of law 2 as restated: 46 of the 46 cells where golden types a
directionless ANSI variable port (DV + DN); the named abstention is the net
header (13 DN cells, the `w` of h36). Of law 1: 33 of 34 implementer cells
(t33 abstains) and 44 of 44 held-out program cells.

## Residues (first difference after the laws; pristine has it too)

- the elaborated / definition net or variable of a directionless
  non-integral port: golden writes a `logic_net` (with the port's
  typespec) where ours writes `short_real_var`, `time_var`, `named_event`,
  `logic_var` for an anonymous enum (h07-h09, h15, k05, k08, k09; DN d22);
  the net order of a directionless port not first in its run (h18, h34,
  h35; DN f05, f10, d24, k10): the typedef agrees in every one.
- `var int b` / `var b` (h13, h14): golden types neither port, ours types
  both (before and after the law).
- h04 (a `$unit` typedef of int), h12 (an `int b = 5` default: ours adds a
  net declaration assignment), h31 (explicit port `.x(a)`), h36 (net header
  `wire w`): differences outside the law's port.
- a keyword-less program `type T`: golden lists no parameter, ours lists
  a `type_parameter` (q16, q16b, q16c, q16e-q16h, q16l); the port typedef
  agrees.
- q02: golden flattens a nested program into its module (no program
  object); the port typedef the law adds is the one golden's flattened
  port carries. q07: the elaborated program net of a `$unit` typedef
  re-parents the design typedef (as the implementer's t10). q28: the
  generic interface port of the elaborated program (cluster G). q29: the
  program net of a package-typedef port sets vpiNetType (as t09, t30).

## Switch-off identity (verified binary)

- `R11U589_OFF=1`, and both law switches together: byte-identical to the
  pristine binary on every probe case that holds `program` or a
  directionless integral / real / string / event / chandle port header
  (6494 cases, fence-filtered) and on the 210 cases of the two pass
  directories.
- `R11U589_PROGPORTTS_OFF=1` alone: identical to pristine on the 210 pass
  cases except the 45 module cells where law 2 fires.
- `R11V589_OFF=1` with `R11U589_DIRLESSATOM_OFF=1`: byte-identical to the
  implementer's binary with the same law switch on the 210 pass cases (the
  two fixes are fully under their switches).

## Clause table

`tools/probe/r11u589repro/CLAUSES` holds the verified table: the
implementer's law-1 lines, the two fixes' boundaries
(PQ/q16_typeparam vs PQ/q16p_prog_param_typeparam: the `parameter`
keyword; PQ/q27_localparam_bound vs PQ/q27b_prog_inst: the instance), law
2's one boundary (DN/d06_int vs DV/h13_var_int: the `var` keyword) and its
net-header abstention. The implementer's three integer-atom pairs and its
position and real/string abstentions are withdrawn (golden types both
sides).

## Gate (full five stages, verified binary)

    probe       regressions=0 conversions=126 changes=8 only-fresh=142 only-committed=0
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (DIVERGENT=17 EQUIVALENT=55 IDENTICAL=1474 SLANG_REJECT=103 STATUS_DIFF=8; not identical and not excused=0)
    svtests     regressions=0 conversions=1 changes=0

The movers are the implementer's, row for row: the same 126 probe
conversions and 8 CHANGE lines (NOT_EQUAL back to the STRICT_NOTEQUAL of
v1.92), Surelog InterfaceModPort, OneNetInterf, OneNetModPort, OneNetRange
(default and testflags), uhdm2rtlil ansi_port_no_direction (both modes),
sv-tests chapter-24/24.3--program.sv. The 142 fresh probe rows are the 82
cases of r11u589repro and the 60 of v11u589repro. The widened law 2 and
the two law-1 fixes move no committed row beyond those: they reach only
cells of the two pass grids. The run's exit status was 1 for one reason
only, `law index STALE` (this README was written after tests/LAWS.md was
regenerated); regenerated, `law_index.py --check` reads current and a
probe-stage rerun over the two pass directories exits 0.

## Landing check (master, land-change 1a)

Pairs rerun on golden v1.94, reading every port's typespec reference in
golden, in the base binary's output and in the landing binary's:

- PT/t04_logic_range against IT/i04_logic_range (the sources differ in
  the keyword `program` / `interface` alone): golden's program definition
  ports carry a reference to a logic_typespec, golden's interface
  definition ports carry none; the base wrote none in both, the landing
  binary writes golden's in the program and still none in the interface.
- DN/d06_int against DV/h13_var_int (the keyword `var` alone): golden
  types `int b` and leaves `var int b` untyped; the law types d06 as
  golden; h13 is typed by the base and by the landing binary alike (the
  named residue, not written by this pass).
- PQ/q16_typeparam against PQ/q16p_prog_param_typeparam (the keyword
  `parameter` alone): golden's reference points at an
  unsupported_typespec named T in the first and at the default's
  logic_typespec in the second; the landing binary writes both.
- PQ/q27_localparam_bound against PQ/q27b_prog_inst (the instance alone):
  golden's definition port is typed in both; the landing binary's too.

Held-out cells (cases/landing/, 35 cells written from two base cases with
one thing changed; not from the grids above). Axis for law 2: the FORM of
the directionless port's type where the verifier's grid varied the type
keyword (vectors with and without sign and dimensions, implicit types,
unpacked dimensions, anonymous packed struct and enum, a parameter in the
bound, three directionless ports in a row, what precedes, a child
instance). Axis for law 1: the program's ports and its instances (output
ports, a top program with an expression bound, unpacked arrays, several
names of one type, two programs, one program instantiated twice, a
header import, a directionless port in a program).

| | cells |
|---|---|
| slang rejects the source (a08 chandle, p08 anonymous enum port of a program) | 2 |
| base already equal, landing binary byte-identical (the vector, implicit and `bit` forms: older laws type them) | 13 |
| base not equal, landing binary STRICT_EQUAL | 16 |
| not equal before and after (a09 string, a15 anonymous based enum, a16 three in a row, a18 realtime) | 4 |

Read by what the laws add (dump lines the landing output has and the
base output lacks, against golden's count of the same line): in all 33
cells every added line is one golden has, and no line golden has is
removed. The four cells that stay not equal differ in the residues named
above (the net or variable kind of a non-integral port, the net order of
a directionless port not first in its run), which the base has too.
Cells right before and wrong after: 0.

Landing gate (main tree): exit 0, regressions=0 in the five stages, the
movers those of the verifier's gate. Against the control sweep, five
tests change bytes without changing status: Surelog AnsiPortNoDirection,
OneNetModPortGeneric, ProgramPortTypes and SVSwitch, uhdm2rtlil
program_as_top. Each was read by what the laws add: in
AnsiPortNoDirection, ProgramPortTypes and program_as_top every added
line is one golden has (line distance to golden 184 to 166, 206 to 134,
210 to 138). In OneNetModPortGeneric and SVSwitch a few added lines
exceed golden's count of the same text; read object by object, the
objects added are golden's at golden's place (the program definition's
generic interface port with its reference to the unsupported_typespec;
the modport and modport-array ports with their references, the one
array_typespec parented at the port), and the count is unbalanced by
older objects elsewhere that the base has too (the port nets of the
elaborated program, the residue named above). The downstream verdict of
ansi_port_no_direction reads IDENTICAL.
