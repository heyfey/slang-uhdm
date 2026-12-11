# Pass 665 (r11u665repro): the eight open suite rows nearest to golden

Implementer pass, base 398a79952 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Five laws, all switched (`R11U665_OFF` drops the
pass). Cases that read strictly equal in both modes are under
`tests/probe/r11u665repro/cases/<G>` (each with its LAW); the residue
cases and the evidence cases of the targets that were left are under
`tools/probe/r11u665repro/cases/<G>`. The clause table is `CLAUSES`.

## Table by cause (both modes read on the base, golden against ours)

| test | mode | what differs on the base | where / view | cause | taken |
|---|---|---|---|---|---|
| enum_value_module_param (u) | d, t | the enum_const `C = S` (S a module localparam `= 2`): golden UINT:2 size 64 decompile `S`, ours INT:2 size 4; the elaborated cont_assign fold golden decompile `2` | module definition listing, elaborated fold | Surelog compiles the enum in the definition (CompileHelper.cpp:900-952): a member reading a module parameter is the reduced constant of the parameter's DEFAULT, not the enum base's encoding | yes, § enumConstModParamRef665 |
| genscope_comb_arrays (u) | d, t | one extra parentless logic_typespec in ours; golden binds the whole-array target `acc` of `acc = '{default:'0}` to the bit_select `acc[7]` of line 36 | generate scope process | a golden binding quirk of the late binder (the name lookup finds a select); not decoded to a rule | no (left) |
| ForeachNettypeNone (s) | d, t | the foreach iterated reference over `reg [4:0] foo [0:3]` binds ours a minted array_typespec, golden the DEFINITION net's logic_typespec (2:3-2:22) | statement in the definition and the instance | a `reg`/net array is a net in Surelog; the late typedef binder reaches the definition's net through the parent chain (UhdmWriter.cpp:2847-2907) | yes, § foreachRegNetArrDefTs665 |
| QueueSliceVarBound (s) | d (t equal) | in an out-of-class method, the `b` of `if (b != 0)` binds the local int_var in golden, unbound in ours (an assignment's `b` is unbound in both); class_typespec R parent | out-of-body method body | a Surelog binder difference between an if condition and an assignment in an out-of-body method; grid QB qb01-qb06 shows the boundary (condition binds, assignment right side does not, in-class all bind) but the site in our binder that leaves it unbound was not found | no (left, evidence QB) |
| BlockPackageImport (s) | d, t | an import inside a procedural block listed as a module item | module | pass 650 named it: it needs the whole wildcard-import machinery (87 arms) | no (left, as 650) |
| yosys_issue_6401_union_signed_cast (u) | d, t | the cast's union clone stamps vpiInstance = module on the member logic_typespecs; golden keeps each original's instance (none for an anonymous member in a module) | elaborated cast | UHDM DeepClone keeps the original's vpiInstance (`*clone = *this`); ours re-stamped the whole clone tree | yes, § unionCastCloneKeepsInst665 |
| SystemCallSize (s) | d, t | `logic d[$high(a)-$low(a)+1:0]`: golden size 3, bound INT:2, a parentless `-` operation whose operands are a's range constants (reparented); ours size 2 from the old `$bits` reading | elaborated array_var | Surelog v1.96 compileBound (CompileExpression.cpp:7022+) returns the operand typespec's first range's bound objects | yes, § boundCallReadsRange665 |
| StreamSliceParam (s) | d, t | `{<<W{a}}` with W a parameter: golden a ref_obj `W` at its span, parented at the stream operation; ours the minted 0 constant of a type | cont_assign, both views | Surelog v1.96's streaming slice (CompileExpression.cpp:4078-4130) compiles a value-parameter name as an expression (the isValueParam arm) | yes, § streamSliceValueRef665 |

Shared causes: none between targets. 660's folded-call patch is not needed
by any target.

## The laws

### § unionCastCloneKeepsInst665 (`R11U665_UNIONCASTINST_OFF`, src/ExprEmit.cpp castUnionClone branch)
The clone of a union typespec a cast to a module's (or `$unit`) union
typedef writes keeps, on each object, the instance its original carries
(UHDM DeepClone: `*clone = *this`), where ours stamped the module on the
whole tree. Pairs: the tree is walked in step with its original (struct
and union members by position, the logic_typespec alias); a tree that does
not pair keeps the older stamp. A package home keeps the elaborated
package stamp (uc02, uc20). Grid UC.

### § streamSliceValueRef665 (`R11U665_STREAMSLICEVAL_OFF`, src/ExprEmit.cpp streaming slice)
A bare identifier slice size that names a parameter (value or type), a
genvar or an enum constant is a ref_obj named by the identifier at its
span, parented at the stream operation, full name the enclosing scope's;
an enum constant binds its enum_const. A typedef keeps the minted
constant. The lookup runs from the subroutine, the cast-site scope (the
generate block), the generate scope, then the body. Grid SS.

### § foreachRegNetArrDefTs665 (`R11U665_FEREGNET_OFF`, src/StmtEmit.cpp foreach iterated reference)
A foreach over a module's unpacked array declared `reg` or as a net binds
the typespec of the definition's net of that name (deferred through
pendingLoopVarTs9 while the net's typespec is still pending). A `logic`,
`bit`, `int` or `var` array keeps its array_typespec. Abstains in a
generate block (golden unsupported_typespec), for a packed array, a
hierarchical name and outside a module body. Grid FN.

### § enumConstModParamRef665 (`R11U665_ENUMMODPARAM_OFF`, src/TypeEmit.cpp buildEnumTs; folds in src/ModuleEmit.cpp and src/ExprEmit.cpp)
A module or interface enum member whose initializer is a reference to a
parameter of that body whose default is an unsized decimal literal (an
untyped or `int` parameter), or a `+ - * /` tree over such references and
decimal literals, is the reduced value of the defaults: UINT:<v> at 64
(INT:<v> when the tree has `-`, `*` or `/`), decompile prettyPrint's
rendering (`S + 1`, no parentheses). An implicit member after it counts
from it. The elaborated cont_assign fold (and the generate scope's) of
such a member decompiles the value's digits. Grid EP.

### § boundCallReadsRange665 (`R11U665_BOUNDCALLRANGE_OFF`, src/TypeEmit.cpp srlgBoundCallDim and buildUnpackedRanges)
`$left`/`$right`/`$high`/`$low` of a fixed unpacked array is its first
unpacked range's bound (`$high` the left one when left > right, else the
right one). In an elaborated array_var's bound: a bare call is the
array's range constant OBJECT, reparented at the new range; a binary
`+ - * /` whose operands are such calls and decimal literals (unsized:
UINT at 64; sized `N'dV`: DEC at N) is built with the shared constants as
operands (reparented) and left parentless; an operation over another
operation leaves nothing. The array is found by name in the bound's scope
or an enclosing one up to the instance. Grid SC.

## Grid coverage

102 cells over the five laws, both modes (QB's six cells are evidence of
the left target):

| law | cells | golden differs from the base | right with this pass | equal on the base, still equal |
|---|---|---|---|---|
| UC | 20 | 16 | 11 | 4 |
| SS | 22 | 20 | 16 | 2 |
| FN | 18 | 12 | 10 | 6 |
| EP | 25 | 22 | 13 | 3 |
| SC | 17 | 14 | 10 | 3 |

Every cell: exit status 0 in both modes; `idnew.py g base ours` prints
nothing except in the SS cells of the elaborated mode (below); no record
that differs in `parent` rose in a cell that was equal on the base
(strictcmp.parent `--parent 3`).

The SS elaborated-mode cells (and the StreamSliceParam row in its test
flags) print `NEW ref_obj 'W' ^operation`: the base already leaves a
whole duplicate cont_assign tree unreached in that mode (cont_assign,
the stream operations, the port refs); its slice operand was a
parentless constant there and is now the law's ref_obj. Per key the
excess over golden does not rise (the constant goes, the ref_obj comes).
In ss13 (an enum constant) one parentless constant that the base reached
is now unreached in the elaborated mode (the count over golden falls from
2 to 1).

## Residues (cases under tools/probe/r11u665repro/cases)

- UC uc09 (two instances), uc10 (generate-for, default mode), uc12 (a
  generate-block union typedef), uc13 (interface), uc16 (module in a
  generate block): older differences of those shapes; the law moved each
  toward golden (fewer dump lines), none equal.
- SS ss12 (`p::W`), ss19 (a block typedef), ss20 (a function localparam:
  golden hoists an implicit net), ss22 (interface).
- FN fn12, fn16: golden binds an unsupported_typespec in a generate block.
- EP ep08 (`'h2` default), ep09 (package enum), ep13 (the second
  instance's fold, written by another arm from the instance's value as on
  the base), ep14 (the generate-for fold keeps the member's decompile: the
  arm was not found), ep15 (enum in a generate block), ep17 (interface),
  ep20 (imported parameter), ep24 (literal-only `+`, the older literal
  law's ground), ep25 (vector parameter with an unsized default).
- SC sc06 (packed operand), sc07 (call outside a bound), sc12 (port
  array), sc16 (wire array): value right, the shared object not written.
- Targets left: genscope_comb_arrays, QueueSliceVarBound (QB evidence),
  BlockPackageImport.

## Predicted movers (written before the gate)

- surelog: ForeachNettypeNone, SystemCallSize, StreamSliceParam, default
  and testflags: CONVERSION (six rows).
- uhdm2rtlil: yosys_issue_6401_union_signed_cast, enum_value_module_param,
  default and testflags: CONVERSION (four rows).
- probe: the new cases of tests/probe/r11u665repro (78) are new rows; no
  other probe row moves.
- No regression.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

- probe: regressions=0 conversions=1 changes=0 only-fresh=78
  (the 78 new cases). Conversion: r10vbuvm29repro/gv29_a_shapes (not
  predicted): its `{ << SL { __a }}` over a package parameter is
  § streamSliceValueRef665's; equal in both modes. In its elaborated mode
  the base already leaves 128 objects unreached (package class
  leftovers); two of them are now the law's ref_obj `SL` in place of one
  parentless slice constant (one object more over golden, all unreached).
- surelog: regressions=0 conversions=6: ForeachNettypeNone,
  StreamSliceParam, SystemCallSize, default and testflags (predicted).
- uhdm2rtlil: regressions=0 conversions=6: enum_value_module_param and
  yosys_issue_6401_union_signed_cast, default and testflags (predicted),
  and yosys_issue_6406_sv_casts, default and testflags (not predicted:
  § unionCastCloneKeepsInst665, the same cast family; `idnew` prints
  nothing, its key differences equal the base's).

Before the gate: the switch-off run over the whole probe set (49016
cases, the new ones included), pristine binary against the final binary
under `R11U665_OFF=1`: 0 databases or exit statuses differ.

Content scan against the control sweep of the base: 138 pairs moved; 78
are the new cases, 22 the gate's movers; of the rest (ibex_* x19,
prim_lfsr_perm, SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Scoreboard),
rerun with the pristine binary on the row's own command line, every pair
reads STRICT_EQUAL (the checkout path, not content) except
genscope_func_stream_slice_param (default and testflags), an open row
the stream law moved: its `{<<LfsrIdxDw{col}}` in a generate-block
function now writes golden's ref_obj
`work@...gen_out_non_linear.revcol.LfsrIdxDw` (key differences 605 ->
603, no new key).

No independent verifier has run on this pass yet.
