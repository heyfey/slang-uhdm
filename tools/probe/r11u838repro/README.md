# Pass 838 (implementer): the nested tests of uhdm2rtlil that are still open

Base: 00f287ae08 (every pass up to 836 as verified, the nested corpora in
the gate). Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3;
RHS, `+`, `>` = ours. No independent verifier ran on this pass yet (the
campaign's verifier follows).

## Step 0: the rows on the base (written before any source edit)

Each of the 18 tests was run with the base binary (the build of
00f287ae08) on the `slang:` line of its `cmds.txt` in the control sweep,
from the test's directory, in both modes (default; testflags =
`--nobuiltin`), against the cached golden; chain uhdm-cmp, then the strict
comparator. Keys: `idlist23` without the place, golden-only / ours-only as
set differences. Every run exits 0; both modes read the same verdict and
the same key distance.

| row | verdict | golden-only / ours-only keys | first difference, reduced |
|---|---|---|---|
| sv_elab_issues/issue_191 (r35) | CMP_NOTEQUAL | 9 / 8 | `virtual class C #(parameter type T)` with `static function f`, called `C#(logic)::f(0)`: golden lists the class_defn and keeps the func_call bound to the function; ours lists no class and folds the call to its value (K/k01) |
| sv_elab_issues/issue_289 | CMP_NOTEQUAL | 9 / 8 | the same (K/k01) |
| slang_issues/issue_2017 | CMP_NOTEQUAL | 3 / 3 | `input enum {A} p3`: golden an enum_var of the instance, ours a logic_net (E/e01) |
| yosys_issues/issue_3960 | CMP_NOTEQUAL | 4 / 0 | a generate region holding only `$info(...)`: golden keeps the gen_region and the elaboration task as a sys_task_call of the module (G/g01; G/g02 without the region) |
| yosys_issues/issue_2212 | CMP_NOTEQUAL | 41 / 0 | a module that instantiates itself (`assert_always checker_inst` inside `assert_always`) and reads undeclared names: golden elaborates one level more |
| sv_elab_issues/issue_67 | CMP_NOTEQUAL | 36 / 0 | explicit ANSI ports `output .p1(r[3:0])`: golden lists nets and ports p1, p2 in the instance |
| slang_issues/issue_1121 | CMP_NOTEQUAL | 5 / 7 | `struct {logic x; logic z;} k [1:0];`: golden an array_net of a struct_net, ours an array_var (S/s01) |
| sv_elab_issues/issue_240 (h0) | CMP_NOTEQUAL | 2 / 1 | `gen[0].mem[addr] <=` from outside the generate block: the hier_path's spans and the bit_select's name; the attribute of the gen-scope array |
| slang_issues/issue_1152 | CMP_NOTEQUAL | 16 / 12 | an interface-array port `bus iface [3:2]` connected to `bus iface[1:0]()`: golden one interface_array, ours one interface_inst per element |
| yosys_issues/issue_3618 | CMP_NOTEQUAL | 1 / 8 | `to_int(narrow(X))` of two user functions: golden keeps the func_call with the return typespec, ours folds it to a constant |
| yosys_issues/issue_6365 | CMP_NOTEQUAL | 13 / 10 | `function f(input [1:0] k, input inv)`: golden gives `inv` the typespec of `k` (F/f01, a Surelog defect: IEEE 1800-2017 13.3, below); then typespec order |
| sv_tests/localparam_logic | CMP_NOTEQUAL | 4 / 1 | `localparam [10:0] p = 1 << 5; assign o = p;`: the fold's typespec, golden the loc-less logic_typespec [10:0], ours an int_typespec spanning the declaration (L/l01) |
| yosys_issues/issue_4413 | CMP_NOTEQUAL | 4 / 0 | `localparam [7:0] A = 8'hA0; assign o = $unsigned(A + b);`: the param_assign's constant, golden the loc-less logic clone, ours the parameter's int_typespec (L/l20) |
| yosys_issues/issue_604 | CMP_NOTEQUAL | 0 / 0 | an overridden parameter `.LUT_MASK(4'b0110)` read by a select: golden keeps the BIN value at size 4, ours INT:6 |
| sv_elab_issues/issue_38 | CMP_NOTEQUAL | 0 / 0 | a range bound from `localparam integer N = ... $clog2(...)-1`: golden INT:0, ours UINT:0 |
| slang_issues/issue_972 | CMP_NOTEQUAL | 0 / 0 | parameters declared by a macro in the parameter port list: ours lists them in another form in the instance |
| slang_issues/issue_1169 | CMP_NOTEQUAL | 5 / 0 | `output enum logic [3:0] {STATE_A = 4'd1, ...} state` read in an always block: golden binds a fresh loc-less enum_const per reference, ours the typespec's located constant (C/c07) |
| sv_tests/array_queries_multi_dim | STRICT_NOTEQUAL `type` | 1 / 7 | the strict field `type` of a cont_assign's sides (pass 835's residue) |

### The regrouping by mechanism

| mechanism (Surelog step / exporter function) | rows | nearest | after it |
|---|---|---|---|
| 1. setRange's bare clone on the fold of an implicit-range parameter (CompileHelper.cpp:6460-6514 / ModuleEmit emitTopPorts, pendingParamCloneTs drain) | localparam_logic, issue_4413 (head moves) | localparam_logic (5) | 4413: the param_assign constant of a parameter read inside a cast (another drain) |
| 2. elab_signal_'s struct member scan on an unpacked struct (NetlistElaboration.cpp:2374-2386 / TypeEmit unpackedArrayLeafIsNet, emitArrayNet) | issue_1121 | issue_1121 (12) | nothing |
| 3. elab_signal_'s enum arm on an anonymous enum port (NetlistElaboration.cpp:2389 / TypeEmit makeVar) | issue_2017 | issue_2017 (6) | nothing |
| 4. lateBinding's getValue mint for the constants of an anonymous enum port (UhdmWriter.cpp:3951-4061 / ExprEmit enum arm, anonEnumCopy653) | issue_1169 | issue_1169 (5) | nothing |
| 5. a class with a type parameter called through a specialization | issue_191 r35, issue_289 | 17 | not taken |
| 6. the parameter value forms of 835 (Value round trip of an override, INT/UINT of a bound, macro-built parameter ports, strict `type`) | issue_604, issue_38, issue_972, array_queries_multi_dim | 0 keys | not taken |
| 7. single mechanisms of one row each (gen_region of an elaboration task; self-instantiation; explicit ANSI ports; gen-scope hier_path; interface-array port; user-function fold) | issue_3960, issue_2212, issue_67, issue_240, issue_1152, issue_3618 | | not taken |
| 8. a Surelog defect (IEEE 1800-2017 13.3) | issue_6365 | | not a target |

Laws 1 to 4 were taken in that order (each converts the rows it names;
rows of 5 to 7 are named with their minimal sources below).

None of the 18 was moved by the pins (slang v12.3, Surelog v2.3): each
first difference is a rule of the exporter, read on the base binary of
this branch against the golden of this branch's Surelog.

## The laws

All four laws are switched; with every switch set (or `R11U838_OFF=1`)
every case of this pass reads the base's bytes in both views (measured on
the 152 case-views of tests/ and tools/).

### § implicitRangeFoldBareTs838 (`R11U838_IMPLRANGEFOLDTS_OFF`, src/ModuleEmit.cpp, emitTopPorts)

Surelog, `CompileHelper::setRange` (CompileHelper.cpp:6460-6514): a
parameter whose type is implicit but writes a packed range
(`localparam [10:0] p = 1 << 5;`) has its value folded and given a bare
logic_typespec built from the Value's range, without a location, and only
when a bound is non-zero (`if (lr || rr)`). The base sent every implicit
parameter to the arm that keeps the parameter's int_typespec spanning the
declaration (`implicitMP`); the law sends one that writes a range, not
`[0:0]`, to the bare-clone arm the explicit `logic [..]` parameter already
takes.

| clause | B / A | cases |
|---|---|---|
| the implicit type writes a packed range | B | l01 (equal) / l03 no range (equal on base and after) |
| the range is not `[0:0]` | B | l23 `[1:1]` (equal) / l18 `[0:0]` (base bytes, residue of another mechanism) |
| a signing alone (`localparam signed p`) | A | l10: golden the declaration's signed int_typespec, the base's arm; residue |
| a read in a generate block | A | l09 (for), l17 (if): another drain, golden the parameter's own int_typespec; residues |

Equal in both views: l01 l02 l03 l04 l05 l06 l07 l08 l11 l12 l13 l14 l15
l16 l21 l22 l23 l24 (l02 l03 l07 l11 l16 l21 l22 l24 were equal on the
base and stay so).

### § unpackedStructArrLeafIsNet838 (`R11U838_USTRUCTARRNET_OFF`, src/TypeEmit.cpp, unpackedArrayLeafIsNet + emitArrayNet)

Surelog, `NetlistElaboration::elab_signal_` (NetlistElaboration.cpp
2374-2386): a struct_typespec whose members are all logic or struct
typespecs makes the signal a net; an enum or integer member, or a `var`
on an element type the scan does not see, leaves a variable. The base
applied this to packed structs only; an unpacked struct (`struct {logic x;
logic z;} k [1:0];`) stayed an array_var. The law writes the array_net
with its struct_net element (doubled name `k.k`, as the packed arm).

| clause | B / A | cases |
|---|---|---|
| every member logic or struct | B | s01 (equal) / s05 int member (array_var, equal) |
| an enum member demotes | B | s01 / s06 (equal) |
| the element is not named by an overridden type parameter | B | s17 (equal) / s15 (base bytes, residue) |
| an array in a generate block | A | s09: moves toward golden, the definition view's named_begin statements remain; residue |
| an array in an interface or a function | A | s18, s19: base bytes; their diffs are a typespec and a function variable of other mechanisms |
| a nested packed struct member | A | s10: CMP_NOTEQUAL to STRICT_NOTEQUAL `endcol` (the nested typespec's end column) |

Equal in both views: s01 s02 s03 s04 s05 s06 s07 s08 s11 s12 s13 s14 s16 s17.

### § anonEnumAnsiPortVar838 (`R11U838_ANONENUMPORT_OFF`, src/TypeEmit.cpp, makeVar)

Surelog, the same function (NetlistElaboration.cpp:2389): an
enum_typespec makes `isNet` false, so an ANSI port of an anonymous enum
type (`input enum {A} p3`) is an enum_var although slang makes the input
a net. A net keyword forces the net (2318-2321); a non-ANSI port
declaration takes another path (golden keeps the net).

| clause | B / A | cases |
|---|---|---|
| an ANSI port | B | e06 (equal) / e10 non-ANSI (base bytes) |
| no net keyword | B | e06 / e09 `input wire enum` (base bytes) |
| a `var` keyword | A | e12: slang already writes a variable; golden a logic_var without the port's typedef (another quirk); residue |
| a packed dimension on the enum | A | e07: golden's packed_array_typespec, another mechanism; residue |

Equal in both views: e01 e02 e03 e04 e06 e08 e11 e13 (e02-e04 were equal
on the base).

### § anonEnumPortRefCopy838 (`R11U838_ANONENUMPORTREF_OFF`, src/EmitHelpers.h anonEnumAnsiPortType838, read by ExprEmit's enum arm and its deferred twin in UhdmExporter.cpp)

Surelog, `UhdmWriter` lateBinding (UhdmWriter.cpp:3930-4061): a reference
to a constant of an anonymous enum finds no typespec it scans (module
typespecs, file typedefs, enum_vars of the module, design parameters)
when the enum is the data type of an ANSI port, and ends at
`mod->getValue(name)`, which mints a fresh loc-less enum_const (name,
value, decompile, size) parented at the reference. That is the copy pass
653 writes for an anonymous enum with dimensions (`anonEnumCopy653`); the
law takes the same shared function for this second producer.

| clause | B / A | cases |
|---|---|---|
| the enum is a port's data type | B | c01 (equal) / c02 body variable (located constant, equal) |
| an ANSI port | B | c01 / c05 non-ANSI (golden an implicit logic_net `A`: Surelog defect below; base bytes) |
| no net keyword | B | c01 / c09 `wire` (same defect; base bytes) |
| no var keyword | B | c01 / c12 `var` (same defect; base bytes) |

Equal in both views: c01 c02 c03 c04 c06 c07 c08 c10 c11 c13 c14 c15 and
e11 (c02 c03 c10 equal on the base). The copy's value form follows the
constant: c07 sized `4'd1` (UINT, decompile 1, size 4), c08 implicit int
base (INT, size 64), c11 `enum int` (size 32), c15 binary values; c06 a
child instance (one copy serves the definition and the instance
reference); c13/c14 reads in generate blocks.

## Cells holding an object neither golden nor the base has

`v11u608repro/bin/idnew.py` with `idlist23` over the 152 case-views of
the pass: 0. (A first build parented the copy at the reference emitted
first, an instance's: golden parents it at the definition's, `work@sub.A`
in c06, and in the `--elabuhdm` view the instance's discarded
cont_assign then hung under `weaklyReferenced` in six cells. The law
records the references emitted while a definition is built
(`anonEnumDefRefs838`, LawState.h) and parents the copy there; every
copy's parent now reads golden's in the C cells and e11.)

## Residues

- l09, l17 (generate), l10 (signing only), l18 (`[0:0]`), l20 (`$unsigned(A + b)`, issue_4413's remainder: the param_assign constant): base bytes.
- s09, s10 (move toward golden), s15, s18, s19: as above.
- e05, e07, e09, e10, e12, c05, c09, c12: base bytes.
- K/k01, k02 (class with a type parameter called through a specialization; issue_191 r35, issue_289), G/g01, g02 (an elaboration task alone in a generate region; issue_3960), F/f01 (below; issue_6365): base bytes, not taken.

## Surelog defects found (LRM-decidable, records only, not reported)

1. IEEE 1800-2017 13.3: in `function f(input [1:0] k, input inv)` the
   second argument writes its direction, so it does not inherit the
   previous argument's type; it is 1-bit logic. Golden gives `inv` the
   io_decl typespec of `k` (`logic_typespec` 2:27-2:32). Minimal: F/f01;
   control F/f02. In issue_6365.
2. IEEE 1800-2017 6.19: the constants of an anonymous enum are names in
   the enclosing scope; golden binds a reference to `A` of a non-ANSI
   port declaration's (c05), a `wire` (c09) or a `var` (c12) anonymous
   enum port to an implicit logic_net named `A`.

## Prediction before the gate

- uhdm2rtlil (nested): localparam_logic, issue_2017, issue_1121,
  issue_1169 convert in both modes (8 row-modes); issue_4413's content
  moves (the head constant), not equal.
- probe: the 59 cases of tests/probe/r11u838repro enter equal; no row of
  an earlier pass leaves equal (2081 neighbouring case-views byte-identical
  except v11u525 a15 and v11u653 l16, which stay not equal and move toward
  golden).
- surelog, sv-tests: rows with an unpacked struct array of logic members,
  an anonymous enum ANSI port or a ranged implicit parameter may convert;
  regressions= 0 everywhere.

## The gate (stages probe surelog uhdm2rtlil svtests), exit 0

| stage | result |
|---|---|
| probe | EQUAL=70632 NOT_EQUAL=327 SLANG_FAIL=3 STRICT_NOTEQUAL=2043; regressions=0 conversions=0 changes=0 only-fresh=52 (the 52 cases of this pass, all EQUAL) |
| surelog | regressions=0 conversions=0 changes=0 |
| uhdm2rtlil | regressions=0 conversions=8 changes=0: issue_1121, issue_1169, issue_2017, localparam_logic, each in both modes |
| svtests | regressions=0 conversions=0 changes=0 |

Against the prediction: the eight conversions as predicted; issue_4413
did not move (its head is the cast read, l20, which the law leaves at the
base's bytes: the prediction was wrong there); no probe or sv-tests row
moved.

Content scan against the control sweep of the base: 60 pairs moved, 52
the new cases (only in this sweep), 8 the converted rows; two more read
RAW_STRICT_EQUAL: r11u123canon t07_nested_struct_dag16 (no law of this
pass fires on it, and its bytes rerun here equal the base binary's) and
sv-tests Tnoc (no law of this pass fires; two runs of the same binary
already differ in bytes there).
