# Pass 671 (r11u671repro): selects of packed parameters and arrays

Base 7225cf231 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer's record; no independent verifier has run on this pass yet.
Direction in every diff: golden (Surelog) first, ours second.

## Table by cause (the eight targets, both modes)

Distances are object keys golden and the base do not share (default mode).
Every row reads the same cause in the default and the test-flags mode.

| Test (keys) | What differs, where | Cause | Taken |
|---|---|---|---|
| unit_scope_param_slice (14) | (1) `RST_VAL[ZERO_BITS +: RO_BITS]` inside a concatenation in an if-generate block's continuous assignment, elaborated view: golden keeps the two ref_obj, ours folded them to constants | the generate-scope part-select bound fold folds a parameter of the compilation unit | yes: `§ unitParamBoundKeepsRef671` |
| | (2) two ref_typespec of the bound clone of `output logic [31:ZERO_BITS] y`: golden nameless, ours `work@...y` | the clone stored the declaration's name where Surelog lets UHDM name the reference from its parent chain | yes: `§ unitBoundRefNameFromChain671`; with (1) STRICT_EQUAL d/t |
| param_packed_2d_elem_select_int_typespec (20) | (1) the int_typespec of `parameter [els_p-1:0][19:0] base_addr_p`: golden spans `[els_p-1:0]` and holds two ranges, ours spanned both dimensions with one range | the untyped parameter's typespec is located at the first dimension and carries every dimension | yes: ``implicitParamTsFirstDim671`` |
| | (2) `wire addr_match = addr inside {base_addr_p[i]}` in a loop generate block, default view: golden's `addr` is unbound, ours bound to the port | a generate block's net-declaration initializer binds only the block's nets | yes: `§ genNdaBindsBlockOnly671`; with (1) STRICT_EQUAL d/t |
| func_const_table_packed_elem_select (23) | (1) top package `RndCnstRandPermDefault` passed bare to `perm_data` in a continuous assignment: golden's top-package parameter ref_typespec points at the formal's typespec (`rand_perm_t` 15:5), ours at the declaration's | ExprEval::evalFunc re-types the argument (the module-parameter case is pass 232's law); proven on grid `fc` (f01/f02, f01/f06, f01/f08, f07/f12) | written and WITHDRAWN: re-pointing the reference left the parameter's own typespec (8 objects golden reaches) unreached in every fc cell; not landed |
| | (2) the per-reference copy of `rand_perm_t` in the package function's formal: `$clog2(RandWidth)`'s argument ref golden unbound, ours bound to RandWidth's Rhs (grid `cl` c01/c02 against c03) | not located: no switch of any pass (R11U and R11V, 1 to 671) moves it, so the base itself binds it | no |
| elem_copy_field_write_alias (21) | `'{default: P}` with a struct parameter `P = '0` into an unpacked array of struct: golden re-types P's shared value constant by a fresh struct_typespec clone (grid `sc` s03/s05 against s01/s04) | a deep typespec clone at the pattern | no (time) |
| port_default_pattern_unpacked_array (20) | elaborated port actual `'{default: v}` into an unpacked array port: golden a constant `8'd0` when v is zero, `8'd255` for any other v (grid `pd`, p00 to p08), ours the operation; inside a generate scope ours writes a reference named by the pattern text | Surelog's pattern fold of a port actual | no (time) |
| packed_func_formal_elem_width (22) | `SUB[i]` of `bit [N-1:0][15:0]` valued by a function call: golden folds to unlocated 16-bit constants (pass 520's element-width and initializer abstentions plus a function evaluation) | function evaluation of a parameter value | no |
| unpacked_elem_packed_row_select (26) | extra continuous-assignment clones, `sheet_t` typespec copies, part-select parents | several; pass 636 left it | no |
| packed_param_ascending_inner_select (12) | `ROW = P[1]` gives `1'b1` through an unlocated logic_typespec `[1:65535]` | Surelog quirk (pass 651 left it) | no |

Shared causes: the unlocated first-dimension logic_typespec of a packed
parameter's value (packed_param_ascending_inner_select, and every `is`
cell whose parameter keeps its own default) is one cause; it is not
modelled.

## The laws

### § unitParamBoundKeepsRef671 (R11U671_UNITBOUND_OFF), src/ExprEmit.cpp

The if-generate part-select bound fold (the arm under `genCaLhsParamFold`
and `inPsBound`) folds a parameter of the instance; a parameter declared
in the compilation unit is not one, and golden keeps the definition's
ref_obj there. Abstains when the select is the whole right-hand side:
golden then binds the reference to the parameter (u11, u12) or folds the
whole select of a parameter (u08); the base's fold stays. The whole-side
test reads the right-hand side ModuleEmit hands over (`caRhs671`).

### `implicitParamTsFirstDim671` (R11U671_IMPFIRSTDIM_OFF), src/ParamEmit.cpp (two sites) -- dropped at the rebase onto pass 677: its § untypedMultiDimRanges677 (R11U677_MULTIDIMRANGES_OFF) writes the same span and ranges, and the cases below are its cases now (tools/probe/v11u671repro/README.md, section Rebase)

An untyped parameter with two or more packed dimensions and no signing
keyword: the int_typespec spans the first `[..]` only (Surelog locates the
implicit type at its first child), and every dimension is a range of it,
each at its own brackets.

### § genNdaBindsBlockOnly671 (R11U671_GENNDABIND_OFF), src/ModuleEmit.cpp

Default view only: a generate block's net-declaration initializer binds
the nets the block declares and nothing else (ports, module nets and
variables, nets of an enclosing block stay unbound). The --elabuhdm view
reads equal on the base and is left alone. Abstains when the initializer calls a
system function (`$size(bp)`, `$bits(a)`): golden binds the module object
a call argument names. The first gate run without this abstention read
six probe regressions (r11u228repro PS/p04, r11u233verify B/b05 and S/s19,
v11u223repro S/s04_iface_gen, v11u228repro FB/b04 and FS/s05, all
`$size` of a module bit vector or port in a generate block's net
initializer); the gate was stopped, the abstention added, the six read
equal again, and the gate below is the run on the fixed binary.

### § unitBoundRefNameFromChain671 (R11U671_UNITREFCHAIN_OFF), src/TypeEmit.cpp

The ref_typespec of pass 520's bound clone (a compilation-unit parameter
as a packed bound of a module net or variable) stores no full name. UHDM's
getter names a reference from its parent chain
(`BaseClass::ComputeFullName`, scripts/classes.py of UHDM): the typespec a
variable owns reads `work@dut.v` as before, the ownerless typespec of a
port or of a declaration a continuous assignment makes a net reads none.

Clauses and pairs: `CLAUSES` beside this file.

## Grid

Cases under `tests/probe/r11u671repro/cases` (STRICT_EQUAL both modes on
the final binary) and `tools/probe/r11u671repro/cases` (residues and the
survey of the causes not taken). 166 cells, each in both modes, base and
final binary against golden (default / elaborated):

| Law (grids) | Cells | Moved | Equal before | Equal after | Equal cell lost | Reached object neither golden nor base has |
|---|---|---|---|---|---|---|
| unitParamBoundKeepsRef671 (ug, us, ax a01-a10) | 42 | 13 / 13 | 19 / 21 | 32 / 33 | 0 | 0 |
| implicitParamTsFirstDim671 (is, ax e01-e04) | 28 | 23 / 23 | 4 / 4 | 7 / 7 | 0 | 0 |
| genNdaBindsBlockOnly671 (nb, nd, ax c01-c05) | 30 | 25 / 8 | 3 / 21 | 18 / 21 | 0 | 0 |
| unitBoundRefNameFromChain671 (uq, up, ax f01-f08) | 24 | 13 / 13 | 6 / 6 | 19 / 19 | 0 | 0 |
| no law (fc, cl, hp, sc, pd, ax d01-d04: survey of the causes not taken) | 42 | 0 / 0 | 22 / 23 | 22 / 23 | 0 | 0 |

Every run of both binaries exits 0 in both modes. No cell that was
STRICT_EQUAL on the base leaves it; no cell's dump stands further from
golden than the base's (the withdrawn law did in the `fc` cells: the
reason it was withdrawn).

Unreached objects (unreach, golden / base / ours), structural cells:

| Cell | default | elaborated |
|---|---|---|
| ax a01 module twice | 0 / 4 / 0 | 0 / 29 / 43 |
| ax a02 instance array | 0 / 11 / 7 | 0 / 61 / 79 |
| ax a03 chain of three | 0 / 2 / 0 | 0 / 32 / 39 |
| ax a07 generate-for of 3 | 0 / 7 / 7 | 0 / 47 / 47 |
| ax c01 instance array | 0 / 7 / 7 | 0 / 59 / 59 |
| ax c02 chain of three | 0 / 0 / 0 | 0 / 30 / 30 |
| ax c03 generate-for of 3 | 0 / 7 / 7 | 0 / 14 / 14 |
| nb b16 module twice | 0 / 0 / 0 | 0 / 25 / 25 |
| ax e01 module twice | 0 / 4 / 7 | 0 / 20 / 23 |
| ax e02 generate-for of 3 | 0 / 7 / 7 | 0 / 11 / 11 |
| ax f01 module twice | 0 / 0 / 0 | 0 / 18 / 18 |
| ax f02 instance array | 0 / 7 / 7 | 0 / 32 / 32 |
| ax f03 chain of three | 0 / 0 / 0 | 0 / 13 / 13 |
| ax f05 generate-for of 3 | 0 / 3 / 3 | 0 / 12 / 12 |

The elaborated rise of law A is the definition copy of the kept
references (the elaborated view re-emits the scope); law B's rise is the
added ranges on the base's own unreached int_typespec. Pass 669 collects
both.

## Predicted movers of the gate (probe, surelog, uhdm2rtlil)

- uhdm2rtlil: unit_scope_param_slice and
  param_packed_2d_elem_select_int_typespec convert, default and testflags.
- probe: the 76 new cases read EQUAL (new rows); no existing case moves.
- surelog: no row changes status. Content may move in rows with a
  compilation-unit parameter as a packed bound of a port or an assigned
  net, an untyped multi-dimensional parameter, or a generate block's
  net-declaration initializer.

## Residues

- func_const_table_packed_elem_select: the two causes above (the
  withdrawn re-typing, the bound `$clog2` argument of a typedef copy).
- The four targets not taken (causes in the table).
- `is` cells reading the parameter's own default value: the unlocated
  first-dimension logic_typespec on the value constant.
- ug u08, u11, u12 (whole right-hand side): golden binds or folds; the
  law abstains.
- nb b11 (a block variable), b12 (bare port initializer, depth), b17 (a
  port read beside a system call: the law abstains), ax c05.

## Switch-off identity

Two probe sweeps (tests/sweep.sh --corpus probe): the base binary, and the
final binary with `R11U671_OFF=1`. The 49939 databases both runs wrote are
byte-identical, and the two probe.csv files read the same status on every
case (the only line apart is nb/b18_modbit_size, a case added after the
base run, EQUAL in the switch-off run as on the base).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

    probe       regressions=0 conversions=4 changes=0 only-fresh=76 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0

uhdm2rtlil conversions (CMP_NOTEQUAL -> CMP_EQUAL, strict equal):
param_packed_2d_elem_select_int_typespec and unit_scope_param_slice, default
and testflags, as predicted. Probe conversions, all STRICT_NOTEQUAL
fullname -> EQUAL and not predicted: r11u113repro grid/b/b26_unit_ius,
v11u520repro U/u01_port and U/u19_used, v11u581repro X/x02_port_both. Each
is a compilation-unit parameter as a packed bound whose ref name golden
computes from the chain (§ unitBoundRefNameFromChain671). The prediction
"no existing case moves" missed them.

An earlier gate run on a binary without the system-call abstention of
§ genNdaBindsBlockOnly671 read six probe regressions (see that law). That run
was stopped after its probe stage. The run above is on the fixed binary.

## Content scan (against the control sweep of the base)

`scripts/content_scan.sh` named 132 pairs. The control was swept in another
checkout, so a file path held in a string constant (`$error` arguments,
file macros) differs in every row that has one. Each moved suite row was
therefore run again with the base binary in this checkout and compared with
the gate's database (`uhdm-strictcmp --canon-fullname 2`):

- 45 suite pairs read equal (ibex_* rows, prim_lfsr_perm, MiniAmiq, SeqDriver,
  SimpleUVM, Scoreboard, ApbSlave). Tnoc (canon overflow) is byte-identical.
  All of these are checkout-path noise.
- unit_scope_param_slice and param_packed_2d_elem_select_int_typespec
  (4 pairs): the conversions.
- WildcardConcatExtend, default and testflags (open, CMP_NOTEQUAL before and
  after): `implicitParamTsFirstDim671` fires on
  `parameter [els_p-1:0][reg_addr_width_p-1:0] base_addr_p`. The typespec
  now has golden's span 6:28-6:39 and both dimension ranges, as golden does
  (the dump diff against golden goes from 195 lines to 56). The divergence
  left is the fold of the wildcard literal (`{64'b????...}` folded to
  `z`), another cause.
- probe: the four conversions; r11u123canon t07 RAW_STRICT_EQUAL;
  r11u426repro UR/ur22 (open, STRICT_NOTEQUAL type before and after). There,
  the ref_typespec of a unit-parameter bound inside a typedef copy hung on
  net `w` lost its stored name `work@test.w`, and the chain now gives
  `work@test.w.pk_t`. Golden reads `pk_t` (its typespec has another
  parent). This is a lateral move: both names are wrong, and it comes from the
  typespec's parent, the row's open cause.
