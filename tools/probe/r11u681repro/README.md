# Pass 681 (r11u681repro): an unpacked-array formal in the fold replay, a twin struct's reset

Implementer pass on base 133a5d9b1 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4).  Direction everywhere: LHS / golden = Surelog, RHS = ours.

## Table by cause (targets of the brief, both modes read on the base)

| test | what differs (golden vs ours) | where / view | cause | taken |
|---|---|---|---|---|
| Surelog ArrayExprFuncArg (0 keys, S) | 1 object: the `int_typespec` the folded `MAX_VADDR` constant's ref binds: golden the function's return `int unsigned` (25:17), ours the parameter's own (34:12) | elaborated param_assign of `top1`, both modes | the fold replay (typedParamFoldTs519's owner) stops at `if (SRC[i] > MAX_VADDR_CNT)`: an unpacked-array formal was never bound, the condition read an unset formal; the same body with a scalar formal (cases/E e11, e12) or without the `if` (e01, e08) was already equal | yes: § arrayFormalHoldsActual681 |
| uhdm2rtlil struct_arrayfield_nested_read (14, S) | 4 objects: the element ref of `entry_t [3:0] arr` in the type parameter `bundle_t`'s anonymous struct: golden full name `arr`, ours `work@dut.bundle_t.arr` (synthesized through the parent chain) | the type parameter's struct and its three readers, both modes | golden's struct is unparented: `assign b = flat_i;` resets the left side's typespec (typeParamStructLastNetParent273's decode, UhdmWriter::writeCont_assign); ours holds a TWIN copy of the struct for `b`, and 273 stands aside for twins, so the parameter's struct stayed at the type_parameter | yes: § twinLhsResetsTpStruct681 |
| struct_member_typeparam_array (18, C) | the range `N-1` of a member of a `localparam type` struct: golden an operation with `work@dut.bundle_t.arr.N`, ours folded; member ref names `work@dut.bundle_t.hdr` against `hdr` | header localparam type | the member-ref names are the same family as cases/C c07/c08 (golden names through the type_parameter chain, ours bare: a twin that is NOT reset); the folded bound is a second cause | no: the non-reset twin naming (c07, c08 residues) and the bound fold are not decoded |
| typeparam_relay_member_range (22, C) | golden substitutes `IdxWidth` by `2` in the port actual's hier_path part select (`r_i.b.id[2 - 1:0]`, its full names and a constant), ours keeps the `ref_obj` | elaborated port actual | value substitution of a localparam inside an instance's port actual hier_path; not decoded | no |
| instance_array_port_slice (25, C) | pass 662's ground (implicit `logic_net NUMWAYS`, a ref_obj kept in the array's actuals) | | not read further | no |
| genfor_local_unpacked_array_pattern_assign (12, C) | pass 674's grid U, not reduced | | not read further | no |
| genscope_fifo_dyn_write (12, C) | not decoded | | | no |
| ClassScopedClassTypedef (10, C), ClassScopedTypedefMember (18, C) | (1) `typedef CLS::T alias` inside a class: golden RENAMES the target's class_typespec (one object, listed in both classes); ours a fresh alias object; (2) the class type parameter's default `int` parented at the member `value` in golden, at the type_parameter in ours | class typedef listing | pass 672's two causes, the rename in three forms by target kind | no |
| MultiDimParamFuncCall (23, C) | not read beyond the brief | | | no |
| InterfaceTypedefAlias (22, C) | several causes (passes 164, 405) | | | no |
| net_whole_assign_genscope_inst (11, S) | not a line only: two int_typespecs swapped (the `Seed` parameter's against the function formal's), a `mask_t.W` operation golden keeps under the array typedef and parents of two constants in an indexed part select | instance in a generate-for | several causes, not decoded | no |
| FuncStruct (12, S) | a package function's constant: golden a bare cloned `sha_word_t` with an alias, ours the package's typedef | | pass 675's package-typedef clones per import | no |
| packed_typedef_elem_select (14, S) | names `p::ele_t` / `ele_t` swapped between two logic_typespecs, walk diverges | | not decoded | no |
| typeparam_default_twin_inst (18, S) | golden one logic typespec CLONE per instance `u0`, `u1` (parented at each instance's type_parameter, ref_obj named through it); ours one shared object | per-instance type parameter clone | a clone per instance, not decoded (pass 679's binary leaves it as the base) | no |

Shared causes: struct_arrayfield_nested_read and struct_member_typeparam_array
both stand on ours's twin copy of a type parameter's anonymous struct; only the
reset half (a whole continuous assignment) is taken here.

## Laws

### § arrayFormalHoldsActual681 (src/TaskFuncEmit.cpp, Emu497::runCall; switch R11U681_ARRAYFORMAL_OFF)

Golden's rule: Surelog's evalFunc binds every actual it can reduce to its
formal, an unpacked array's included (UHDM templates/ExprEval.cpp:8427-8470),
so a function folded into a parameter runs past a condition that reads an
element of an unpacked-array formal, takes the arm the element's value
selects, and the fold carries the typespec the value was stored under
(typedParamFoldTs519).  Ours bound integral actuals only; the condition read
an unset formal and the run stopped, leaving the parameter's own typespec on
the fold.  The law binds a fixed-size unpacked-array formal of integral
elements to its actual's constant value in a top-level replay call.

Clauses (CLAUSES): the arm the element's value selects is the one stamped
(cases/E e13 `SRC[1] > 2` stamps `7`, e14 `SRC[1] > 9` stamps `8`; both
residues for the value form, below); the condition reads the formal
(e10 equal now, e12 the scalar formal, equal on the base).  Abstentions, each
a residue: a nested call's array actual (e18), a pattern actual (e07,
evalFuncPatElemTs537's ground), a continuous assignment's call (e21), a
non-integral element type (e22).

### § twinLhsResetsTpStruct681 (src/UhdmExporter.cpp, typeParamStructLastNetParent273's walk; switch R11U681_TWINRESET_OFF)

Golden's rule (273's decode): writeCont_assign ends every continuous
assignment with `VpiParent(nullptr)` on the left side's typespec; a type
parameter's anonymous struct is ONE object in golden, so `assign b = ...` to a
signal of the type leaves it unparented, and every unnamed ref below it reads
its full name from the member chain alone (`arr`).  Ours builds a twin copy of
the struct for the signal when the struct's members name other parameters
(tpAggDefaultBindsAtParam541's path), and 273 stood aside for twins.  The
law: an elaborated continuous assignment whose whole left side binds a signal
holding a twin of the parameter's struct (same file, line, column) resets the
parameter's struct as 273 resets its own.

Clauses: a whole continuous assignment (c01) against a procedural one (c07,
golden keeps the struct at the type parameter) and against a member write
`assign b.hdr = ...` (c09, golden keeps it); a declaration initializer
`bundle_t b = f;` (c17, golden keeps it; the law does not fire).
Abstentions: a twin no whole assignment resets keeps 273's abstention (c07,
c08, c09, c17: golden names the members through the type_parameter chain on
both of ours's copies, a residue); a twin inside a generate-for scope (c14),
a union default (c15) and a `wire` net of the type (c18) differ for other
causes on the base and are left.

Objects: the law adds no object and removes none.  The parameter's struct
moves from key `struct_typespec ^type_parameter` to `struct_typespec ^-`, which
golden holds once; ours's twin already held that key, so the key reads 2
against golden's 1 (lcobjects `idnew=1` on cells c01 c02 c04 c05 c06 c10 c11
c12 c16 c18 c19): the twin is the base's surplus (total struct count 2 against
golden's 1 on the base and patched alike), not an object of this pass.

## Grid and coverage

Grids under tools/probe/r11u681repro/cases (residues) and
tests/probe/r11u681repro/cases (gate cases, strictly EQUAL in both modes on
the final binary); driver tools/probe/r11u681repro/grid.sh.

- E (array formal), 22 cells, both modes: golden differs from the base where
  the law acts in e03 e09 e10 e13 e14 e16 e17 e19 e20 (9 cells); the binary
  gets the fold typespec / stamp right in all 9 (e03 e09 e10 e19 e20 read
  EQUAL, e13 e14 e16 e17 stay CMP_FAIL for the value form `UINT:7` against
  ours `BIN:...111`, a pre-existing cause, with golden's missing objects down:
  go 2->1, 4->3, 2->1).  Cells with an object neither golden nor the base has:
  0.
- C (twin reset), 19 cells, both modes: golden differs from the base where
  the law acts in c01 c02 c04 c05 c06 c10 c11 c12 c16 c19 (10 cells); right in
  all 10 (c11 c12 elaborated keep the base's walk divergence at the
  type_parameter `entry_t`, the names are fixed).  New objects: 0.
- B (pattern-valued argument, Surelog rewrites the pattern's typespec): b01,
  b01m move one object toward golden (the fold's return typespec), stay
  CMP_FAIL; residues.

Switch-off identity: `R11U681_OFF=1`, and the two law switches together, give
the pristine binary's bytes (c01, c11, e10, e17 checked).

Target rows on the final binary: Surelog ArrayExprFuncArg default and
testflags STRICT_EQUAL; uhdm2rtlil struct_arrayfield_nested_read default and
testflags STRICT_EQUAL.  Pass 679's binary leaves struct_arrayfield_nested_read
as the base.

## Predicted movers (written before the gate)

Conversions: surelog ArrayExprFuncArg (default, testflags), uhdm2rtlil
struct_arrayfield_nested_read (default, testflags), and the new cases of
tests/probe/r11u681repro.  Possible CHANGE lines: open rows that fold a
function with an unpacked-array formal into a parameter, or that hold a type
parameter struct twin written by a whole continuous assignment.  The sv-tests
stage is not run by this implementer (the verifier's gate runs it): sv-tests
rows with a constant function over an array argument (chapter 13) may move.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=20
                CONVERSION r10earl63repro/abl_c STRICT_NOTEQUAL differ:line(1) -> EQUAL
    surelog     regressions=0 conversions=2 changes=0
                CONVERSION ArrayExprFuncArg default / testflags -> CMP_EQUAL
    uhdm2rtlil  regressions=0 conversions=2 changes=0
                CONVERSION struct_arrayfield_nested_read default / testflags -> CMP_EQUAL

Movers against the prediction: the four suite conversions as predicted; the
probe conversion r10earl63repro/abl_c is a copy of ArrayExprFuncArg's source
(the same cause).  The sv-tests and downstream stages were not run by this
implementer.

Content scan of the gate against the control sweep of the base: 70 pairs
moved in content.  20 are the new cases (ONLY_SWEEP), 5 the conversions
above (ArrayExprFuncArg and struct_arrayfield_nested_read in both modes,
r10earl63repro/abl_c).  The other 45 (the ibex and prim rows of uhdm2rtlil,
the UVM rows and ApbSlave of the Surelog suite, both modes) were rerun with
the pristine binary on their own command lines in this worktree: all 45 read
STRICT_EQUAL against the gate's database under `--canon-fullname 2` (the
checkout path in a `__FILE__` string).  No open row moved.

Unreached objects (lcobjects over grids A-E, both modes): no cell gains one
(`unr_new=0` everywhere).

No independent verifier ran inside this pass; the campaign's verifier pass
follows.
