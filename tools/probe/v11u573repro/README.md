# v11u573repro — verifier of pass 573 (r11u573repro)

Verifier pass 573. Base 7d8ba1444 (passes 571 and 572 landed; slang v12.2, Surelog and UHDM
v1.92, uhdm2rtlil v0.71). Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL.

## Verdict: ACCEPT-WITH-FIX

§ pkgStructCallRefFolds573 is accepted as is. § elabParamCallFoldsPoison573 is accepted with one
fix: it dropped the whole older poison model, but Surelog v1.92 still gives up on part of it.
The fix is § partSelectStillPoisons573 (switch `R11V573_PARTSEL_OFF`).

## Why v1.92 folds where the older Surelog did not (source)

The poison model (`subroutinePoisonsEvalFunc`, r10rgg8 / r10rgg12, § elabParamCallCmpPoison12)
was measured before UHDM c756248 (the Surelog v1.87 pin). In that evaluator a bit-select of a
function formal or local read in an operator context resolved through `getObject`, which handed
back the io_decl or the variable declaration. Neither one is a constant, so the read was not
handled and the whole right-hand side was marked invalid. Two UHDM commits between that pin and
v1.92 (both are ancestors of the v1.92 UHDM b14e42d) changed this:

- 99071e8 (2026-08-24, "fold pattern values against declared geometry"): a FORMAL (io_decl)
  read in the bit_select arm resolves through the value store (`getValue`).
- 3e54aa9 (2026-09-01, "frame-correct reads and compound writes in function evaluation"): a
  function LOCAL (`variables`) does the same.

v1.92 source: third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:6755-6766 (the
`uhdmbit_select` arm of reduceExpr). The same change was NOT made in the part_select arm
(:6921-6934), the indexed_part_select arm (:6964-6977) or the var_select arm (:7015-7026). Those
arms still take getObject's io_decl or variable, find no constant and leave the select
unreduced, so the operator around it still makes the value invalid.

## Every poison shape on v1.92 (golden grid; module `localparam int P = f(SUB)`, a range `[P-1:0]`)

| case | shape (a select of a function-scope value) | golden P (elab) | pristine | implementer | verified |
|---|---|---|---|---|---|
| a01/c01 | under `*` | constant 6 | call | constant 6 | constant 6 (EQUAL) |
| a02/c02 | under binary `-` | constant INT:29 | call | UINT:29 | UINT:29 (residue: INT/UINT) |
| a03/c03 | under `<<` | 6 | call | 6 | 6 (EQUAL) |
| a04/c04 | under `!` | 2 | call | 2 | 2 (EQUAL) |
| a05/c05 | under reduction `\|` | 2 | call | 2 | 2 (EQUAL) |
| a06/c06 | under `\|` | 19 | call | 19 | 19 (EQUAL) |
| a07/c07 | under `^` | 5 | call | 5 | 5 (EQUAL) |
| a08/c08 | under `\|\|` | 2 | call | 2 | 2 (EQUAL) |
| a10/c10 | in a ternary arm | 3 | call | 3 | 3 (EQUAL) |
| a11/c11 | as the index of another select | 2 | call | 2 | 2 (EQUAL) |
| a15/c15 | `a.v[i]`, member of a struct formal | 2 | call | 2 | 2 (residue elsewhere) |
| a16/c16 | unpacked array formal `int a[4]` | UINT:2 | call | BIN 32'b..10 | BIN (residue: encoding) |
| a18/c18 | bit of a 1-D formal | 2 | call | 2 | 2 (EQUAL) |
| a20/c20 | po01's body, untyped localparam | 2 | call | 2 | 2 (EQUAL) |
| a21/c21 | local copy under `*` | 6 | call | 6 | 6 (EQUAL) |
| a12/c12, d12 | `a[i][3:0]` part-select of a formal element | **keeps the call** | call | constant 2 | call |
| a13/c13, d13 | `a[i*8 +: 8]` indexed part-select of a formal | **keeps** | call | constant 2 | call (d13 EQUAL) |
| a14/c14, d14 | `a[7:0]` constant part-select of a formal | **keeps** | call | constant 3 | call (d14 EQUAL) |
| a23/c23, d23 | `b[7:0]` part-select of a local | **keeps** | call | constant 3 | call (d23 EQUAL) |
| a24/c24, d24 | `a[i][0]`, two indices on a formal | **keeps** | call | constant 2 | call |
| a25/c25, d25 | `b[i*8 +: 8]` indexed part-select of a local | **keeps** | call | constant 2 | call (d25 EQUAL) |
| a09, a17, a19, a22 | if / case / while condition, return (not in the old model) | fold | fold | fold | fold |

The golden values are all correct. For the six "keeps" rows the implementer's binary folded
where golden keeps the call, and the range bound reading P became a constant where golden has
`operation(func_call - 1)`. With a decimal argument (d13, d14, d23, d25) these cases are EQUAL on
pristine, NOT_EQUAL on the implementer's binary, and EQUAL on the verified binary. These are the
breaks. The d12/d24 variants (2-D formals) are NOT_EQUAL on every binary: their residue is the
argument constant's encoding.

## The fix — § partSelectStillPoisons573 (R11V573_PARTSEL_OFF), src/ParamEmit.cpp

`poisonsEvalFunc` / `stmtPoisonsEvalFunc` / `subroutinePoisonsEvalFunc` take a `v192` flag.
With the flag set, a poisoned single-index select of a formal or local is no longer poison. A
part-select, an indexed part-select, or a select whose base is itself a select (two or more
indices) of a formal or local still poisons. `subroutineStillPoisons573` is that test. Both
sites of § elabParamCallFoldsPoison573 (the `csub9` fold gate and `elabParamCallSymbolic`) now
abstain when it holds. With `R11V573_PARTSEL_OFF` the implementer's bytes come back; with
`R11U573_PARAMPOISON_OFF` (or `R11U573_OFF`) pristine's bytes come back.

## Reproduction (verified binary, filtered harness, base 7d8ba1444)

StructParamConstFunction and pkg_struct_param_const_function (both modes) CMP_EQUAL;
FuncInModule (both modes) STRICT_NOTEQUAL line(1); MultiDimParamFuncCall, Rggen,
const_func_case_chain, func_upto, packed_func_formal_elem_width and
pkg_struct_param_default_const_function stay CMP_NOTEQUAL. All match the implementer's report.
On the 29 case directories of r11u573repro (tests and tools), the verdicts match the
implementer's table. With `R11U573_OFF`, with both law switches, and with both law switches plus
`R11V573_PARTSEL_OFF`, the verified binary writes pristine's bytes on all 29.

## Moved rows, object by object

`blockdiff.py` compares the uhdm-dump blocks of golden / pristine / verified as multisets. A
golden block that pristine matched and the verified binary does not would be newly wrong.

| row | golden blocks matched pristine -> verified | newly wrong |
|---|---|---|
| MultiDimParamFuncCall default / testflags | 294 -> 297 / 209 -> 218 | 0 / 0 |
| const_func_case_chain default / testflags | 369 -> 372 / 289 -> 292 | 0 / 0 |
| func_upto default / testflags | 97033 = 97033 / 96953 = 96953 | 0 / 0 |
| packed_func_formal_elem_width d / t | 291 -> 293 / 211 -> 213 | 0 / 0 |
| StructParamConstFunction d | 365 -> 390 | 0 |
| pkg_struct_param_const_function d | 356 -> 381 | 0 |
| pkg_struct_param_default_const_function t | 279 -> 304 | 0 |
| FuncInModule d / t | 239 = 239 / 157 = 157 | 1 / 1: a lone `vpiSigned:1` split block (the block cut), not an object |
| Rggen default | 129988 -> 129997 | 4: one lone `int_typespec` header line (the line residue) |
| Rggen testflags | 170376 -> 170243 | 146: lone field lines of the 24 `get_next_n` function objects pristine wrote; golden has none, and neither has the verified binary (see below) |

Rggen testflags: golden lists 0 `get_next_n` function objects, pristine 24, verified 0.
`get_next_n` func_call objects: golden 2, pristine 91, verified 2. The block count drops only
because those generic lines had matched other functions' blocks. It is a move toward golden.

func_upto (`C_CONST = F(A_CONST, B_CONST)`, 4289 param_assigns): golden has 4288 constants and
1 call (the definition), pristine 3776 and 513, verified 4288 and 1. The values agree
numerically on every instance. In 512 instances golden writes `BIN:<3 bits>` where ours writes
`UINT:<n>` (these are the 512 instances the old model kept). This is a residue (encoding), not a
wrong value. The old comment at ParamEmit.cpp:2969 ("512 of 2144 instances where Surelog keeps
the func_call") describes the older Surelog.

A sample of 12 old rggen cells (r2_rggen, r2_chain3, one_p1_n4…, top_p2_n4…_2ts, m_sat_13x,
p_noarg_n8, s_sat_n4, v3_retlast, v8_postzero, w_two_ctx_order, y_one_consumer_PA,
v_iface_chain): no golden object newly wrong. 6 cells go NOT_EQUAL -> STRICT_NOTEQUAL. The
verified binary writes the same bytes as the implementer's on all 301 case directories of the
rggen and r11u573 probe passes (my fix touches none of them).

## § pkgStructCallRefFolds573 attack (cases/SP and tools cases)

| case | axis | pristine | verified |
|---|---|---|---|
| b01_nested | nested struct member | NOT_EQUAL | EQUAL |
| b02_enum_member | enum member | NOT_EQUAL | EQUAL |
| b07_two_readers | two modules read one package parameter | NOT_EQUAL | EQUAL |
| b11_positional | positional pattern | NOT_EQUAL | EQUAL |
| b12_body_localparam | child body localparam | NOT_EQUAL | EQUAL |
| b13_w66 / b14_w65 | 66 / 65 bits | NOT_EQUAL | EQUAL |
| b15_default_pattern | `'{a: x, default: ..}` | NOT_EQUAL | EQUAL |
| b18_arg_pkgparam | the argument is a package parameter | NOT_EQUAL | EQUAL |
| b19_w64 (tools) | 64 bits: the law abstains | NOT_EQUAL | pristine bytes |
| b04 / b05 (tools) | concatenation / cast return: abstains | NOT_EQUAL | pristine bytes |
| b03 (tools) | function in another package | NOT_EQUAL | NOT_EQUAL, head later (a typedef alias typespec) |
| b06 (tools) | untyped module parameter | NOT_EQUAL | NOT_EQUAL, same head (int_typespec range) |
| b08 / b09 (tools) | override by a call / by `p::DD` | NOT_EQUAL | NOT_EQUAL, head later: golden BIN `130'b..`, ours the wide HEX (the override arm takes bare references only) |
| b10 (tools) | generate condition + `assign o = C.d` | NOT_EQUAL | NOT_EQUAL, head later: the member-read residue (sp14) |
| b16 / b17 (tools) | two instances, override by localparam / direct-call port default | NOT_EQUAL | NOT_EQUAL, head later / same; dump diff to golden smaller |

No break was found.

## The `line` residue (FuncInModule, the 29 rggen cells): decoded, not landed

Golden binds the folded constant to the function local `int next_n`. That is
§ typedParamFoldTs519 (src/TaskFuncEmit.cpp:13940), which needs the Emu497 replay to reach the
value. Trace on r2_rggen: no `§ typedParamFoldTs519` line. Bisection: the replay abstains
because f3's loop condition `i < N` reads a module parameter. `Emu497::pureExpr` lets a
condition read no parameter (params = false; law 497 golden d01, c08, measured on `if`
conditions). tests/probe/v11u573repro/cases/PF/m02_loop_bound_literal is r2_rggen with `i < 4`:
STRICT_EQUAL on the verified binary. The next hypothesis: a for-loop stop condition that reads a
module parameter is pure for the replay (Surelog evaluated it: golden binds `next_n`). This needs
a grid against 497's d01/c08 before landing; it was not landed here. If it holds, it would close
FuncInModule (2 rows) and the 29 cells.

## Residues (tools/probe/v11u573repro/cases)

c02 (golden INT for `acc + 8 - x`, ours UINT), c16 (unpacked-array formal: golden UINT, ours
BIN), c12/c24/d12/d24 (2-D formal: the argument constant's encoding), c13/c14/c23/c25 (a HEX
argument: golden HEX, ours BIN/UINT, as on pristine), c15, c19, c22, a26 (golden writes the body's
`32'(a[i*8 +: 8])` operation as P's Rhs), l01 (the call argument's typespec), b03-b10, b16, b17,
b19 (above).

## Drivers

`vgrid.sh <work> <case dir>...` (PRISTINE, PATCHED, SWITCHES), `blockdiff.py`, `newlywrong.sh`.

No machine path is named; scratch and binaries come from the environment.
