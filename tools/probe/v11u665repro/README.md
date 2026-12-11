# Pass 665 verifier (v11u665repro)

Adversarial verification of r11u665repro (five laws, master switch
`R11U665_OFF`) on base 8ad517f19. The verifier's fixes are switched under
`R11V665_OFF` (each also under its own switch, below). Cases equal in both
modes on the verified binary are under `tests/probe/v11u665repro/cases/<G>`
(each with its LAW); residues under `tools/probe/v11u665repro/cases/<G>`.
The clause table of the fixes and of the enum law's measured boundary is
`CLAUSES`; the implementer's table stays in `tools/probe/r11u665repro/CLAUSES`
(its vector-type pair corrected, below).

## Verdicts

| law | verdict | fix |
|---|---|---|
| § enumConstModParamRef665 | ACCEPT-WITH-FIX | § enumModParamAnyType665v |
| § boundCallReadsRange665 | ACCEPT-WITH-FIX | § boundCallSharedTakesCallSpan665v |
| § streamSliceValueRef665 | ACCEPT-WITH-FIX | § streamSliceRefGc665v |
| § foreachRegNetArrDefTs665 | ACCEPT-WITH-FIX | § foreachRegNetVarKw665v |
| § unionCastCloneKeepsInst665 | ACCEPT | none |

## Fixes

### § enumModParamAnyType665v (`R11V665_ENUMPTYPE_OFF`, src/TypeEmit.cpp)
The law accepted only an untyped or `int` parameter. Golden gives the
member the default's reduction (UINT:2 at 64 for `= 2`) for every integral
declared type: `integer`, `bit` (the written default 2, not the truncated
0), `logic`, `logic [7:0]`, `logic signed [31:0]`, `byte`, `shortint`,
`longint`, `int unsigned` (EP v01_type_*, nine pairs against v00_base,
every cell equal in both modes). The implementer's pair ep05/ep06 varied
the type and the default (`4'd2`) at once; ep25 (a `logic [3:0]` parameter
with the default `2`, its residue) is now equal and moved to
tests/probe/r11u665repro/cases/EP, paired with ep06 on the default alone.

### § boundCallSharedTakesCallSpan665v (`R11V665_BOUNDLOC_OFF`, src/TypeEmit.cpp buildUnpackedRanges)
The constant the law shares between the array's range and the call has
no location when the range is `[N]` (the constant was minted). Golden
gives it the span of the first call that reads it, in the array's range
as well (b02 `logic d [$left(a):$left(a)]` over `a [4]`: 3:12-3:20); a
located constant (`a [0:3]`, b02b) keeps its own. The relocation runs only
where the law uses the object: in callObj itself it also moved a constant
golden reparents at an operation the law does not build (b09, idnew
`constant 3:23 ^range`).

### § streamSliceRefGc665v (`R11V665_STREAMGC_OFF`; state src/law/LawState.h, record src/ExprEmit.cpp, sweep uhdm_main.cpp)
Under -elabuhdm the elaborator's clone and then UHDM's adjuster leave
copies of the law's slice ref_obj unreached (the master's landing check:
s01 2, s04 1, s05 4, s07 6 unreached new objects). Golden holds no
unreached object. The sweep runs last in the -elabuhdm branch (after the
adjuster): it erases a recorded slice ref (or an unreached ref_obj of the
same name and span) whose parent is an unreached operation, and the
parentless constants the elaborator or the adjuster created that nothing
reaches and nothing holds (an enum-constant slice's value, s11). It
abstains when a live object's parent is a candidate. Before and after
(lcobjects, elaborated mode, master cells):

| cell | rebased implementer | verified |
|---|---|---|
| s01 | idnew=2 unr_new=2 FLAG | idnew=0 unr_new=0 |
| s04 | idnew=1 unr_new=1 FLAG | idnew=0 unr_new=0 |
| s05 | idnew=2 unr_new=4 FLAG | idnew=0 unr_new=0 |
| s07 | idnew=1 unr_new=6 FLAG | idnew=0 unr_new=0 |

All four are STRICT_EQUAL in both modes and are cases of the fix
(tests/probe/v11u665repro/cases/LC). The implementer's SS elaborated cells
no longer print `NEW ref_obj` (idnew 0 in all 108 implementer cells).

### § foreachRegNetVarKw665v (`R11V665_FEVARREG_OFF`, src/StmtEmit.cpp)
A `var reg` array is a variable: golden keeps its array_typespec, the law
bound the net's (f02 against f03). A foreach in a generate-for block's
definition-view process over the module's `reg` array binds golden's
unsupported_typespec (f10): the law abstains there too. The master's f01
FLAG (go_n 7 > go_p 6) clears.

## Held-out grid

96 verifier cells plus the master's 39 landing cells and the implementer's
108 cells, all run in both modes on the verified binary.

| group | cells | equal both modes on base | equal both modes verified | converted |
|---|---|---|---|---|
| EP (enum) | 47 | 0 | 23 | 23 |
| SC (bound) | 18 | 0 | 4 | 4 |
| SS (stream) | 11 | 0 | 10 | 10 |
| FN (foreach) | 13 | 3 | 6 | 3 |
| UC (union) | 6 | 0 | 3 | 3 |

On every cell: exit status 0, or the same non-zero status as the base:
slang rejects E v02_dflt_m2 and the master's e02 and s08 (3); u02, u03 and
uc09/uc16 fail on an older unsupported expression (4). `uhdm-dump` reads
all 468 databases. lcobjects prints no FLAG, idnew 0 and unr_new 0 in every
cell that has a golden. The master's e03 moves nearer: `C = U + 6` over a
`logic [3:0]` parameter now carries golden's UINT:11 (the type fix). `A = S`
(`4'd2`, golden INT:2 at 4) and `B = T + 4` (`'h3`) stay as named
abstentions.

`strictcmp --parent 3`: on the moved cells, base against verified gives
NOT_EQUAL at stage one (or STRICT_EQUAL). Golden against verified shows
parent records only on objects the base already got wrong at a later
stage (import_typespec, int_typespec ref_typespec, cont_assign instance,
union clone typespec parents). No parent record rose in a cell that was
equal on the base.

Enum law: golden's rule is Surelog's reduction of the initializer with
every parameter read as its written default. The law covers an integral
parameter with an unsized decimal default, inside a module or interface
body, under `+ - * /` trees whose result is not negative. The rest are
named abstentions with golden's values in CLAUSES: a sized or based
default, an expression default, a default that is another parameter, a
negative result, unary minus, `%`, `&`, `<<`, a ternary, a sized or based
literal operand, a package-qualified operand, and class, program and
package bodies. A function body is not this rule (golden INT:0 without a
size). Generate and multi-instance cells: v05 genfor3_inst,
genif_inst_twice and override2_next have their enum values right (older
differences remain); v07_iface_twice_genfor3 is equal in the elaborated
mode.

Union law: yosys_issue_6406_sv_casts is converted by
`unsigned_union'(a)` (line 59, `typedef union packed unsigned { logic
signed [7:0] value; } unsigned_union;`), the 6401 form: a module union
typedef whose anonymous member's logic_typespec golden leaves without an
instance. Verified binary: CMP_EQUAL/equal in both modes.

Open row genscope_func_stream_slice_param, against golden on the verified
binary: key differences fall from 605 to 603, and idnew prints nothing. The
moved key is the stream law's `ref_obj 'LfsrIdxDw' 29:15 ^operation`, in
place of a parentless 0 constant. The row stays CMP_NOTEQUAL; the rest of
its distance (golden's dump is 2,100 lines longer) is elsewhere.

## Residues (tools/probe/v11u665repro/cases)

EP: the abstentions above, and v06_anon_var (STRICT_NOTEQUAL fullname,
older). Others: v05_* (enum right, older differences), v04_class (ours
writes no class enum). SC: b01/b09 (operation bound: golden's fresh
reduced constant), b03-b08, b10, b11, b13-b16 (shapes the law does not
cover or older differences; none moved away from golden: idnew 0). FN:
f01/f02 (`var reg`: fixed, the files of the module still differ at older
objects), f06, f07, f10, f12, f13. SS: s03 (no reference written). UC:
u02 (rc 4 on the base too), u04 (generate-for), u06 (package import plus
genif twice).

## Predicted movers (written before the gate)

- probe: the new cases of tests/probe/v11u665repro (47) and of
  tests/probe/r11u665repro (78, with ep25 moved in: 79) are new rows.
  The implementer's conversion r10vbuvm29repro/gv29_a_shapes. No other
  probe row moves.
- surelog: ForeachNettypeNone, StreamSliceParam, SystemCallSize, default
  and testflags: CONVERSION (six rows).
- uhdm2rtlil: enum_value_module_param, yosys_issue_6401_union_signed_cast,
  yosys_issue_6406_sv_casts, default and testflags: CONVERSION (six rows).
  genscope_func_stream_slice_param: content moves, status stays.
- svtests: none. The stream rows use `byte` slices. The query calls stand
  only in `$display`. The foreach arrays are logic, string or real. No enum
  member reads an identifier, and no row has a union cast. The bundled UVM
  has no identifier stream slice.
- No regression.

## Switch-off identity (before the gate)

Four runs per case: the pristine base binary (P); the verified binary under
`R11U665_OFF=1` (U); the verified binary under `R11V665_OFF=1` (V); the
implementer's binary rebased on 8ad517f19 (R). U must equal P and V must
equal R, in bytes and exit status.

- Default mode, every probe case (49332, the new ones included):
  0 differing (exit statuses: 0 x49319, 3 x1, 4 x12, the same on all four).
- -elabuhdm, the 6459 probe cases whose source holds a stream, a foreach,
  an enum, a bound call or a union: 0 differing (one case dies of SIGSEGV
  on all four binaries, the base included: older).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0 (law index current):

- probe: regressions=0 conversions=1 changes=0 only-fresh=126
  (r10vbuvm29repro/gv29_a_shapes, predicted; 126 = the 47 + 79 new cases).
- surelog: regressions=0 conversions=6 changes=1: ForeachNettypeNone,
  StreamSliceParam, SystemCallSize, default and testflags (predicted);
  CHANGE Earlgrey_0_1 testflags CMP_NOTEQUAL -> TIMEOUT (not predicted;
  an open row; below).
- uhdm2rtlil: regressions=0 conversions=6: enum_value_module_param,
  yosys_issue_6401_union_signed_cast, yosys_issue_6406_sv_casts, default
  and testflags (predicted).
- svtests: regressions=0 conversions=0 changes=0 (predicted).

Earlgrey_0_1 testflags (the slang timeout of 180 s, at a load near 11
beside the master's gate): rerun alone on its own command line, the
verified database is byte-identical to the pristine binary's, and the
pass's trace prints no line (no law fires in it). Times 107 s pristine and
101 s verified alone, up to 173 s for the same work as the load rose. The
timeout is the machine's; the row stays CMP_NOTEQUAL.

## Content scan

`scripts/content_scan.sh` of the gate against the control sweep of
8ad517f19 (the master's, run in another checkout): 342 pairs moved. 126
are the new probe cases (ONLY_SWEEP). The other 216 (and the 4 RAW pairs):

- 14 are the gate's movers: the 12 converted rows, gv29_a_shapes, and the
  open row genscope_func_stream_slice_param in both modes (read above:
  605 -> 603 key differences, no new key).
- Every other row was rerun with the pristine base binary on its own
  command line in this checkout:
  - surelog and uhdm2rtlil: 47 databases (ApbSlave, Tnoc, SimpleUVM,
    MiniAmiq, SeqDriver, Scoreboard, ibex_* x19, prim_lfsr_perm) are
    byte-identical to the verified ones.
  - sv-tests: 157 rows (bundled UVM, chapter-16/18, uvm-examples, tnoc),
    pristine against verified: 156 STRICT_EQUAL and tnoc RAW_STRICT_EQUAL.
    Against the control the first difference names the checkout path
    (`__FILE__` strings); ApbSlave's column shift of 53 on a
    svunit_defines.svh macro line is the difference in path length.
  - probe r11u123canon/arms/t07_nested_struct_dag16 (RAW): pristine and
    verified are byte-identical.

No content moved beyond the predicted rows.

## Slips

- An `rm -f` of a status file of mine (scratch, id/e1.rc) stood in a
  compound call through a variable, not in a call of its own with a
  literal path.
- The first gate start ran with a stale law index (generated before the
  last case moves); stopped by pid before any stage, the index was
  regenerated and the gate ran again in a fresh work directory.

The verifier's held-out cells were all written for this pass; no
independent second verifier ran.

## Landing check (master, land-change 1a)

On the landing binary (head after pass 664, built together with pass
663): 37 held-out cells in both modes (`landing/<cell>/dut.sv`: e01 to
e12 enum constants from parameters, b01 to b08 bound calls, s01 to s07
streaming slices, f01 to f06 foreach over `reg` and net arrays, u01 to
u05 union casts). Every run exits 0; 14 from not equal to STRICT_EQUAL
in default mode and 15 elaborated, 9 nearer, none further; in no cell
is the number of unreached objects above the base's (s01, s04, s05 and
s07 held new ones on the implementer's binary: fixed by the stream
sweep), and reached objects beyond golden rise nowhere. The first
clause pair of every law of both clause tables rerun (20 cells, both
modes): every run exits 0, 12 convert per mode, none further.

### The landing gate

Full gate on the landing binary (this pass and pass 663 built and
gated together, one commit each), exit 0, regressions=0 on all five
stages. Surelog suite: ForeachNettypeNone, StreamSliceParam and
SystemCallSize equal in both modes. uhdm2rtlil:
enum_value_module_param, yosys_issue_6401_union_signed_cast and
yosys_issue_6406_sv_casts equal in both modes; the downstream verdicts
unchanged. Probe: r10vbuvm29repro gv29_a_shapes from not equal to
equal, 126 new cases, all equal. sv-tests: no row moved. Content scan
against the control sweep: the converted rows, the new cases and one
open row, genscope_func_stream_slice_param (both modes), moved toward
golden as predicted (the slice's reference in place of a parentless
constant); no other row moved. Earlgrey_0_1, which timed out under
load in the verifier's gate, ran to its usual verdict.
