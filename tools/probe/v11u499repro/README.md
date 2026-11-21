# v11u499 — adversarial verification of pass 499 (§ untypedOvLitSize499, § baselessEnumInt32_499)

Base 83a9790fa. Implementer patch /tmp/r11u499.patch (72 files, applies clean). Binaries built
in this worktree: pristine = /tmp/pris_83a9790fa.bin (given), patched = the implementer's patch
as delivered, fixed = patched + the fence below. Control sweep /tmp/int497.

## Verdict: ACCEPT-WITH-FIX

§ untypedOvLitSize499 holds on every attack cell (0 breaks in 42 cases). § baselessEnumInt32_499
over-applies: the 32 bits are those of a TYPEDEF'd base-less enum; an enum written INLINE
(`enum {A, B} v;`, a struct member `enum {P, Q} b;`, an input port, a `localparam enum {..}`,
an interface variable) still sizes 0 in the v1.88 golden. On the patched binary that broke three
pristine-EQUAL cases (vb14_anon_var, vd06_anon_struct_inline, vd11_iface_inline) and turned
right values wrong inside five cases that were already NOT_EQUAL (vb03_struct_member: golden-diff
lines 6 -> 18; vd02, vd09, vd12, vd15: folded `$bits` 0 -> 32 / 96 / 40).

Golden measurements behind the fence: `enum {A,B} v; $bits(v)` 0; `struct packed { e_t a;
enum {P,Q} b; logic c; }` 33 (32 + 0 + 1); `struct { enum {A,B} f; byte g; }` 8;
`typedef struct packed { enum {P,Q} b; logic [7:0] c; }` 8; `input enum {A,B} i` 0;
an interface `enum {A,B} s` 0; `localparam enum {A,B} E` 0. The typedef'd shapes stay 32
(vd16 `typedef enum {P,Q} e_t` member: 40 and 32). Surelog's `$bits` of a signal compiles
the signal's type node, which for an inline enum names no type and links no
`Actual_typespec`, so `ExprEval::size` never meets the enum arm that UHDM 81a92ac changed.

## The fix (switch R11V499_INLINE_OFF, master R11V499_OFF)

`srlgBaselessEnumBits499` (src/EmitHelpers.h) now takes the canonical enum type and returns 0
when the enum's syntax parent is not a `TypedefDeclaration`. All three readers pass the type
(`slPackedWidth`, `srlgZeroEnumBits459`, `srlgEnumZeroBits28` in src/ExprEmit.cpp). The fence is
read only when the law is on, so `R11U499_OFF=1` still gives the pristine bytes.

## Reproduction (fixed binary; the patched binary read the same on every row below)

| measurement | claim | measured |
|---|---|---|
| implementer grid, 36 cases | 21 EQUAL kept, 9 to EQUAL, 6 residues | 21 / 9 / 6 |
| probe cluster, 461 cases vs control | 42 to EQUAL, 0 away | 42 to EQUAL (same 42 names), 0 away, 419 unchanged |
| boundary, 300 random cases | 0 moved | 0 moved |
| surelog BitsOfBaselessEnum, UntypedParamOverrideSize (both modes) | CMP_EQUAL | CMP_EQUAL, strict equal |
| surelog cluster, 25 tests x 2 modes | 4 rows move, rest unchanged | 4 move (the two above), 46 unchanged |
| uhdm2rtlil untyped_param_override_width (both modes) | CMP_EQUAL | CMP_EQUAL, strict equal |
| uhdm2rtlil cluster, 56 x 2 | 2 rows move | 2 move, 110 unchanged |
| uhdm2rtlil base-less enum tests (7 x 2) | CMP_EQUAL, unchanged | CMP_EQUAL, unchanged |
| unpredicted movers xo25, g28_a0_head, vv01 | toward golden | toward golden (in the 42) |

## Probe stage filtered to `enum` or `parameter` (fixed binary vs control /tmp/int497)

13393 probe cases whose dut.sv has the word `enum` or `parameter` (fenced names excluded):
13321 unchanged, 42 toward golden (exactly the 42 cluster movers), **0 away**, 30 new (the
implementer's moved cases, all EQUAL). Totals: EQUAL 11325, STRICT_NOTEQUAL 803, NOT_EQUAL 1265;
no STRICT_NOTEQUAL row changed its strict detail. The 93 cases under tests/probe/r11u499repro
and tests/probe/v11u499repro: 92 EQUAL, 1 STRICT_NOTEQUAL (vb22_func_local, differ:type, the
same on the pristine binary).

## Attack grid (95 cases, tools/probe/v11u499repro/cases and tests/probe/v11u499repro/cases)

Cells are pristine -> fixed. Patched (implementer) column only where it differs from fixed.

| group | axis | cases | pristine -> fixed | patched |
|---|---|---|---|---|
| VA law 1 | literal bases b o d h, 33-bit, 64-bit, underscore, signed `8'sh80` `4'sb1010`, `-8'sd3`, `-4'd3`, `(8'h12)` | 12 | 8 EQUAL kept, 4 to EQUAL (va04 64-bit, va10 `8'sh80`, va28 underscore, va37 parenthesised) | same |
| VA law 1 | defparam, parent parameter (untyped and typed), nested instances (pass-through and literal), positional, three instances, non-ANSI body parameter, program, instance in a generate block, generate-if reading P, class parameter, `parameter signed P` control, port-list localparam reading P, two parameters `B = A`, P in a range | 18 | 7 EQUAL kept, 10 to EQUAL, 1 residue (va41 gen-for localparam reads `9'h1F0` as UINT:496) | same |
| VA law 1 abstain | unbased `'0` `'1` `'x`, 100-bit literal, string, real, `8 'h12` (space), `8'bxx01_zz10`, expression default, expression default with literal override, interface parameter, `$bits(P)` | 12 | 12 residue, golden-diff lines equal or fewer than pristine | same |
| VB law 2 typedef'd | package, class typedef, struct packed / unpacked member, union, function return, `$size`/`$bits` of arrays, casts, comparisons, concatenation, explicit values, member ranges, packed / unpacked arrays, port, range, typedef of typedef, interface, division, function local, untyped parameter default, package parameter, enum parameter, `64'()` cast, type parameter, case | 28 | 4 EQUAL kept, 14 to EQUAL, 9 residue, 1 STRICT_NOTEQUAL kept | vb14: EQUAL -> NOT_EQUAL (fixed: EQUAL) |
| VC controls | enum base bit[7:0], logic[15:0], logic[39:0], byte, shortint, int, integer, integer unsigned, longint, bit | 10 | 10 EQUAL kept | same |
| VD inline vs typedef'd | inline variable / unpacked / packed (Surelog rejects) / with base, anonymous struct with inline member, mixed members, package inline variable, inline port, function local, interface, localparam, element selects, typedef'd struct with inline member, typedef'd member select, inline width in a range | 15 | 3 EQUAL kept, 2 to EQUAL (vd07, vd16), 9 residue, 1 SURELOG_FAIL | vd06, vd11: EQUAL -> NOT_EQUAL; vd07 NOT_EQUAL (fixed: EQUAL) |

No residue cell has more golden-diff lines on the fixed binary than on the pristine one (dump
diff against golden, paths normalised, 37 residue cells counted).

Moved to tests/probe/v11u499repro/cases (63 cases, LAW = the law of the group): every case
EQUAL or STRICT_NOTEQUAL on the fixed binary. The 31 residues and the Surelog-rejected vd03
stay in tools/probe/v11u499repro/cases.

## Residues, ranked by cases

1. Unbased unsized and wide literals as an override (va07 `'1`, va08 `'x`, va09 `'0` golden
   vpiSize 128, va05 100-bit golden 100 / ours 128, va31 4-state `8'b` golden padded to 32): the
   unbased-unsized family of the implementer's census; law 1 abstains (no digits before `'`).
2. Inline-enum shapes with a second face (vd02, vd14 typespec `bit_typespec` where golden has
   `enum_typespec`; vd09 port enum_var; vd10 function local; vd12 localparam typespec; vd15
   `$bits(v.b)` stays a call in golden; vd17): object shape, not width.
3. `$bits(v[i])` over a typedef'd base-less enum array (vd13): golden 32 (the element), ours 96
   (§ bitsSelectIgnoredRootBits95's root rule times 32); pristine 0.
4. Parameter read in a body by an interface or a cont_assign (va16, va39): golden substitutes the
   constant at the reader, ours keeps the param_assign parent.
5. Expression overrides or defaults (va15 golden size 6, ours -1; vb09 `'hFF` member size -1).
6. Single cases: va24 `$bits(P)` not folded, va25 / va26 string and real override typespecs,
   va29 `8 'h12` decompile, va41 gen-for localparam encoding, vb02 class typedef, vb03 one
   constant 36 (pristine too), vb06 cast fold, vb08 / vb19 `$bits` kept unfolded in golden,
   vb10 member-range enum_const names, vb17 / vb29 `logic_net (e_t)` golden-side net.

## Switch-off identity

One work directory per case for every variant (same path), md5 of the database.

| set | R11U499_OFF=1 = pristine | UNTYPEDOV_OFF + ENUM32_OFF = pristine | R11V499_INLINE_OFF = patched | R11V499_OFF = patched |
|---|---|---|---|---|
| 131 grid cases (36 implementer + 95 attack) + 20 random probe cases | 151 / 151 (also on the patched binary) | 151 / 151 | 151 / 151 | 151 / 151 |
| 28 uhdm2rtlil rows (20 random + 7 enum + untyped_param_override_width) | 28 / 28 | 28 / 28 | 28 / 28 | - |

Each switch alone: where only one law moves a database, switching that law off returns the
pristine bytes and switching the other off leaves the fixed bytes (0 inconsistent of 151).
