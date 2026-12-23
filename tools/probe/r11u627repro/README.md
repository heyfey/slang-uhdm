# r11u627repro — a type parameter written with packed dimensions over an aggregate default (probe census head 4)

Implementer pass 627. Base: the head of `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`
(pass 620 in, pass 622 not). No independent verifier has run on this pass yet.

## Census by cause (the 35 open probe cases)

Every one of the 35 cases of the head (golden a `packed_array_typespec`, ours the element's
`struct_typespec`, first field `vpiRange`) is the same declaration: a keyword-less body
signal written `T [dims] x` where `T` is a type parameter whose default (the object it
binds) is a packed struct. All 35 were open with the pristine binary of the base, in both
modes. What opened them: the v1.88 pin move. Surelog v1.88 (CompileType.cpp:2272-2346) compiles a
named type with ranges into a `packed_array_typespec` whose element refs the bound type,
where v1.87 bound the default itself and moved its end. Pass 510 (`tpDimVecWraps510`) took the
vector face and left the aggregate face out (its README, grid b2/b4: "their elaborated
net/var kind also moves"). No later law of ours opened them.

| cause (how the type parameter's default is written) | cases |
|---|---|
| body `localparam type T = struct packed {...}` (anonymous) | 16 |
| port-list `parameter type T = struct packed {...}` (anonymous) | 8 |
| port-list `parameter type T = d_t` (a `$unit` struct typedef) | 8 |
| port-list `parameter type T = p::d_t` (a package struct typedef) | 3 |
| total | 35 |

Golden differs from the base in five places, and every case shows all five that its shape
reaches:

1. The typespec of the declaration (definition, and the port in both views) is a fresh
   `packed_array_typespec`. It spans from the type name to the last packed dimension, its
   ranges are the written ones, and its element refs the default object. The default keeps
   its own span. Ours bound the default and moved its end (pass 144's law).
2. The elaborated signal is a `packed_array_var` of `struct_var`s, not a
   `packed_array_net`. In elabSignal the `packed_array_typespec` arm only steps to the element,
   so the struct arm's loose scan (which sets isNet) is never reached, and makeVar_ builds the
   variable (ElaborationStep.cpp, the Parameter arm, getSimpleVarFromTypespec).
3. makeVar_ never re-parents the bound struct. Only the net road's `spec->VpiParent(stv)`
   does. The struct stays where the last net of it, or its type parameter, put it.
4. A `'0` / `'x` fill assigned whole is sized at the bound type's width (writeCont_assign's
   adjustSize, Bits of the variable's typespec = the bound type), not at the declaration's.
5. The elaborated `'1` is folded to all ones at that width.

Suite rows with the neighbouring first difference (both not taken):

- EnumPackedDim (Surelog, both modes): an anonymous enum with packed dims
  `enum logic [7:0] {...} [1:0] ep3`. This is not a type parameter, so it is another cause.
  The row is unchanged.
- relayed_typeparam_dependent_default (uhdm2rtlil, both modes): a struct default whose
  members name other type parameters. Our default object is the logic stand-in, so it is
  another cause. The row moves toward golden (dump diff 330 -> 198 lines) and stays open.

## Laws (switch `R11U627_<X>_OFF`; trace `R11U627_TRACE=1`)

- `§ tpDimAggWraps627` (R11U627_AGGWRAP_OFF). At `tpDimVecWrap510` (src/ModuleEmit.cpp) the
  same wrap is minted over a struct / union / enum default. Through that function it reaches
  the def-net site (pass 144's), the child and definition port roads, and the top port road (pass 41's
  `tpDimPortTsIsDefault41` arm). On the top road there is one wrapper per view, and the
  definition port reuses the wrapper its own road minted (no orphan).
- `§ tpDimDeclIsVar627` (R11U627_TPDIMVAR_OFF) has four parts:
  - The predicate is `tpNameDims627`: the written type is a type parameter name with packed
    selectors, the type is a packed array, there is no `var` and no net keyword, and the
    declaration is in a module.
  - In the signal loop, the declaration skips pass 41's net arm and pass 112's dims cell. It
    goes to `emitPackedStructArrayVar`. An anonymous bound is lent from `typeParamElabTs` for
    the one call. A non-ANSI port is located at the port-list name.
  - The signal's minted stand-in typespec, which nothing references now, is erased.
  - In `typeParamStructLastNetParent273` (src/UhdmExporter.cpp), a `packed_array_var` of the
    type is no writer. A struct only such variables take joins pass 273's variable set, which
    leaves it at the definition's type parameter.
- `§ tpDimFillElemWidth627` (R11U627_FILLELEM_OFF): at the definition's unbased-fill size
  site and the elaborated fill site, the constant is sized at the leaf (element) width. The
  elaborated `'1` value is truncated to that width.

## Grid (cases/G, cases/P; both modes)

71 cells in each mode:

- 54 G: element kind, dims, declared thing, typedef place, instance structure.
- 17 P: the minimal pairs.

Results:

- Cells where golden differs from the base: 59 of 69. Two have no golden: Surelog dies on
  `wire T [3:0]`.
- Cells right on the final binary:
  - 44 in both modes, plus 3 in the default mode only. Their elaborated views fail at the
    base too: c16 and c47 are the package typedef parent, c51 is the generate-block child.
  - The 10 cells equal at the base stay byte-identical (`pn=SAME`): c05, c08, c28, p02, p03,
    p06, p08, p10, p15, p16.
- Cells with an object neither golden nor the base has: 0. The check is `idnew.py` plus
  `objwalk` unreached counts. Every key idnew prints is one golden has, and the unreached
  count never rises over the base's, on every grid cell and the 35 targets in both modes.
- Each switch off alone moves its cells back. With all three off, the bytes equal the base's
  on the cells checked.
- The 35 targets: 35 / 35 STRICT_EQUAL in both modes.

Parent read (`strictcmp.parent --parent 3`): the target cells show the same parent
difference as the controls equal at the base (p02, p08: the `$unit` typedef `d_t` parented
at the type parameter in ours, unparented in golden). That is the base's scalar-parameter
residue, not this pass's.

Equal cells moved to `tests/probe/r11u627repro/cases/` with `LAW` files (attribution by switch).
The residues stay under `cases/` here (see CLAUSES):

| residue | cells |
|---|---|
| union default (elaborated element kind) | c14, c34, c54 |
| override struct declared elsewhere (golden moves its end) | c20, c25, c31, c32 |
| `var` keyword (wrapper with no element, whole-width fill) | c24, p04, p17 (added after the grid: an anonymous bound under `var`; golden keeps the struct at its type parameter, ours unparented as at the base; the dump moves toward golden, 84 -> 47 lines, by the definition wrapper) |
| net keyword (Surelog dies, no golden) | c02, p11 |
| unpacked dims beside packed | c09 |
| generate block (golden logic_var) | c21 |
| initializer (wrapper end) | c23 |
| module-local typedef default / typedef of T / function return | c30, c44, c38 |
| `input wire T` port | c36 |
| nested struct member names | c42 |
| sized literal re-sized by adjustSize | c53 |
| package default, elaborated parent (base) | c16, c47 |
| generate-block child, elaborated (base) | c51 |
| unchanged base residues (other causes) | c07, c40 |

## Predicted movers (written before the gate)

- probe: the 35 census cases → EQUAL (open rows of the baseline), nothing else leaves EQUAL.
- uhdm2rtlil: packed_array_struct and packed_struct_array_fifo → EQUAL (default and testflags).
  struct_member_typeparam_array and relayed_typeparam_dependent_default move toward golden
  but stay open.
- surelog: no row changes status (EnumPackedDim unchanged).

## Gate (stages probe, surelog, uhdm2rtlil; frozen final binary)

- Exit 0.
- probe: `regressions=0 conversions=36 changes=0 only-fresh=45`. The fresh rows are this
  pass's cases. The conversions are:
  - the 35 census cases (predicted);
  - v11u541repro/cases/TP/tp11_nonansi (STRICT_NOTEQUAL line -> EQUAL). This one was not
    predicted. It is a non-ANSI `input T [N-1:0] i` with a struct override, and the variable
    is now located at the port-list name (the `tpDimDeclIsVar627` arm).
- surelog: `regressions=0 conversions=0`.
- uhdm2rtlil: `regressions=0 conversions=4`: packed_array_struct and packed_struct_array_fifo,
  default and testflags (predicted).

## Content scan against the base's control sweep

134 rows moved in content. Of these, 45 are only in this sweep (the new cases) and 40 are
the conversions. The 49 that remain are open rows:

- ApbSlave (2); MiniAmiq, SeqDriver, SimpleUVM (2 each); Scoreboard (default only); the ibex
  rows and prim_lfsr_perm (both modes). That is 45 rows. The pristine binary rerun on each
  row's own command line reads STRICT_EQUAL to the gate's database
  (`uhdm-strictcmp --canon-fullname 2`). The difference is the checkout path, so this pass did
  not touch them.
- struct_member_typeparam_array (both modes): moves toward golden. The port `arr_i` is now
  golden's `packed_array_var` with the `packed_array_typespec` 23:12-23:27. The dump diff
  against golden goes from 323 to 179 lines (cell run). The row stays open on the member
  refs' full names and a folded bound (other causes).
- relayed_typeparam_dependent_default (both modes): moves toward golden. `map_i` becomes
  `packed_array_var`, with golden's count (11). The dump diff goes from 404 to 248 lines.
  The row stays open on the logic stand-in default (another cause).
