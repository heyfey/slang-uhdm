# v11u571repro: adversarial verification of pass 571

Verdict: **ACCEPT-WITH-FIX**. Both laws reproduce; § unvaluedSelectWriteKeepsCall571
broke eight pristine-EQUAL cells (a select write to an unpacked array) and
§ caseItemXzKeepsCall571 claimed a keep where golden folds on two shapes the
implementer did not vary (a formal written before the case; a signed actual
sign-extended into a wider formal). Two verifier fixes, each switched.

Base 1bbe95718 (the pushed branch head: the implementer's base f3244d819 has the
same source). Matrix slang v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71.
Direction in every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict
differs; NOT_EQUAL = uhdm-cmp differs.

## Reproduction

- The patch applies to 1bbe95718 as it is; the patched build has the md5 of the
  implementer's frozen binary (22abe6d9...).
- Implementer grid (21 case dirs, tests/probe and tools/probe r11u571repro CZ and
  SW): every cell of the README table reproduces (12 STRICT_NE / NOT_EQUAL ->
  EQUAL, 4 controls EQUAL unchanged, 4 residues NOT_EQUAL unchanged, cz10
  NOT_EQUAL -> EQUAL).

## Surelog's evaluator, read again

- `get_value` (UHDM templates/ExprEval.cpp:2156-2264) is entered with the
  caller's `invalidValue`; once it is true the parse is skipped and 0 returned,
  so in the `case_stmt` arm (:8099-8123) the flag stays set for every later
  item, and the arm of an equal item runs `evalStmt`, which returns at once
  (:8094-8096). The law's "poisoned once an x/z/? item is reached before the
  equal item" is Surelog's behaviour, including a case value of 0 (CA a23).
- evalStmt's assignment arm is `invalidValue = setValueInInstance(...)`
  (:8176-8178): the RETURN of setValueInInstance becomes the flag. Its
  bit_select arm reads the index with `get_uvalue` (setting the flag), but for
  an `array_var` object it stores the element and `return false` (:7650-7672),
  as for a local of array typespec (:7793-7811) and for a parameter's
  array_expr (:7632-7639): the bad index is forgotten and the run goes on. A
  slice write's Rhs is an array, which reduces to no value: the
  "Rhs unvalued" branch (:7354-7392) runs and no index is read.

## What broke and the fixes

| fix | switch | cells | what |
|---|---|---|---|
| unpacked root | `R11V571_UNPACKED_OFF` | SB b10 b22 b24 b25 b26 b27 b28: pristine EQUAL, patched NOT_EQUAL (call kept / literal unstamped, golden folds 8'd5 and stamps) | a select write whose root is an unpacked array (fixed, dynamic, queue, associative; element or slice) does not poison the fold (`constCallFold`) nor stop the Emu497 run; src/ModuleEmit.cpp and src/TaskFuncEmit.cpp |
| case value | `R11V571_CASECOND_OFF` | CA a26 (golden folds `k = 8'b1; casez (k)` to the first arm, patched keeps), a13 (golden matches `8'hFF` with `f(8'sb11111111)` into an `int` formal, patched keeps): pristine NOT_EQUAL (the fold-literal residue), patched NOT_EQUAL further away | no claim when an expression statement before the case writes a formal (assignment or ++/--); the case value is read from the UNCONVERTED case expression (Surelog compares the int64 of the reduced expression at its own width, never extended to the items' common type: a27 `logic signed [3:0]` formal bound to 4'b1111 misses `8'sb11111111`, golden keeps); the case expression must be a formal, a select of one with literal bounds, or a concatenation of those; no claim when a formal it reads is bound to a narrower signed actual |

After the fixes every attack cell is either the law working, a residue, or
pristine bytes.

## Attack grid (golden = Surelog v1.92; pristine = 1bbe95718; verified = this tree)

Gate cases: tests/probe/v11u571repro/cases/{CA,SB} (EQUAL or STRICT_NE on the
verified binary, each with a LAW file). NOT_EQUAL evidence:
tools/probe/v11u571repro/cases. Driver: `grid2.sh <work> <pristine bin>
<verified bin> <case dir>...`.

§ caseItemXzKeepsCall571 (CA):

| cell | shape | pristine | patched | verified |
|---|---|---|---|---|
| a01 | `case () inside`, z item second | STRICT_NE | EQUAL | EQUAL |
| a02 | `unique casez`, `8'b?0000000` | STRICT_NE | EQUAL | EQUAL |
| a03 (tools) | z item after the equal item, arms return | NOT_EQUAL | NOT_EQUAL same bytes | same |
| a04 | item list `a, 8'bx0000000, b` | STRICT_NE | EQUAL | EQUAL |
| a05 | a parameter item first | STRICT_NE | same bytes (abstains) | same |
| a06 | `default` before the z item | STRICT_NE | EQUAL | EQUAL |
| a07 | z item in a nested case | STRICT_NE | same bytes (abstains) | same |
| a08 | case expression `{a, b}` | STRICT_NE | EQUAL | EQUAL |
| a09 | case expression `k[7:4]` | STRICT_NE | EQUAL | EQUAL |
| a10 | actuals `{A, B}`, `A + B` of parameters | STRICT_NE | EQUAL | EQUAL |
| a11 | one actual a port | EQUAL | same bytes | same |
| a12 (tools) | `[3:0]` formal, `f(8'hFF)`, item `8'hFF` | NOT_EQUAL | NOT_EQUAL, call kept as golden | same |
| a13 (tools) | `f(8'sb11111111)` into `int` | NOT_EQUAL | NOT_EQUAL, keeps (golden folds) | pristine bytes |
| a14 | `8'hx0`, `6'oz0`, casex `4'b?111` | STRICT_NE | EQUAL | EQUAL |
| a15 | `4'dx`, `'x` | STRICT_NE | same bytes (abstains; residue) | same |
| a16, a17 (tools) | `4'b1zzz` reads 1; one matching and one poisoned call | NOT_EQUAL | NOT_EQUAL, the poisoned call kept as golden | same |
| a18 (tools) | net initializer, port connection | NOT_EQUAL | same bytes | same |
| a19 (tools) | localparam, range bound, generate condition | NOT_EQUAL | same bytes | same |
| a20 | child module, generate-for function | NOT_EQUAL | EQUAL | EQUAL |
| a21 | declaration with initializer before | STRICT_NE | EQUAL | EQUAL |
| a22 | `8'd1 + 8'd2` item first | STRICT_NE | same bytes (abstains) | same |
| a23 | case value 0 | STRICT_NE | EQUAL | EQUAL |
| a24 | unsized items, `'bz0` after the match | STRICT_NE file | same bytes | same |
| a25 | signed items `8'sbz0000000` | STRICT_NE | EQUAL | EQUAL |
| a26 (tools) | formal written before the case | NOT_EQUAL | NOT_EQUAL, keeps (golden folds) | pristine bytes |
| a27 (tools) | signed formal, wide signed item | NOT_EQUAL | NOT_EQUAL, call kept as golden | same as patched |

The law reaches only the two cont_assign keep lists: in a parameter, a range
bound, a generate condition, a net initializer and a port connection
(a18, a19) its switch changes no byte; those sites are pre-existing
NOT_EQUAL residues.

§ unvaluedSelectWriteKeepsCall571 (SB, `assign y = f(port)`):

| cell | shape | pristine | patched | verified |
|---|---|---|---|---|
| b01 b02 b03 b19 b20 (tools) | write to a select of the return variable | NOT_EQUAL | NOT_EQUAL (b20: `8'd7` no longer stamped, as golden) | same as patched |
| b04 | constant part select = unvalued, then a whole write | EQUAL | same bytes | same |
| b05 | index a local never assigned | NOT_EQUAL | STRICT_NE | STRICT_NE |
| b06 b07 (tools) | index a constant formal; write in a branch not taken | NOT_EQUAL | same bytes | same |
| b08 b09 | write in a loop | EQUAL | same bytes | same |
| b10 b24 | unpacked element, unvalued index | EQUAL | **NOT_EQUAL** | EQUAL (pristine bytes) |
| b22 | unpacked slice `arr[off+:2] = src` | EQUAL | **NOT_EQUAL** | EQUAL |
| b25 b26 b27 | queue, dynamic, associative element | EQUAL | **NOT_EQUAL** | EQUAL |
| b28 | element of `[2][4]` | EQUAL | **NOT_EQUAL** | EQUAL |
| b21 | unpacked element = unvalued, other element read | EQUAL | same bytes | same |
| b23 | queue with `push_back` first | STRICT_NE | EQUAL | STRICT_NE (pristine bytes: golden keeps because of the method call, not the index) |
| b11 b12 (tools) | member write, select of a select | NOT_EQUAL | same bytes | same |
| b13 | `be[off] \|= 1'b1` | STRICT_NE | EQUAL | EQUAL |
| b14 | return variable set, then the bad write | EQUAL | same bytes | same |
| b15 | `be[off-:2]` | STRICT_NE | EQUAL | EQUAL |
| b17 b18 | generate-scope call; unvalued write then copied | EQUAL | same bytes | same |
| b29 (tools) | unpacked element read back | NOT_EQUAL | same bytes | same |

(A function with an output argument called from a continuous assignment is
rejected by slang: out of scope.)

## Switch-off identity

On all 76 case databases of both grids (implementer's 21, this pass's 55):
`R11U571_OFF=1` and `R11U571_CASEXZ_OFF=1 R11U571_SELWRITE_OFF=1` write the
pristine binary's bytes; `R11V571_OFF=1` and `R11V571_CASECOND_OFF=1
R11V571_UNPACKED_OFF=1` write the implementer's binary's bytes.

## Residues

- a13, a26: golden folds to the arm's literal; ours folds unlocated (the
  implementer's cz02 fold-literal residue).
- a15 (`4'dx`, `'x` items: golden keeps, the law abstains), a05, a07, a22
  (an item or nested case the scan does not model): STRICT_NE `type`.
- b05: STRICT_NE after the law (index a never-assigned local).
- b01-b03, b19, b20: the return variable's select write (golden lists the
  ref_obj's actual as the indexed_part_select; ours the logic_var).

No independent verifier other than this pass ran.
