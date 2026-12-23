# Verifier of pass 782 (v11u782repro)

Base: the head with pass 781 as verified (binary `land781`). Implementer's binary rebuilt on that
base (`rebased`). Final binary: this tree's build (`verified`). Both views (parse, `--elabuhdm`)
everywhere. Equality is the gate's chain: uhdm-cmp, then the strict comparator, with collection on.
"Keys" are the object-key multisets (kind, name, line:col, parent kind). The key distance is the
summed difference of the counts against golden. "New" is a key whose count is above both golden's
and the base's.

## Verdicts

| law | verdict | what changed |
|---|---|---|
| § hdrListImportPaLast782 | ACCEPT | nothing |
| § phantomHdrListImportTs782 | ACCEPT-WITH-FIX | § phantomHdrKeptReadsCopy782v: the phantom law 643 keeps reads the dropped copy too |
| § cloneBuiltinTsInstHomeTop782 | ACCEPT-WITH-FIX | § cloneBuiltinTsLoopVarAbstain782v, § cloneBuiltinTsWrittenKeyword782v: two abstentions where the law wrote objects golden lacks |

## 1. Merge and conversions

- The 33 converted cases all read STRICT_EQUAL in both views on `rebased` and on the final binary.
  On the base, 32 read CMP_FAIL and v11u264 VQ/vq01 reads STRICT_NOTEQUAL; this is how the
  implementer's base read them. New keys: 0. The 33, all under tests/probe:
  - r11u238repro F/f19;
  - r11u252repro L/l01, l02, l03, l04, l05, l08, l11, l12, l14, l15;
  - r11u253repro F/f05, decode/LV/lv01, lv02;
  - v11u252repro VL/vl03, vl07;
  - v11u253repro A/va06, F/vf03, M/vm08;
  - v11u262repro VD/vd02, vd04, vd07, vd12, vd13, vd14;
  - v11u262repro VH/vh01, vh03, vh06, vh09, vh10, vh14, vh15;
  - v11u264repro VQ/vq01.
- The implementer's 31 own cases read STRICT_EQUAL in both views. Before the law, a10, a15, a20 and
  a25 read STRICT_NOTEQUAL (line) and the rest CMP_FAIL.
- Shape C cases (r11u214dec E/k01_unitclass, r11u459 FT/ft05, v11u403 VI/vi06_assoc_array,
  v11u465 VL/vl24) read CMP_FAIL on the base and on `rebased`, with the same bytes.
- Switch-off identity on the final binary, over 577 cells (grid, own cases, held-out cells and every
  neighbour mover), in both views:
  - `R11U782_OFF=1` gives the base's bytes, and so do the three implementer switches set together.
  - `R11V782_OFF=1` gives `rebased`'s bytes, and so do the three named verifier switches set
    together.
  - Eight cells are excluded because slang rejects them (exit 3, no database from either binary):
    r11u183dec a/c10, h/h09; r11u304 NS/m17_psbound; r11u459 FT/ft13, ft14; r11u708 D/d03,
    F/f10; v11u459 VF/vf10.

## 2. Law 1, the order (cells H, both views)

Axes of the grid:

- the parameter port list: none, `#()`, a value list, a type list;
- the imports: one copy, two names of one package, two packages, a wildcard import, an explicit
  import, an import in the header against an import as the first body item;
- whether the name is used or only shadowed;
- where the definition is instantiated: module, interface, program, generate-for of three,
  generate-if, instance array, nested instance, the top itself, two parents, two definitions of one
  name;
- overrides by name, by order, and of a type.

Every module and interface cell reads STRICT_EQUAL with new=0. The equal ones are under
`tests/probe/v11u782repro/cases/H`. Residues:

- **h15, h16 (programs).** The law abstains, and these are the base's bytes. Golden binds the
  program's reference to an enum_const; see the Surelog bug record below.
- **h17, h32 (an interface under a generate-for, or beside a module).** Nearer golden by keys. The
  first divergence is the base's ref_typespec of the port `d`.

The probe directories of law 405 do not move.

## 3. Law 2, the chain (cells H, K, by ids)

On every converted cell the seven objects are golden's: kind, name, span, parent, instance, and
the edge by which they are reached. One chain per definition, read by every instance: two
definitions, two parents, a generate-for of three with an override, `logic [3:0]` over `int`, an
unsized bit, an untyped parameter, a package logic value, `parameter` against `localparam`. All are
equal.

The abstentions:

- **a22** (two packages) and **a23** (program) keep the base's bytes.
- **a25** (struct): golden reads equal without the law. String, unpacked and enum values (h28, h30,
  h31) are equal.
- **h29 (real value) is a residue.** The first divergence is the base's package real constant.

**Finding: law 643's kept phantom.** The implementer's a26 abstention left a definition with kept
and dropped instances holding both the chain and each kept instance's own typespec copy. On the
master's y01 that gave 13 keys above golden and above the base. Golden (K/k02_kept_mixed) has every
phantom, kept or not, read the one dropped copy. Golden does this for a kept phantom with or
without a parameter port list.

Fix: § phantomHdrKeptReadsCopy782v (`R11V782_KEPT643_OFF`, src/ParamEmit.cpp). The kept phantom
joins the chain and still leads, as law 643 has it.

- Pair: tests/probe/r11u782repro/cases/PA/a01_nohdr against K/k06_kept_nohdr. The two differ by one
  `localparam int K` in the instantiating parent.
- Also measured: k02 and k07 (mixed definitions), k05 and k08 (two kept instances).

The step in uhdm_main.cpp runs last, after the steps of passes 743, 750 and 753. Only this law
touches its chain, so its result does not depend on that order. In the parse view it runs and
changes nothing: switching it off leaves the parse bytes unchanged.

## 4. Law 3, the copies (cells J, O, T)

Axes of the grid:

- the type: int, integer, logic, bit (with and without a range), byte, shortint, longint, time,
  real, shortreal, realtime, reg, string, chandle, event, void;
- a packed and an unpacked dimension;
- where the type appears: formal, local, return, foreach element, cast target, `$bits` operand,
  task, named block, static function;
- the element: typedef-named, struct, enum;
- the importer: one, two, a chain, an explicit import, a module importer, an importer inside a
  generate block;
- class methods: in-body and out-of-body.

How golden and the law behave on the grid:

- A scalar local is already at the top view on the base, so the law does not fire there.
- Golden does not copy in-body class methods into an importer, and j_class_method is equal and
  unchanged.
- Out-of-body methods are cloned, and the law covers them: j_class_oob_queue converts.

Residues:

- **j_explicit_import is a gap.** Golden copies at the top view under an explicit import too. The
  law's population is the wildcard clones.
- **j_genblock_importer** moves nearer golden. The first divergence is now the gen_scope.
- **j_struct_loc, j_enum_loc, j_loc_realtime:** golden writes a logic_var; this is the base's
  divergence.

**Finding 1: loop variables.** In 4719 neighbour cells, the law made 11 cells farther from golden
with new keys. Three shapes were involved.

- **(a) A reference under a ref_var of the copy** (a foreach loop variable: r11u449 PV/pv06,
  v11u449 VP/vp03, r11u252 L/l07_assoc_ctl, r11u253 A/a03_fn_assoc_int). Golden types the copy's
  loop variable by unsupported_typespec and writes no built-in copy under that ref_var. The law
  gave the copy a string or int copy that golden lacks.
  - Fix: § cloneBuiltinTsLoopVarAbstain782v (`R11V782_CLONETSLOOPVAR_OFF`). pv06 and vp03 return
    to the base's bytes (equal). l07 and a03 now convert to STRICT_EQUAL in both views.
  - Pair: IC/c03_int_queue against PV/pv06. T/o04_foreach_fixed_local shows that in one foreach
    the loop variable keeps its binding while the element is copied (equal).
- **(b) A written typedef or struct at the typespec's position** (r11u482 CI/ci03, ci16; r11u777
  A/a09_pkg_function; v11u777 K/k22_pkg_typedef_recv; r11u478 AM/am07; v11u478 VM/vm02, vm12,
  vm14). The base writes a built-in stand-in at the use site, which golden does not have. Golden
  has the typedef's named typespec there, or a struct, packed-array or unsupported copy. Copying
  the stand-in per reference multiplied an object golden lacks.
  - Fix: § cloneBuiltinTsWrittenKeyword782v (`R11V782_CLONETSKEYWORD_OFF`). The law copies only
    where the source writes a built-in keyword at the typespec's position.
  - Pair: R/t01_enum_typedef_elem against T/t02_logic_vec_elem. With the switch off, t01 has 4 new
    keys and is farther; with the fix, t01 has the base's bytes and t02 is STRICT_EQUAL.
- **(c) An extra key from the base's leftover object (v11u265 VB/vb02_foreach_member).** By ids,
  its three keys are the range and two bounds of the base's own `bit_typespec` #37, which is
  parentless and reached from bit_var #41 and ref_var #80 in both binaries. The law's 4 copies
  match golden's 4. The implementer's reading holds.

**UVM rows.** On uvm-examples/uvm_test_init (an EQUAL row), law 3 fires 3184 times (1648 copies,
1536 own-instance moves). Neither abstention fires there. The row still reads STRICT_EQUAL against
the cached golden, and the copies move it toward golden by keys (366495 to 364303, new=0).
uvm_id_register fires 1194 times and stays NOT_EQUAL; by keys it moves nearer golden. The
comparators do not read the objects that move. In sv-tests chapter-16 UVM rows nothing imports
uvm_pkg into a package, so there is no clone and nothing fires.

## 5. Neighbours and the interplay with pass 781

Neighbour set: the probe directories (tests and tools) of passes 547, 643, 708, 750, 725, 262,
264, 419, 405, 241, 265, 482, 484, 478, 252, 40, 183, 248, 258, 449, 753, 774, 777, 781, 238, 253,
214, 459, 403, 465, 304, 157, 780 and 779, with their verifiers: 4719 cells, both views.

- On the final binary, 380 cells move. 278 of them are in the implementer's 16 directories (it
  counted 181 on its older base).
- Status regressions: 0. New keys: 0, apart from vb02 above.
- Of the movers whose databases exist, every one is nearer golden or at the same key distance, and
  every changed key moves toward golden's count, apart from vb02's three.
- 89 cells convert in the parse view and 88 in the elab view. 33 of them are in tests/probe, and
  those are exactly the implementer's 33.
- Ten movers were read by hand (vl03, e01, e11, g04, vm09, vx05, x12, g15, al14, e12). Every
  changed key is a `*_typespec ^ref_typespec` copy or the parentless original it replaces, moving to
  golden's count.
- Pass 781: its directories' movers are all nearer golden, and every uhdm-dump exits 0. Each copy is
  a clone_tree of the live typespec the reference binds, so it cannot point at an object 781
  erased.

## 6. The master's cells

| cell | view | golden | base | final |
|---|---|---|---|---|
| y01 | parse | | CMP_FAIL, key distance 80 | STRICT_EQUAL, key distance 62, new=0 |
| y01 | elab | | CMP_FAIL, key distance 86 | STRICT_EQUAL, key distance 68, new=0 |
| y02 | both | | CMP_FAIL | same bytes as the base, CMP_FAIL |

On `rebased`, y01 had 13 new keys; that was the a26 finding. In y02 the law never fires: every
built-in typespec in the clones is a scalar that is already at the top view. y02's first divergence
is unrelated to this pass: our constant `8'd1` at 8:9 has a ref_typespec to a byte_typespec that
golden does not have.

## 7. `--parent 3`

Cells checked: every cell that uhdm-cmp reads equal on the base (257 in the parse view, 263 in the
elab view, grid plus neighbours). The count against golden does not rise on any of them.

**Surelog bug candidate (a23), minimal source:**

    package p; localparam int K = 2; endpackage
    program pr import p::*; (output int r); localparam int K = 3; assign r = K; endprogram
    module top(output int r); pr u (.r(r)); endmodule

Golden: `ref_obj 'K' 6:14` under the cont_assign is bound to `enum_const 'K' 0:0`, parented at the
ref_obj, with value UINT:2 and decompile 2. That is the package's value.

- The wrong binding needs both the wildcard import and the local shadow inside a program.
- A module binds correctly, and so does a program without the import.
- A program without a shadow has no ref.

IEEE 1800-2017 clause 26.3 decides it: a local declaration takes precedence over a wildcard import, so
`K` is the program's localparam (3).

## 8. Gate prediction (written before the gate)

- **probe:** conversions are the base's own (v11u454 VL vl10) plus the 33 named in section 1. Fresh rows
  are the 25 rows of the 781 directories (the base's), the implementer's 31 and these 39 cases
  under tests/probe/v11u782repro, all EQUAL. No other probe row changes status.
- **surelog, uhdm2rtlil:** no row moves.
- **svtests:** the base's conversions=12 only.
- **Content scan:** no suite row changes content beyond what the strict comparator reads equal.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head (with pass 781 as it
landed); pass 784 stands before this one in the landing (other
files: src/EmitHelpers.h, src/ExprEmit.cpp, src/ModuleEmit.cpp,
src/TaskFuncEmit.cpp). The verified patch applies on that tree
without conflict and the four files it changes equal the
verifier's tree byte for byte. On the landing binary, against the
landing binary of pass 784, both modes, every run of our binary
exits 0:

- The 70 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  verifier's y01 and y02). z01 (a value-and-type parameter port
  list and an empty one; body localparams shadowing two imported
  names, one a vector; a second package imported and not
  shadowed; an interface; three instances under a generate-for,
  one with a type override): from failing `uhdm-cmp` to
  STRICT_EQUAL in both modes. By key counts the file holds one
  copy of the vector parameter's typespec (the logic_typespec,
  its range and two bounds) fewer than golden's and the head's
  (12 of 13) while the comparators read every reference bound as
  golden binds it; the strict comparator's parent count (opt-in)
  reads 35 parent fields apart on a cell the head fails at the
  first stage. Named, not judged further here. z02 (subroutines
  with locals, formals and returns of nine built-in types copied
  through a chain of importers): the head's bytes.
- One older held-out cell gains objects golden lacks: pass 772's
  z01 (DPI and plain calls with unvalued locals copied into two
  importing packages). The cell is nearer golden by keys (571 to
  529 parse, 680 to 638 elaborated; golden's objects we lack 120
  to 112) and holds two string_typespec copies golden lacks in
  each mode: the head's importer copies of `ip` hold a
  ref_typespec on the argument of the call `rp(e)` that golden
  does not write (a residue of the head, golden's argument has no
  typespec), and § cloneBuiltinTsInstHomeTop782 gives that
  reference its own copy as it gives every reference of the
  clone. The copies go when the reference goes. Named residue:
  the law's population is the clone's references as the head
  writes them, one of which golden lacks.
- One older cell changes bytes and keeps its verdict (pass 775's
  first cell, STRICT_NOTEQUAL at a fullname in the parse view and
  at a name in the elaborated one): key distance 1286 to 1256
  parse, 1198 to 1168 elaborated, toward golden.
- 100 further held-out cells of passes 745 to 784 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 784 and 782 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: 33 probe cases to EQUAL
(r11u238repro F/f19; r11u252repro L/l01, l02, l03, l04, l05, l08,
l11, l12, l14, l15; r11u253repro F/f05, LV/lv01, lv02;
v11u252repro VL/vl03, vl07; v11u253repro A/va06, F/vf03, M/vm08;
v11u262repro VD/vd02, vd04, vd07, vd12, vd13, vd14 and VH/vh01,
vh03, vh06, vh09, vh10, vh14, vh15; v11u264repro VQ/vq01) and its
70 cases fresh and EQUAL; no row of the Surelog, uhdm2rtlil,
downstream and sv-tests stages changes status (the gate's other
16 probe conversions are pass 784's).

Content scan against the head's sweep: beside both passes' cases
and conversions and five open probe cases of pass 784's ground,
no row moved in what the scan's comparator reads. 404 rows change
bytes and read equal to the control's database there: 388 probe
cases, MiniAmiq and SeqDriver of the Surelog suite in both modes
and 12 UVM rows of sv-tests. These are the copies of
§ cloneBuiltinTsInstHomeTop782: a typespec copy under a reference
of an importer's clone and the parentless original it replaces,
objects neither comparator reads (pass 784's binary alone gives
the control's bytes there). Every such suite row keeps its status
against golden. A sample of 65 of the probe cases (every sixth),
both modes, by object keys against golden: 128 of 130 runs hold
fewer objects beyond golden's or lack fewer of golden's, none more
of either; the two others are v11u265repro VB/vb02_foreach_member
in both modes, where three keys stand one above golden's and the
head's count (the range and two bounds of the head's parentless
bit_typespec, which the loop variable's reference keeps reached:
the verifier's residue (c)) while seven of golden's objects are
gained.
