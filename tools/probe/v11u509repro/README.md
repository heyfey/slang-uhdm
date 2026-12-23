# v11u509 — verifier of pass 509 (§ genRegionEveryItem509, § genCaseCallNameSpan509)

Verdict: **ACCEPT-WITH-FIX.** Base f5f8b80fa. The pristine binary is /tmp/pris_f5f8b80fa.bin. The patched binary
was rebuilt here from /tmp/r11u509.patch. The fixed binary is that build plus the fix below. LHS is golden
(Surelog v1.88) throughout.

## The break and the fix

- **Break.** § genCaseCallNameSpan509 sets `boundCallNameSpan` for a whole case-generate condition or item
  expression. A call nested in the ARGUMENTS of the outer call then also took the callee-name span, but golden
  keeps the whole-call span for it:
  - a19: `case (f(g(n_p)))` gives golden `g` 5:11-5:17; ours gave 5:11-5:12;
  - a48: the selector `f(g(n_p))`;
  - a49: the item `f(g(1))`, golden `g` 6:7-6:11.
- What this did to the cells:
  - a49: pristine and patched both read STRICT_NOTEQUAL, but the patched binary moved the wrong field to a new
    object;
  - a48: STRICT_NOTEQUAL on both binaries, the first field moved from `f` to `g`;
  - a19 under `--top top`: STRICT_NOTEQUAL endcol(g) where it should be EQUAL.
- **Fix** (switch `R11V509_NESTEDCALL_OFF`, `fixOn(509, ...)`):
  - src/law/LawState.h `caseCallOuter509v()` is set together with `boundCallNameSpan` at the three 509 sites;
  - src/TypeEmit.cpp, at the func_call argument loop: when the flag is set, the arguments are emitted with
    `boundCallNameSpan` and the flag cleared, so only the outer call is located at its callee name.
- After the fix:
  - a49 is EQUAL in both shapes;
  - a19 and a48 are EQUAL under `--top top`. Without a top they are STRICT_NOTEQUAL only on residue V2 below,
    which pristine has too.

## Reproduction of the implementer's numbers (fixed binary; the patched binary gives the same where both ran)

| set | rows | HEAD (pristine, or control /tmp/int506) | fixed | moved |
|---|---|---|---|---|
| sv-tests basejump (filter `basejump`) | 360 | 354 EQUAL, 1 DIFFERENT, 5 SURELOG_ONLY | 355 EQUAL, 5 SURELOG_ONLY | bsg_imod_range DIFFERENT -> EQUAL only |
| sv-tests, 40 random non-basejump (seed 50919, fence-filtered) | 40 | = control | 32 EQUAL, 1 DIFFERENT, 4 BOTH_REJECT, 3 SURELOG_ONLY | 0 vs control |
| uhdm2rtlil, whole corpus, both modes | 1742 | = control | 1502 CMP_EQUAL | 4 up: const_func d/t, rotate d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| Surelog suite, golden_surelog.csv minus the 4 fenced names, both modes | 1588 | = control | 864 CMP_EQUAL | 2 up: StringRange d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| probe, every case with `generate` or `case` in a module body (comments stripped) | 667 | 536 EQUAL, 25 STRICT_NOTEQUAL, 106 NOT_EQUAL | 575 EQUAL, 24 STRICT_NOTEQUAL, 68 NOT_EQUAL | 39 up, 0 down, 0 strict-detail moves |

- The 39 probe movers break down as:
  - the implementer's 11 (r10vearl108repro/m_gen108; r11u428repro GR gr05 gr06 gr10 gr12; v11u428repro VG
    vg01 vg03 vg04 vg07 vg08 vg10);
  - 28 of the implementer's own cases (G and P).
- generated/fx68k/fx68k.sv reads DIFFERENT on both pristine and fixed. Its database is byte-identical between
  the two once the work-directory path is normalised. The main checkout's results/golden_svtests.csv says
  EQUAL, and the HEAD control /tmp/int506 says DIFFERENT. The difference is not from this pass.
- Gate shape (check_probe) on the fixed binary: r11u509repro and v11u509repro read 63 EQUAL and 3
  STRICT_NOTEQUAL of 66. The 3 STRICT_NOTEQUAL are a19, a43 and a48 (residues V1 and V2).

## Switch-off identity (byte md5 of the database)

- Inputs: 121 inputs = the implementer's 48 grid cases, 53 attack cases and 20 random probe cases (seed 5092).
- Plus 20 random uhdm2rtlil rows, both modes: 38 databases, via verify_golden with the same workdir, outputs
  deleted first.

| configuration | differs from pristine |
|---|---|
| `R11U509_OFF=1` | 0 of 121, 0 of 38 |
| all three switches set | 0 of 121, 0 of 38 |
| `R11V509_NESTEDCALL_OFF=1` (or `R11V509_OFF=1`) vs the implementer's patched binary | 0 of 121 (the fix's switch covers exactly the fix) |
| `R11U509_GENREGIONITEMS_OFF=1` alone | 17 differ (the case-call law's cases) |
| `R11U509_CASECALLSPAN_OFF=1` alone | 69 differ (the region law's cases) |
| law on vs pristine | 82 of 121 differ; 0 of 38 uhdm2rtlil |

## Attack grid (cases/A; grid.sh; `--single-unit --nobuiltin`, no top and `--top top`)

The table gives each cell as no-top / top. Its last column is the first object golden and ours differ on.

| case | content | pristine | fixed | first diff / note |
|---|---|---|---|---|
| a01 | typedef then if | NE / NE | **EQ** / NE | top: elab |
| a02 | function decl + CA | NE / NE | **EQ** / NE | |
| a03 | CA + task | NE / NE | **EQ** / NE | |
| a04 | CA + assert property | NE / NE | NE / **EQ** | no-top: module-level listing (R2) |
| a05 | net decl assign + CA | NE / NE | **EQ** / NE | |
| a06 | `parameter` + CA | NE / NE | NE / NE | folded constant (R2) |
| a07 | three regions (taken, loop-only, if+CA) | NE / NE | **EQ / EQ** | |
| a08 | interface region (control) | NE / NE | NE / NE | bytes identical |
| a09 | program region + empty module region (control) | NE / NE | NE / NE | bytes identical |
| a10 | named block + unnamed block | NE / NE | NE / **EQ** | gen_scope_array naming (pre-existing) |
| a11 | unnamed block: CA + if | NE / NE | NE / **EQ** | gen_scope_array naming |
| a12 | CA, loop, CA | NE / NE | **EQ / EQ** | |
| a13, a14 | instances, instance array | NE / NE | NE / NE | module-level ref_module (R2) |
| a15 | always_ff + final + CA | NE / NE | NE / **EQ** | module-level process (R1) |
| a16 | vars with and without init | NE / NE | **EQ** / NE | |
| a17 | integer + initial | NE / NE | **EQ** / NE | |
| a18 | if/else + case | NE / NE | **EQ / EQ** | |
| a19 | `case (f(g(n_p)))`, items `f(1)`, `g(n_p), f(n_p)`, default; + CA | NE / NE | SN / **EQ** | **break fixed**; no-top: V2 |
| a20 | bare case-generate with call | NE / NE | NE / NE | vpiFunction binding (R3) |
| a21 | if-generate with call inside a case item | SN / SN | **EQ / EQ** | |
| a22 | `pk::f` in selector and item | SN / SN | **EQ / EQ** | |
| a23 | case nested in if, + CA | NE / NE | **EQ / EQ** | |
| a24 | CA + gate primitive | NE / NE | NE / NE | module-level gate (R2) |
| a25 | named block of genvar + loop, + CA | NE / NE | **EQ / EQ** | |
| a26 | localparam only | NE / NE | NE / NE | folded constant (R2) |
| a27 | initial only | NE / NE | NE / **EQ** | module-level process (R1) |
| a28 | `assign o = a, p = ~a` | NE / NE | **EQ / EQ** | |
| a29 | CA, dut instantiated with an override | NE / NE | **EQ / EQ** | |
| a30 | if + CA, two instances | NE / NE | NE / NE | elab module_inst (pre-existing) |
| a31 | case(call) only, instantiated | SN / SN | **EQ / EQ** | |
| a32 | case with a bare CA item + if(call) | NE / NE | **EQ / EQ** | |
| a33 | always + CA | NE / NE | NE / **EQ** | R1 |
| a34 | genvar-only region + empty region (control) | NE / NE | NE / NE | bytes identical |
| a35 | CA + unlabelled if | NE / NE | **EQ / EQ** | |
| a36 | type-parameter variable in a region | NE / NE | NE / NE | V3 |
| a37 | the same in an if-generate (no region) | NE / NE | NE / NE | V3, bytes identical to pristine |
| a38 | typedef'd variable | NE / NE | NE / NE | logic_net r (R2) |
| a39 | nets with and without init, multi-declarator | NE / NE | **EQ** / NE | |
| a40 | multi-declarator vars with init | NE / NE | **EQ** / NE | |
| a41 | untaken region + taken region | NE / NE | **EQ / EQ** | |
| a42 | bare if with nested call | NE / NE | NE / NE | R3 |
| a43 | region if with nested call + CA | NE / NE | SN / SN | V1 |
| a44 | `n_p + f(n_p)` selector, `g(1) + 1` item | NE / NE | **EQ / EQ** | |
| a45 | case(call), no default | SN / SN | **EQ / EQ** | |
| a46 | case in a case item, calls in both | NE / NE | **EQ / EQ** | |
| a47 | case(call), instantiated with an override | SN / SN | **EQ / EQ** | |
| a48 | `case (f(g(n_p)))` only | SN / SN | SN / **EQ** | **break fixed**; no-top: V2 |
| a49 | item `f(g(1))` | SN / SN | **EQ / EQ** | **break fixed** |
| a50 | genvar, CA, loop, named block | NE / NE | **EQ / EQ** | |
| a51 | two named blocks | NE / NE | **EQ / EQ** | |
| a52 | null item `;` + CA | NE / NE | **EQ / EQ** | |
| a53 | three single-CA regions | NE / NE | **EQ / EQ** | |

- Cell counts, no-top, pristine -> fixed:
  - 30 wrong -> right;
  - 3 wrong -> STRICT_NOTEQUAL;
  - 20 wrong -> wrong, of which 4 are controls with identical bytes.
- No cell went from right to wrong once the fix was in. Before the fix, the patched binary had 3 field-level
  breaks (a19, a48, a49).
- No crash on any input.
- Placement:
  - the 30 EQUAL and 3 STRICT_NOTEQUAL cases are under tests/probe/v11u509repro/cases/A, with LAW files;
  - the 20 NOT_EQUAL cases are under tools/probe/v11u509repro/cases/A.

## Residues, ranked by reach

1. **R1/R2, the implementer's, confirmed and widened.** Items of a taken region are still listed at module
   level by ours, and golden does not list them in an uninstantiated definition:
   - processes: a15, a27, a33;
   - instances and arrays: a13, a14;
   - gate primitives: a24;
   - typedef'd variables: a38;
   - localparams and parameters: a06, a26 (golden folds the value).
   Each region's begin matches golden. The R2 cells with no top read EQUAL with `--top top`: a04, a15, a27
   and a33.
2. **V1, § constCallNameSpan137, pre-existing.** An if-generate condition places a call NESTED in the outer
   call's arguments at the callee name; golden spans the whole call (a43: `g` 5:9-5:15 golden, 5:9-5:10 ours).
   This is the same rule as the fix above, at the if-generate site. It is left alone because it changes
   § constCallNameSpan137's bytes outside this pass.
3. **V2, pre-existing (pristine a48 has it).** With no top, the argument `g(n_p)` gives golden
   `integer_typespec` 3:38-3:45 (g's return type); ours gives `int_typespec` 1:14-1:31.
4. **V3, pre-existing.** A variable whose type is a type parameter: golden writes ref_var plus
   `unsupported_typespec (T)`. In a region, golden's begin also lists its `assignment`, and ours omits it (a36).
   The same gap shows in an if-generate block (a37), so the cause is the block declaration emitter, not this
   law.
5. **R3, the implementer's.** A call in a bare (region-less) generate gets golden's vpiFunction binding (a20,
   a42).

## Files

- grid.sh: the implementer's grid with the scratch paths parameterised.
- both.sh: runs the grid on both binaries in both shapes.
- ident.sh: the switch-off identity check. The fence-filtered row and case lists are built in the scratch dir.
