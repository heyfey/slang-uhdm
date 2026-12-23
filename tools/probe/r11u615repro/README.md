# Pass 615 (r11u615repro): what else Surelog v1.95 changed

Implementer pass. Base: the head of
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3` (pin move plus
pass 610). No independent verifier has run yet (pass 615's verifier follows).

## 1. Census by cause: the 281 probe cases the pin move opened (not the interface array)

Every one of the 281 read EQUAL on v1.94 and NOT_EQUAL on the base binary.
Each case was judged on the base binary (uhdm-cmp, uhdm-strictcmp, both
dumps with paths and ids normalised) and grouped by what golden writes at the
first differing object; one cause shows under several census heads, so the
grouping is by the Surelog change, not by the head.

| cause | Surelog v1.95 commit | cases | what golden writes (ours = v1.94's) | laws that reproduce v1.94 there | this pass |
|---|---|---|---|---|---|
| A. an untyped parameter's override keeps its own value and size | a9585d90b5 (NetlistElaboration.cpp:462-470, 588-591, 760-778) | 126 | the elaborated param_assign constant of an instantiation-overridden untyped parameter is no longer `adjustSize`d to the default's typespec: `.A(4'd13)` over `A = 4` 4 (ours 32), `.A('h5)` -1 (ours 32), `.P($clog2(8192))` over `P = 1'b1` UINT:13 at 32 (ours UINT:1 at 1) | the many override sizers (r11u487 BR, r11u489, r11u491 OA/TU/NN, r11u499, r11u532 CO/CA/CM, r11u582, r11u586 OV/AO/CL, v11u…) | § untypedOvValueSize615: 121 EQUAL, 5 residues (below) |
| B. the default value of a subroutine formal of a user type is kept | b2f531a3f7 (CompileStmt.cpp:2245-2253) | 56 | golden now has the io_decl's `vpiExpr` (`'0`, `null`, an enum constant ...) on a formal written with no direction and a bare type name; ours drops it | § noDirNamedTypeDefaultDropped30 (TaskFuncEmit.cpp) | not taken: the UVM pass in flight (614, "a subroutine argument's default") owns this site; every r10uvm*/r11u175uvm case of the 281 in this cause is theirs |
| C. a type a file-level scope makes visible is not an implicit net | 3417f6099a (UhdmWriter.cpp:3990-3993) | 27 | a `parameter type T = d_t` default naming a $unit typedef, or a type a $unit `import` brings, no longer mints `logic_net work@child.d_t` in the definition | § typeParamNameMintsDefNet37 clause (1) | § unitFileTypeNoNet615: 22 EQUAL, 5 now judge-equal STRICT_NOTEQUAL (deeper faces), 0 left NOT_EQUAL |
| D. a signal of a parameter type takes the (package / $unit) type the instance binds | b12f15bcdd (CompileType.cpp) | 56 | the elaborated signal of type `T` bound to a package struct/enum/typedef is a `struct_var`/`struct_net`/`enum` typed by the bound type (ours the default's `logic` / an array_net) | § typeParamArrLeafIsVar547, § tpUseBindsDefDefault160, r11u291 TB, r11u284, r11u110 e1, ... | not reached: residue (next pass) |
| Z. singletons of other v1.95 changes | 544d022d30, 3192da6144, e081ca17e6, beb264e585, b061f2856b, ... | 16 | see the residue table | | not reached |

The table of every case and its cause is `census.tsv` here (cause, case,
verdict on this pass's binary).

## 2. The laws

### § untypedOvValueSize615 (R11U615_UNTYPEDOVSZ_OFF)

Site: `src/ParamEmit.cpp`, `drainUnsizedBasedRhs106`, after
§ untypedOvLitSize499's loop (the record is pushed in `emitParameters` beside
§ untypedOvLitSize499's; state `untypedOvRows615()` in `src/law/LawState.h`).
It takes the cell of every older override sizer for the rows it fires on (it
runs last and writes the final size); the older laws are not edited.

Surelog v1.95 (a9585d90b5): when the instance overrides an untyped parameter
(`Parameter::getNodeType()` null: no data type, no range, no signing) the
elaborated constant is not `adjustSize`d to the default's typespec, at either
site of `elab_parameters_`; the size step (sized decompile, adjustSize, fits
32) runs only `if (tps)`, so a parameter with no typespec (a sized-decimal
default `4'd4`, an expression default) keeps the evaluator's size, v1.94's
output, and the law abstains there (the gate's first run read 36 probe rows of
r11u131, r11u487, r11u489, r11u586, v11u485-v11u592 move away without this
clause; with it they read EQUAL); after the sized-decompile step (`<digits>'...`
keeps its digits, § untypedOvLitSize499) a constant wider than 32 whose INT /
UINT value fits 32 bits is sized 32.  So the constant keeps the size and value
the evaluator gave the override.  Golden grid (cases/US, all judged against
golden, base and this binary):

| override | golden | base | this pass |
|---|---|---|---|
| `5` (u01), `2*2` (u10), `-5` (u09), `$clog2(8192)` (u15) | 32 | 32 | 32 |
| `'d5` u02, `'h5` u04, `'sd5` u03, `-'d5` u27 | -1 | 32 (u03 -1) | -1 |
| `P` with `localparam P = 'd5` (u12); an 11-level override chain of `'d5` (u51) | -1 | 32 | -1 |
| `4'd5` u05, ordered `#(4'd5)` u45, a body `parameter` u46, in a generate u43, an interface u44, `c ? 4'd5 : 4'd6` u30, `$signed(4'd5)` u24, `P = 4'd5` u28 | 4 | 32 (u24 -1) | 4 |
| `[7:0] P` u13 / `16'(5)` u17 / `40'd5` u06 / `40'd4294967296` u40 / `40'h5` u39 | 8 / 16 / 32 / 40 / 40 | 32 / 32 / 32 / 32 / 40 | as golden |
| `.A(5)` over `A = 1'b1` (u20) | UINT:5 at 32 | UINT:1 at 1 | as golden |
| `5` over `4'h4` (u56) | 32 | 64 | 32 |
| `5`, `'d5`, `4'd5` over `4'd4` / `8'd4` (u52, u54, u55), `5` over `2*2` (u53): the parameter has no typespec | 64 / -1 / 4 (the evaluator's) | as golden | untouched |
| `int A` u31, `signed A` u32 (typed), a defparam alone u42, a constant shared with `assign o = A` u38 | adjusted (32, 32, 32, 8) | as golden | untouched |

Clauses and their pairs: `CLAUSES` (18 lines).  Abstentions (residues under
`cases/US`): a defparam's names are not followed (u49: golden -1 for
`defparam u.A = P`, `P = 'd5`, beside `.A(3)`; ours keeps another value),
a value slang evaluates otherwise (u18 `5000000000`: slang truncates to 32
bits, golden UINT:5000000000 at 64), a nested negation with an unsigned
result and no sized cast (`$unsigned(-3)`: Surelog works it in 64 bits,
r11u586 OV/v71, v46, v11u586 AO/o08, b13 and v11u532 CA/c04 stay as they
were), a -P command-line override (u50, read by hand; no probe harness passes
a -P), a string value (the gate's second run read the surelog suite's
ParamFile, ParamFileNoTop and ParamFileOverr move away: `.MemInitFile("")`
reads no size in golden, slang's type is 8 bits; with the abstention the
three write the base's bytes; grid u57 `"ab"` over `""` EQUAL, u58 `""`
over `"x"` and u59 `"ab"` over `4` residues on base and pass alike).  Residues that are not this law's face: u14 (`P+1`: INT vs UINT),
u16 (real typespec), u21 (an unsized based default's typespec), u41 (a
defparam alone: INT vs UINT), u47 (the second instance's `'h7` form) -- each
reads the size golden reads.

Coverage: of the 23 grid cells where golden's size or value of the row
differs from the base, the law reproduces 21 (20 now EQUAL, u47 right in size
with another face left); it abstains on u18 and u49 (above).  Cells moved
away: 0 (no grid cell and none of the 281 has a dump line more than on the
base; the 133 cases of the 281 left not equal write the base's output,
paths aside, unchanged).

### § unitFileTypeNoNet615 (R11U615_UNITTYPENONET_OFF)

Site: `src/ModuleEmit.cpp`, `collectTypeParamLateBindNets37`, clause (1) of
§ typeParamNameMintsDefNet37 (the law is not edited; its mint is skipped
under this switch).

Surelog v1.95 (3417f6099a): `lateBinding` asks the module's file for a data
type of the name before it mints an implicit net; that map holds the
file-level typedefs and the types and classes a file-level `import` brings.
Golden (cases/UN): no net for a $unit struct (n01), enum (n06), vector (n07),
a body `localparam type` (n08), an uninstantiated module (n09), a $unit
wildcard (n02) or explicit (n04) import, a package class through a $unit
import (n10); a net still for a $unit CLASS (n05) and for a typedef of
another file (n11, two files, golden built by hand with both files on one
Surelog command line).  Coverage: of the 8 grid cells where golden has no net
and the base mints one (n01, n02, n04, n06-n10), the law removes it in 8;
n05 keeps golden's net.  n02/n04 keep a strict difference and n07-n10 another
face (pre-existing, unchanged by the law apart from the net).

## 3. Movers

Predicted before the gate: the 143 EQUAL conversions and 5 NOT_EQUAL ->
STRICT_NOTEQUAL moves of the 281 (r11u170verify tu/u03, r11u590 O/tp_ust,
v11u590 N/lpt_unitst, v11u108 brk/f5/b07, v11u245 K/k01); this pass's new
cases; in the suites, uhdm2rtlil `untyped_param_unsized_override` (both
modes) may convert; no other row. Not run: the sv-tests and downstream stages
(the verifier's and the master's); sv-tests rows with an untyped parameter
overridden by an instantiation may move toward golden.

Observed: as predicted (section 5).

Switch-off identity: with `R11U615_OFF=1` the binary writes the base
binary's bytes on all 281 cases and every grid cell (337 databases, 0
differ).

## 4. Residues by cause (the next pass starts here)

- B (56): io_decl `vpiExpr` of a no-direction user-type formal default
  (pass 614's site).
- D (56): the bound type of a type-parameter signal (struct_var / enum /
  packed_array typespecs where ours writes the default's).
- A (5): the 64-bit evaluation of a nested unsigned negation (v46, v71, o08,
  b13, c04).
- Z (16): r10uvm202 g202_e_head (a case_stmt where ours writes a function),
  r10uvm31 t41a, r11u185 FN/n04, XP/x08 (enum_typespec of another package),
  r11u184 T/t04 (`p::e_t` naming), r11u412 OR/or01 (real vs unsupported
  typespec), r11u414 IT/it03 (int_var vs logic_var), r11u459 FT/ft05 and
  v11u459 VF/vf01 (import_typespec / class task listing), v11u249 P/p17,
  v11u304 VN/vn38, vn39, VT/vt21, vt22, v11u510 v40, v42.

## 5. Gate

Stages probe, surelog, uhdm2rtlil and svtests (`tests/sweep.sh --corpus
"probe surelog uhdm2rtlil svtests"`) on the frozen final binary.  Two earlier
runs on earlier binaries found the two abstentions above (no parameter
typespec: 36 probe rows; a string value: 4 surelog rows); each was fixed and
the gate run again.  The second run's sv-tests stage read regressions=0
conversions=0 and its uhdm2rtlil stage the predicted 2 conversions.  The final
run (exit 0):

    probe       regressions=0 conversions=143 changes=5 only-fresh=41
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=2 (untyped_param_unsized_override, both modes)
    svtests     regressions=0 conversions=0 changes=0

The movers are the predicted ones: the 143 conversions of the 281, the five
NOT_EQUAL -> STRICT_NOTEQUAL changes named in section 3, the 41 new cases of this pass and
the uhdm2rtlil row; no other row moved.
