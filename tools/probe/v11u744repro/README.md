# Pass 744, verifier (v11u744repro)

Base a01daf021 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch (r11u744) unchanged; no source change by the
verifier. The verified binary is the implementer's build (md5
8964749002eb13ffb500e75653800a44).

## Verdict per law

| Law | Verdict |
|---|---|
| § recvArgBaseOverLoopVar744 | ACCEPT |
| § cloneLocalPartSelBind744 | ACCEPT (named abstentions: a struct member's part-select, an explicit import of the function) |
| § classMethodConcatOperandBare744 | ACCEPT |
| § fileImportTypeNoHoistNet744 | ACCEPT (named abstentions: a file-imported parameter, a file-scope typedef, both another Surelog cause) |

No cell of the held-out grid (152 legal single-file cells: R 31, P 35,
K 63, H 21, MG 2; and 5 multi-file cells; both modes) is right on the base and wrong on the patched binary,
none holds an object key above golden's and the base's count, none
reaches an object beyond the base, none loses a golden object, and no
binary exits non-zero on legal SystemVerilog.

## Reproduction (item 1)

Rows run with the row's own command line from the control sweep
(`cmds.txt`, the main checkout's corpus), judged against the cached golden
by `uhdm-cmp` and `uhdm-strictcmp`:

| Row / mode | Base | Patched |
|---|---|---|
| Scoreboard default | NOT_EQUAL (uhdm-cmp fails) | STRICT_EQUAL 270376 |
| Scoreboard testflags | slang rc 3 (SLANG_REJECT) | slang rc 3 |
| SimpleUVM default / testflags | NOT_EQUAL / (baseline CMP_NOTEQUAL) | STRICT_EQUAL 335152 / 335164 |
| SeqDriver default / testflags | NOT_EQUAL / (baseline CMP_NOTEQUAL) | STRICT_EQUAL 476676 / 476688 |
| MiniAmiq default / testflags | NOT_EQUAL / (baseline CMP_NOTEQUAL) | STRICT_EQUAL 436533 / 436533 |
| BuildUVMPkg default / testflags | baseline CMP_NOTEQUAL | NOT_EQUAL / NOT_EQUAL (cause 5) |

The harness verdict per row and mode is the gate's surelog stage (below).
Key distance of Scoreboard default: 87 keys (kind, name, line:col,
multiset) on the patched binary as on the base; for none of the 87 keys
does the strict comparator's walk count differ between golden and ours,
so the surplus objects lie outside the walk: parentless typespecs (ours 16
class_typespec, 14 array_typespec, 4 string_typespec, 3 bit_typespec, 2
logic_typespec; golden 3 bit_typespec), the ranges and constants under
such typespecs, 3 ref_typespec under an io_decl and 2 logic_var under a
ref_obj (ours).

The implementer's 154 cells: the 121 under tests/probe/r11u744repro are
STRICT_EQUAL in both modes; the residues read as its README says. K/k15
gives the base's bytes in both modes. The H residues h11 to h16, h19, h20
do NOT give the base's bytes: the law removes the net there (7 dump lines
toward golden each) and they stay CMP_FAIL on golden's second listing of
the method.

Switch-off identity: `R11U744_OFF=1`, and the four switches together, give
the base's bytes on the 154 implementer cells in both modes;
`R11U744_OFF=1` on the 130 R, P, K cells of this grid in both modes (one
cell, K/ka10_stream_c, is illegal and dropped: slang rejects a streaming
concatenation outside an assignment).

## § recvArgBaseOverLoopVar744 (item 2)

Golden's reference on the minimal pair (implementer's R/r05 against r06):
in the importer's copy `r::c::f`, the argument `ref_obj r::c::f::rq.get::i`
(10:18) is bound to `class_var q::c::f::rq` (7:14, parent `begin q::c::f`,
the HOME listing's receiver variable), the same object the receiver
`ref_obj rq` (10:11) binds to; in the home listing the argument binds
`int_var q::c::f::i` (9:14). r06 (a plain local) binds the same
`class_var q::c::f::rq`. In the elaborated mode golden binds the same
receiver object and the patched binary moves there too.

The law does not widen pass 39's predicate: it keeps pass 238's drain from
overwriting what hierCallArgTakesBase39 already bound. Held-out grid R
(31 cells, template ra00 = r05 with a richer receiver class):

| Cells | Golden in the copy | Base | Patched |
|---|---|---|---|
| ra00, ra01 (second variable of the header), ra01b, ra02 (two loop variables in one call), ra03 (inner), ra04 (outer variable of a nested loop), ra11 (two importers), ra15 (receiver a formal), ra15p, ra19 (named argument), ra24 (decrement), ra25, ra26 (two calls), ra27 (if condition), ra28 (system call argument), ra29 (an importer with no class), ra10b (task body) | receiver class_var | home loop variable (STRICT_NOTEQUAL actual) | STRICT_EQUAL |
| ra06 (`own.get(i)`), ra07 (`this.own.get(i)`), ra17 (`int'(i)`), ra31 (`void'(rq.get(i))`), ra10 (`rq.put(i);` statement task call) | home loop variable | equal | equal, same bytes |
| ra08 (static call through the class scope), ra09 (`qv.push_back(i)`), ra16 (`g(i)`, own method), ra05 (while over a local), ra14 (variable declared outside the header) | as the base | equal | equal, same bytes |
| ra12 (module importer), ra13 (no importer), ra30 (`import q::c;`) | no copy | equal | equal, same bytes |

Coverage: of the 17 cells where golden binds the loop variable to the
receiver, the law reproduces 17. The quirk appears exactly where pass 39
binds a direct argument to the receiver; everywhere golden keeps the home
variable the law is silent.

## § cloneLocalPartSelBind744 (item 3)

Pass 450 recorded (2026-10-28, Surelog pin 0445655, uhdm-cmp the judge)
that golden leaves a constant-base indexed part-select, a right-side or
condition read (ix09) and a formal (ix08) unbound in a clone body. On v1.96
golden that is false: ix09's copy `r::f` binds `d[i0*8+:8]` (7:11) and
`d[i0*8+:4]` (8:11) to `logic_var p::f::d` (4:18); only the home listing
`p::f` leaves them bare. The rows ix01 ix04 ix08 ix09 ix13 ix17 ix18 ix19
were EQUAL until the strict comparator started reading the bound object
(43ddc23e6, 2026-12-06, Surelog f49e5e = v1.95), when they opened as
`differ:actual`: golden v1.95 binds them too. No golden of pass 450's own
producer is cached, so its pin cannot be re-read; its sentence was never a
reading of the bound object. Pass 450 left no law that unbinds: its
cloneLhsIdxPartSelBind450 binds the left-side, variable-base case and
abstains elsewhere (ips450); this law lifts the abstention.

Elaborated mode: golden binds the copy's selects to the copy's OWN
variable (`bit_var r::h::crc1`, 4:16), which the base already writes. The
law is silent there because golden's binding is already ours.

Held-out grid P (35 cells): every cell the law moves converts or moves
toward golden. Constant bases `-:` and `+:` (pa06), variable bases
(pa05), an import chain and an export (pa08), a module importing the
importer in a three-iteration generate (pa10), a select in an index
(pa13), a left-side concatenation (pa14), a system call argument (pa15),
a loop variable (pa19), a static local (pa20), a local shadowing a package
variable (pa22), an unpacked element (pa23), a conditional (pa24), a case
item (pa25): STRICT_NOTEQUAL actual to STRICT_EQUAL. A package variable
(pa04) and a package parameter (pa16): equal, same bytes. Residues:
pa02 (`pr.lo[3:0]`: golden binds the `typespec_member lo`; base and law
leave it bare; the law binds the cell's `crc1[15:0]` toward golden), pa07
(`import q::h;`: our copy binds even plain references to its own locals,
outside pass 17's home remap), pa01 (a left-side part-select of the return
variable; the copy binds as golden before and after, the cell differs in
the home listing).

## § classMethodConcatOperandBare744 (item 4)

The window is golden's eager binding of an in-body class method: the three
counters the law reads are raised only where `classMethodNoBind` is set,
so a package, module or unit function and an out-of-body method are never
reached. Held-out grid K (63 legal cells, pairs `_c` with the
concatenation and `_p` without):

| Form | Golden | Law |
|---|---|---|
| while, do-while condition, repeat count, conditional arms in a condition, `inside`, `$cast` argument, a nested concatenation | bare under the concatenation | converts (ka03 ka08 ka11 ka12 ka14 ka15 ka16) |
| right side, return, for condition, for step, nonblocking, left-side concatenation, `new` argument, constraint, replication of a concatenation | the in-body silence or the replication's binding, equal on both binaries | silent, same bytes (ka01 ka02 ka04 ka05 ka06 ka07 ka13 ka17 ka09) |
| operand a formal, a local, a package parameter, inside a package function call, `this.pk`, a select | bare | converts (kb10 kb01 kb06 kb07 kb08 kb09) |
| operand a property, a base-class property, a static property, a base static | equal before and after | silent (kb02 to kb05) |
| class in a package, the unit, a module, a parameterized class, extended by an importer, used by a module instantiated in a generate | bare | converts (kc01 to kc05) |

The elaborated mode is STRICT_EQUAL before and after on every cell but
kc01 (fullname, before and after); the law's elaborated byte moves read
no new key. K/k15 gives the base's bytes in both modes.

## § fileImportTypeNoHoistNet744 (item 5)

The net the law withholds is minted by `bindHoistedClassPropRefs`
(ModuleEmit.cpp, the r10 code of the hoisted class-property references,
variables suffixed 9; narrowed before by hoistedNetNeverOverAModuleParam117
and hoistNetsFirstModule418). Golden's rule, Surelog
`UhdmWriter::lateBinding` (UhdmWriter.cpp:3993): an unresolved name on the
module's forwarded late-binding list becomes a `logic_net` of the module
unless the module already knows it, and `fC->getDataType(name)` on the
module's own file is one of those tests. This law narrows the mint by that
test for names a file-scope import brings in.

Held-out grid H (21 cells) and HF (5 multi-file cells, `runfiles.sh`):
an explicit import of the name ahead of the module, after it, between two
modules, with two importing modules, with the module instantiated in a
generate, of another package's typedef, enum or class of that name, a
wildcard of another package's typedef: no net in golden, STRICT_EQUAL
on the patched binary in both modes. An import of another name of the
package (hb02), an import inside a package of the file (hb14), an import
in ANOTHER file of the compilation in either order (hf01, hf02): golden
mints the net, the law is silent. An import in an included file (hf04):
no net, the law agrees. A file-imported package variable (hb06): golden
mints two nets and an `int_var work@top.d`, the law is silent. Residues
where golden has no net and the law is silent: a file-imported parameter
(hb05, hb15: golden binds the package method's reference to the
parameter) and a file-scope typedef (hb11: golden types the package
method's index by the unit typedef); both are Surelog resolving a package
body through the file scope (IEEE 1800-2017 26.2 forbids it; record kept
outside the repository). A file-scope class of the name (hb12): golden
mints the net, the law is silent. The wildcard of the home package
(hb04) is the implementer's residue (the method listed twice).

## sv-tests rows (item 6)

On three rows of three directories (chapter-18/18.13.1--urandom_3,
chapter-16/16.14--assume-property-uvm, testbenches/uvm_agent_active) the
only object between base and patched is
`logic_net work@top.uvm_resource_base` (3341:41), which golden does not
hold (the 1800.2 rows' net is `uvm_resource_base`, SimpleUVM's is
`uvm_phase`); the patched database still holds one module net above
golden's count. Cause 6: our hier_path name takes the index text from the
raw-text fallback of `hpIdxText34` (`rawTextPkgFold(selExpr.sourceRange)`),
which inside a token-pasting expansion does not slice the argument's text
(M/m01 `rq.value[ ]`, golden `rq.value[i]`; m03 without the paste is
equal): our rendering, not a golden quirk. Cause 5 confirmed on Q/q01.

## Patch audit (items 7 and 8)

Every src hunk stands under a switch of this pass. Lines outside a
`lawOn` test: the `uhdmpart_select` arms of `actOf37` / `setAct37` and of
`cloneStmtHomeVarRef17`'s write (reached only through the switched
admissions), the `recvArgTookBase744` test in pass 238's drain (the set is
filled only under the switch) and its `clear()`. The scripted edit to
ModuleEmit.cpp left no hunk: the file's diff is the law's two hunks.

Beside passes 741 and 742: the src diff applies on top of both verified
patches with offsets only; the one shared place is the end of
`src/law/LawState.h`, where 742 and 744 each append a section after
`pass739Pairs` (keep both). Two cells for the merged binary:
tests/probe/v11u744repro/cases/MG/mg01_fileimp_portvec (744's file import
beside 742's package vector port: STRICT_EQUAL on 744, CMP_FAIL on 742
alone) and tools/probe/v11u744repro/cases/MG/mg03_unit_cls_td_clone (741's
unit class typedefs beside 744's copy bindings: CMP_FAIL on 744 alone,
STRICT_NOTEQUAL on 741 alone with exactly 744's two bindings left, so
STRICT_EQUAL expected after the merge in the default mode).

## Cases

tests/probe/v11u744repro/cases: R (31), P (30), K (61), H (15), MG (1),
STRICT_EQUAL in both modes. tools/probe/v11u744repro/cases: residues P
(pa01 pa02 pa02b pa02c pa07), K (kc01 pair), H (hb04 hb05 hb06 hb11 hb12
hb15), MG/mg03, HF (multi-file, run by `runfiles.sh`). Slip: six case
files (R ra10b ra15 ra15p ra29 ra30 ra31) were generated by `sed` from
ra00 or ra10 into a new file (no file was edited in place); each was
diffed against its template, the diff is the one property. Every other
case was written whole.

No independent second verifier ran; this is the pass's verify.

## Predicted movers (written before the gate)

- probe: the 27 conversions and 2 changes of the implementer's gate
  (IX ix01 ix04 ix08 ix09 ix13 ix17 ix18 ix19; r11u449 IP ip01 to ip05;
  r11u248 W w01 w02 w09; v11u248 A a06, B b04 b06 b08; v11u232 CX cx01
  cx04; v11u450 VX vx05; r10v180 v180_e_ret; r11u187 G g03; r11u244 N n08
  and W w07; changes q6clone and vd02); only-fresh 259 (121 + 138).
- surelog: Scoreboard default, SimpleUVM, SeqDriver, MiniAmiq in both
  modes convert; nothing else.
- uhdm2rtlil: no mover (no row compiles a class method body with these
  shapes in an importer).
- svtests: no mover.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (md5 8964749002eb13ffb500e75653800a44), through the sweep
lock: exit status 0.

- probe: `regressions=0 conversions=27 changes=2 only-fresh=259 only-committed=0`
- surelog: `regressions=0 conversions=7 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL 1791, DIFFERENT
  168, BOTH_REJECT 330, SURELOG_ONLY 48, SURELOG_CRASH 7, SLANG_ONLY 1,
  TIMEOUT 1 of 2346)

The 36 mover lines are the predicted ones, line for line the
implementer's gate. Earlgrey_0_1 reads CMP_NOTEQUAL in both modes (no
timeout). Before the gate, the probe cases of the neighbouring laws
(passes 39, 117, 238, 418, 450, 452, 542, 594; 694 cells, default mode)
gave identical bytes on 684; the 10 that moved are the eight IX
conversions, VX vx05 (a conversion) and VX vx08 (an open row, toward
golden, its next difference the struct-member select golden binds to the
typespec member, as P/pa02; no new key).

## Content scan against the control of a01daf021

444 rows moved in content (56526 STRICT_EQUAL pairs differ in bytes only):

- 259 ONLY_SWEEP: the new cases of both passes (121 + 138).
- 7 NOT_EQUAL surelog rows: the seven conversions.
- 32 probe STRICT_NOTEQUAL: the 27 conversions, the 2 changes (q6clone,
  vd02) and three open rows read against golden: l12_const_slots and c22
  move toward golden (dump distance 194 to 186, 100 to 96; the same object
  keys, no new key), vx08 likewise (407 to 403).
- 1 probe RAW_STRICT_EQUAL (r11u123canon t07_nested_struct_dag16): the
  base and the verified binary write identical bytes in this worktree.
- 147 sv-tests rows, each read by object keys against golden and the base:
  no key above golden's and the base's count in any, none farther from
  golden. 126 NOT_EQUAL rows (the 1800.2 UVM rows) lose exactly
  `logic_net work@<top>.uvm_resource_base` (3341:41), which golden does
  not hold; on three of them (chapter-18 18.13.1--urandom_3, chapter-16
  16.14--assume-property-uvm, testbenches uvm_agent_active) the full dump
  diff of base against patched is that net and its reference's binding,
  and golden leaves that reference unbound as the patched database does.
  20 STRICT_NOTEQUAL rows (generated/uvm-examples) move no object; every
  moved binding (48 to 384 a row, 2832 in all) goes from an object golden
  does not bind to golden's own bound object, looked up in golden's dump by
  the reference's kind, full name and position (the importer copies'
  `crc1[...]` part-selects and loop variables of receiver calls, a formal
  receiver `rw.get_value(i)` among them). 1 RAW_STRICT_EQUAL row
  (generated/tnoc): identical object keys, no field difference in the raw
  walk (the re-expanded walk overflows).
- uhdm2rtlil: no row of that stage is in the scan's list, so no
  downstream verdict can move.

## Landing check (master, land-change 1a)

The verified patch on the head four landings later (passes 741, 742,
743 and 740 beneath it; one textual conflict, the appended sections of
`src/law/LawState.h`, both kept whole). Five held-out cells of the
master (`landing/z01` to `z05`: concatenations in the conditions and
arguments of in-body class methods, file-scope imports around two
modules, part selects and indexed part selects in an importer's copy,
receiver calls with loop variables, classes in modules) and the 8
cells of the first pairs, in the default mode and with `-elabuhdm`,
control binary of the head against the landing binary:

- Every run exits 0; every cell is legal for both tools in the
  default mode. With `-elabuhdm` Surelog writes one `[ERR:UH0725]`
  beside the golden of z04; that cell's elaborated reading is not
  used as a verdict (both binaries read STRICT_EQUAL on it; the
  order-free distance of the dumps goes from 107 to 83).
- z01 and z04 convert in the default mode (CMP_FAIL and
  STRICT_NOTEQUAL to STRICT_EQUAL); z02, z03 and z05 stay open and
  nearer (order-free distance 63 to 56, 1175 to 1163, 91 to 76; with
  `-elabuhdm` 89 to 82, 1067 unchanged, 274 to 269). The first cell of
  each pair converts or stays equal; the second gives the control's
  bytes.
- No cell holds fewer of golden's objects than the control; no reached
  key stands above golden's and the control's count; no new reached
  object without a parent.

The pass's own 306 cases on the landing binary against the verifier's
binary, both modes: 305 give the same bytes. The one that differs is
`cases/MG/mg03_unit_cls_td_clone` of this directory, the verifier's
cell for the merge with pass 741: CMP_FAIL on the verifier's base,
STRICT_EQUAL in both modes on the landing binary, as the verifier
predicted.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. The movers are the verifier's, line for
line: Scoreboard (default mode), SimpleUVM, SeqDriver and MiniAmiq
(both modes) CMP_NOTEQUAL to CMP_EQUAL, strictly equal; 27 probe cases
to EQUAL; r10v122repro q6clone and v11u482repro VD/vd02 stay
STRICT_NOTEQUAL with fewer differing fields; the 259 new probe cases
read EQUAL. No uhdm2rtlil row, no downstream verdict and no sv-tests
verdict moved. Content scan against the control sweep of the head:
those rows, three open probe cases the verifier named (toward golden)
and 146 open rows of the sv-tests stage (the UVM rows: one net golden
does not write is gone, bindings move to golden's object), as the
verifier read them.
