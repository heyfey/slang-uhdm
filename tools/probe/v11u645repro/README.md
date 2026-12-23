# Pass 645, verifier (v11u645repro)

Base d79308a9f (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch applied with `git apply -3` (passes 640, 641, 644 landed
after its base; the merged places of src/ModuleEmit.cpp read and kept).
Direction everywhere: golden (Surelog) first, ours second.

## Verdict

| law | verdict |
|---|---|
| § bareLetReadIsName645 | ACCEPT-WITH-FIX (six fixes below) |
| § lhsElemPartSelBoundFold645 | ACCEPT |

## Reproduction

Implementer grid (`tools/probe/r11u645repro` L and G, 50 cells) on the
rebased binary: default 21 and elaborated 22 cells CMP_FAIL to STRICT_EQUAL,
no cell equal on the base leaves equal, as reported. Switch-off: with
`R11U645_OFF=1` and with both law switches set, the patched binary writes the
pristine bytes on all 80 cases of the pass (L, G, P, U, Y) in both modes
(320 comparisons, 0 differ).

## Note 2 of the master: the l10 / l22 keys

Read object by object (`bin` lister with reachability, scratch): in the
elaborated view UHDM's elaborator clones every reference and operation of an
instance's cells and leaves the emitter's originals attached nowhere; a
constant it shares. The base's l10 generate cell held the let's value as a
constant, shared by the clone, so the base's original cell stayed reachable
through that constant's parent. The law writes golden's reference; the clone
copies it and the original reference stays unreached: one object (the
reference) that neither golden nor the base held, plus the base's original
cell now unreached. The same mechanism, larger, in every elaborated cell the
law clones (a17 `A + P`, a25 `~A`, a34 `A + A`: a whole unreached cell) and in
generate and net-initializer cells (a20 to a23, a32, a35). So the law minted
unreached objects: fixed by § bareLetLeftoverGc645v (below). The base itself
leaves such originals for any net read (control `assign o = b + c;`, and a
generate cell reading a net), which is the base's and untouched.

## What broke and the fixes (all `fixOn(645, ...)`, `R11V645_OFF` drops them)

1. § bareLetCallShares645v (R11V645_CALLSHARE_OFF, ModuleEmit): a right side
   that is a call (system or user) over the bare read. Golden shares the
   definition's cell, also with an unsized constant among the arguments (AC
   c03 `$clog2(A + 1)`, c04 `g(A + 1)`, L a13, a14); ours wrote an instance
   cell with a second call, reference and ref_typespec golden lacks (a13 and
   c03: more objects beyond golden than the base, both modes).
2. § bareLetCloneParentsConsts645v (R11V645_CLONEPARENT_OFF, ModuleEmit):
   the law's clone of an operation over the read left a part-select's bounds
   unparented (a15 `{A, b[2:0]}`; golden and the base parent them at the
   select). The clone is emitted with forceConstParent.
3. § bareLetLeftoverGc645v (R11V645_LETGC_OFF, uhdm_main.cpp, state
   `bareLetGc645v` in LawState.h): after the elaborator, the law's unreached
   cells (with their unreached content) and the law's unreached references
   (let go by their unreached holder: a cont_assign's or assignment's right
   side, an operation's operand) leave the serializer; nothing reached and
   nothing the law did not write is touched; abstains whole if a kept object
   would name a dropped one as parent.
4. § bareLetWireAtFirstProcRead645v (R11V645_WIREAT_OFF, ExprEmit): golden
   locates the implicit wire at the first read of its netlist walk: a
   function body first (a40), then continuous assignments and processes in
   source order (a04 process line 3 before assignment line 4: wire at the
   process, a41 the other way at the assignment, a44, a48), initializers
   after (a43, a45, a47). Ours writes all assignments before processes and
   put it at the assignment (a04, a44: a logic_net key golden lacks). A wire
   first minted at an assignment's read moves to an earlier bare read in a
   process of the same module.
5. § bareLetSelLhsShares645v (R11V645_SELLHSSHARE_OFF, ModuleEmit): a whole
   read under a select on the left (`o[1:0] = A`, `o[0] = A`, `o[P] = A`)
   shares the definition's cell in golden (one cell; `A()` gives two, c23);
   the base and the law wrote two.
6. § bareLetIdxScopePrefix645v (R11V645_IDXNAME_OFF, ExprEmit): a bare read
   as the whole index is named `work@top.A`; slang's expansion is no
   NamedValue, so the index rescoping added the select base
   (`work@top.o.A`, a07).

## Grids (held out; cases under tests/probe/v11u645repro and tools/probe/v11u645repro)

Axes of L/AC (49 + 16 cells): place of the read (continuous assignment,
always_comb, always_ff, initial, task, function body and return, variable and
net initializer, parameter initializer, assertion, case item, `for` bound,
select index left and right, part-select bound, system and user call
argument, concatenation, conditional, unary and binary operation, an
operation with a parameter, with a net, two reads), generate (if, loop, case,
nested, unnamed), the let's body (constant, sized constant, net,
expression), several lets, a child instantiated twice, declaration order
(slang rejects a let read before its declaration: out of scope), the order of
reads in function / assignment / process / initializer, the left side (plain,
part-select, bit-select, parameter index, concatenation), the function's
return type an imported typedef bare and qualified (pass 644's law: a36, a37
equal both modes).
Axes of G (19 cells): element index by parameter, genvar expression, two
element selects, struct member between, package parameter qualified and
imported, child with overrides, one bound a literal (either side), ascending
ranges, always_comb / always_ff, concatenation left side, unpacked arrays, a
declared wire, bit-select, other names, case generate, descending genvar
with operation bounds on the right.

Final binary against the pristine one (the implementer's 50 cells and the
85 held-out cells, both modes):

| mode | cells | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_NOTEQUAL | equal before and after | right before, wrong after | other (not equal before and after) |
|---|---|---|---|---|---|---|
| default | 135 | 83 | 8 | 23 | 0 | 21 |
| --elabuhdm | 135 | 91 | 2 | 23 | 0 | 19 |

`idnew.py golden base final` prints one cell only, G b19 elaborated: eight
keys of base leftovers (unreached in the base and in ours alike); the
reached objects are golden's. No cell has more objects beyond golden or
more golden objects missing than the base (both modes). Every unreached
object left is one the base leaves for a net read too (generate cells: the
base's original cell, reached in the base only through the folded
constant's parent).

Coverage on the held-out cells (both modes counted):
bareLetReadIsName645: 128 readings not equal on the base; 111 equal on the
final binary, 13 nearer, 4 at the base's bytes (a24, a49: `A()` forms, the
law does not fire). lhsElemPartSelBoundFold645: 32 readings not equal on the
base; 20 equal, 4 nearer (b01, b13), 8 at the base's bytes (b04, b05, b16,
b18: the law does not fire).

Template invariants and their flips: one module (child twice a02, child
override b07), the let constant `1` (sized a31, net a18, expression a19),
one read (two a34, two lets a01), cells under a plain name (select left sides
c06, c13, c15, concatenation c14), localparam bounds (module parameter,
package b05, b06, overridden b07).

## Residues (first difference; none further from golden than the base)

- a29 `assign o = b[A]`: bit_select located at the let body (base), golden at
  the read. a38 function returning `A + 1`: golden keeps the call, ours folds
  (base). a09 parameter initializer: golden binds the wire, ours the base's
  value. a32, a46, a47 net initializer: golden's cell takes the declared net
  as left side, ours the base's fresh net. c01, c02, a44 default view, a net
  and the read under one operation: golden binds the instance cell's net
  reference to an unlisted copy (strict depth). a02 child twice: golden
  lists the let_decl under the second instance too (base). a24, a49: `A()`
  forms, base.
- G: b01 element index a parameter (golden folds the index too), b13
  concatenation left side (nearer), b04, b05, b16, b18 law does not fire
  (base).
- Implementer's residues stand (l12 to l14, l19 to l21, g04, g07 to g09,
  g20).

## Gate (predicted before the run)

Predicted movers: surelog LetNoPortList /d /t and uhdm2rtlil
packed_struct_array_inner_range_slice /d /t to EQUAL; probe: the new rows of
r11u645repro and v11u645repro, all EQUAL; no sv-tests row (its one let test
uses formals).

Gate on the verified binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, exit 0):

- probe: regressions=0 conversions=0 changes=0 only-fresh=102 (the new rows
  of r11u645repro and v11u645repro, all EQUAL).
- surelog: regressions=0 conversions=2 (LetNoPortList default, testflags).
- uhdm2rtlil: regressions=0 conversions=2
  (packed_struct_array_inner_range_slice default, testflags).
- svtests: regressions=0 conversions=1
  (generated/hdlconv_std2017/hdlconvertor_std2017_p612: DIFFERENT to EQUAL;
  not predicted: its source reads port-less lets bare as `$assertcontrol`
  arguments in an initial block, the law's ground).

Content scan against the control sweep of d79308a9f: 307 rows moved in
content; 102 are the new probe rows, 4 the gate's conversions, one probe row
RAW_STRICT_EQUAL; the other 204 (ibex and prim_lfsr_perm rows of
uhdm2rtlil, ApbSlave, Tnoc and the UVM rows of the Surelog suite, the UVM
and constraint rows of sv-tests) were rerun with the pristine binary on
their own command lines in this worktree: 201 STRICT_EQUAL under
`--canon-fullname 2`, the three Tnoc rows byte-identical or raw
STRICT_EQUAL. No open row moved; no uhdm2rtlil row moved bytes while
staying not equal.

## Landing check (master, land-change 1a)

The patch was verified on d79308a9f and lands on the head after pass 643
(src/ExprEmit.cpp and src/law/LawState.h are written by both; the one
conflict, two sections appended at the end of LawState.h, keeps both; the
landing binary is built on that head).

Held-out grid on what the verifier's 85 cells left unvaried, 26 cells,
both modes, on the landing binary against the base's, read by the list of
all objects and `idnew.py`; the cells are under `landing/`.

- The design around the let (a01 to a04, a14): two modules with a let of
  one name, the let three levels down, its module in a generate loop, its
  body reading a parameter overridden twice, a read in a generate loop of
  a module instantiated twice.
- The let itself (a05 to a09, a22): a chain of three with the middle one
  called, a body that is a part-select of a net, a concatenation, a
  function call; two defaulted ports read bare; two lets in one operation.
- Where the let is DECLARED (a10 to a13, a21): in a generate block, in an
  always_comb block, in a named block of an initial, at file level, the
  same name in two generate blocks.
- More places of the read (a15 to a20): a final block, a continuous
  assignment with a delay, both branches of an always_ff, a case selector,
  a repeat count, a `$display` argument.
- The part-select bound (h01 to h04): the loop inside a generate if, the
  loop's module twice with overrides, two assignments in one loop body, a
  generate if inside the loop.

What the grid read:

- No cell is further from golden than the base: in all 52 readings the
  count of objects beyond golden and of golden's objects missing falls or
  stays.
- 19 cells move in both modes. Default mode: 14 reach STRICT_EQUAL (a01,
  a02, a06 to a08, a15 to a20, a22, h02, h03); a03, a04 and a14 stay
  CMP_FAIL with none of golden's objects missing and two or none beyond
  (9 to 2, 11 to 0, 4 to 0); a05 and a09 move toward golden (the let
  called inside a chain; the defaulted ports: the implementer's residue
  l19). Elaborated mode: 17 reach STRICT_EQUAL, a05 and a09 toward golden.
- 7 cells keep the base's bytes in both modes: h01 and h04 are equal
  before and after (the loop inside a generate if; a generate if inside
  the loop: golden folds neither and ours does not); a10 to a13 and a21
  are not equal before and after: a let DECLARED in a generate block, in
  a procedural block or at file level is not reached by the law (it acts
  on a let of the module). Named residue.
- `idnew.py` prints nothing in 51 readings and one key in a03, elaborated
  mode: four `ref_obj A` under continuous assignments. Read key by key:
  the base leaves six unreached copies of the continuous assignment there
  (the module stands in a generate loop), with six references to the left
  side and three constants; the patched database leaves four such copies,
  with four left-side references and four references to the let's wire
  in the constants' place. The objects beyond golden fall from 41 to 38
  and all four of golden's missing objects are gained; the cell reaches
  STRICT_EQUAL. The leftover copies are the base's (the verifier's
  collector removes what the law wrote and does not touch a cell the law
  did not write); their content changed, their number fell. Named residue
  of the base, the class the verifier names for G b19.

Clause pairs rerun on the landing binary, both modes: the first pair of
each of the eight laws (15 cells; sources diffed, each pair differs in
its property alone). Golden differs across every pair (for a04 / a41 in
the location of the implicit wire alone: 3:19 at the process read against
3:14 at the assignment read, the first read in source order). On each
pair the side the clause names converts and the control is equal before
and after (l02, g24, c23, a50) or converts too (c18, a41, l01); a49, the
parenthesized index, keeps the base's bytes and is not equal before and
after (a residue the verifier lists).

### The landing gate

Full gate on the landing binary at the head after pass 643: exit 0,
`regressions=0` on all five stages. Surelog suite 2 conversions
(LetNoPortList, default and testflags, to CMP_EQUAL); uhdm2rtlil 2
(packed_struct_array_inner_range_slice, default and testflags); sv-tests
1 (generated/hdlconv_std2017/hdlconvertor_std2017_p612.sv, DIFFERENT to
EQUAL: port-less lets read bare as `$assertcontrol` arguments; the
verifier's gate showed it first); probe 102 new cases, all EQUAL;
downstream no verdict moved. Content scan against the control sweep: the
four converted suite rows and the new cases, nothing else (the sv-tests
harness keeps no database of an equal row, so that mover has no pair);
no open row's content moved. Byte comparison: Surelog suite 2 of 1252,
uhdm2rtlil 2 of 3182, downstream 1 of 1595, the converted tests.
