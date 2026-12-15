# Pass 742, verifier (v11u742repro)

Base d5ab923b4 (Surelog and UHDM v1.96).  The implementer's patch was applied
in the same worktree; its binary had the md5 of the tree's build
(8f130cb2331f6b5ef0d4a5d563d93384).  Equality is judged with the collection
on.  Direction everywhere: golden (Surelog) first, ours second.

## Verdict per law

| Law | Verdict |
|---|---|
| § importedPkgVecDefCloneFolds742 | ACCEPT-WITH-FIX: the bare-name abstention missed a QUALIFIED bound (`[q::QW:0]`, `[p::W:1]`), where the fold wrote a size and a span golden does not write; fixed by § qualNameBoundAbstains742v |
| § topDefNetPkgTdCloneFolds742 | ACCEPT-WITH-FIX: the same hole and the same fix; its bare-name abstention is a true boundary (see item 3) |
| § defGenHdrBitsTypeFolds742 | ACCEPT-WITH-FIX: it folded `$bits` of a typedef whose declared type is another named type, where golden keeps the call (6 cells, one of them equal on the base); fixed by § bitsNamedTdKeeps742v.  Extended to the loop's step by § genStepBitsFolds742v.  Its nesting clauses are restated (golden's rule is about the unqualified type NAME, not the nesting) |

No suite row converts.  Key distance (object keys golden and ours do not
share, idlist), base -> verified binary, the same in both modes:
ibex_top 11541 -> 11497, ibex_top_tracing 15263 -> 15219 (the implementer
wrote 15347 -> 15303 for the second row; the move, 44, is the same).  No key
above both golden's and the base's count on either row.

## Fixes (all in the verified patch, each switched)

1. § qualNameBoundAbstains742v (src/ModuleEmit.cpp, `rangeHasQualNameBound742v`,
   `bareBoundAbstains742`; switch R11V742_QUALBOUND_OFF).  The abstention
   helper saw only an `IdentifierName` bound.  On `[q::QW:0]` (the master's
   x06) and `[p::W:1]` both laws folded the bound to `UINT:3`, vpiSize 64, span
   over the first token only (8:18-8:19), with no typespec.  Golden has
   vpiSize 32, span 8:18-8:21, and a ref_typespec named after the clone whose
   actual is the clone's own `int_typespec` copy (instance package `q`).  Both
   laws now abstain there too (base bytes).  Cells: L/l05, l11 (law 1) and
   L/m05, m11 (law 2).
2. § bitsNamedTdKeeps742v (src/TypeEmit.cpp, the `$bits` arm; switch
   R11V742_NAMEDTD_OFF).  Golden keeps `$bits(X)` when X is a typedef whose
   declared type is itself a NAMED type: an alias (`typedef t_t u_t`, N/n02;
   `typedef m_t n_t`, N/n33, STRICT_EQUAL on the base and broken by the
   implementer's binary), a named base with dimensions (`t_t [1:0]`, V/v05,
   N/n41; `t_t ua_t [2]`, V/v06; `m_t [1:0]`, N/n34), or a type parameter
   (`typedef TP r_t`, V/v17).  A keyword base with dimensions (N/n03, n04,
   n42), an enum over a named base (N/n36) and a struct over one (N/n35, V/v16)
   fold.  The law now abstains on a named target (base bytes in all 7 cells).
3. § genStepBitsFolds742v (src/ModuleEmit.cpp, the plain-assignment step of a
   gen_for; switch R11V742_GENSTEP_OFF).  Golden folds `$bits(t_t)` in the
   loop's step as in its condition (V/v01; the same step over a literal, V/v01c,
   is the base's).  V/v01 goes from CMP_FAIL to STRICT_EQUAL.  A COMPOUND step
   is not reached: Surelog does not finish on `i += $bits(t_t)` (below), so
   golden cannot be measured there.

A fourth attempt was measured and taken back: letting both laws fold an
UNQUALIFIED bare-name bound.  For law 2 (C/c15, L/m06, x04) the fold STRIPS
golden's typed constant, which the base's typedef-context arm already writes
(go +1, FLAG).  For law 1 (A/b01, b06, L/l06) the fold writes golden's constant
key without its ref_typespec and int copy (dump lines grow).  See item 3.

## The master's items

1. **Reproduced.**  The implementer's 92 cells are STRICT_EQUAL in both modes
   on its binary and on the verified binary.  The 22 neighbour runs are 738
   H/h01-h05, h13, h15 and 734 A/a06, a11-a13, both modes: CMP_FAIL ->
   STRICT_EQUAL, no FLAG.  Neighbour passes 111, 500, 638, 690, 725, 730, 734,
   737 and 738, with their verifiers, tests/probe and tools/probe: 1603 cases
   x 2 modes.  3184 runs are byte-identical; the 22 above differ; every exit
   status is 0.  The cells of pass 500 that regressed in the implementer's
   first gate (r11u500 TB/tb13, v11u500 att/a10) are byte-identical to the
   base.  ibex rows: see the top.
2. **Held-out cells** (the master's lc742 cells, read only; default mode,
   tot g/p/n, oo = keys beyond golden, go = golden's keys missing; base ->
   verified):
   x02 and x05 are STRICT_EQUAL in both modes.

   | cell | oo | go | idnew |
   |---|---|---|---|
   | x01 | 24 -> 18 | 34 -> 32 | 0 |
   | x03 | 41 -> 29 | 68 -> 66 | 0 |
   | x04 | 32 -> 23 | 40 -> 40 | 0 |
   | x06 | 23 -> 17 | 32 -> 30 | 0 |

   What is left, and whose ground it is:
   - In all four, the `import_typespec` is parented by the module (golden
     unparented): another cause.
   - x01:
     - the clone of a net in a generate block takes the declaration's span
       (17:5), where golden takes the typedef's (3:11);
     - golden has per-declaration copies for the variable, the function
       argument and the return (pass 739's ground);
     - `g[0].w` bit-select constants are unparented.
   - x03:
     - the clones of `typedef t_t u_t` keep `W-1` (golden folds them).  This
       is the same fold at a place law 1 does not reach, behind the
       typedef-of-typedef cause the implementer named (A/b10, failing on the
       base as a top too);
     - `[H:1]` keeps the bare-name ref_obj (item 3);
     - the module copies of the package typedefs are parented by the module.
   - x04:
     - `w_t [W:0]` (item 3);
     - the `var t_t n3` clone that golden parents by the variable;
     - the generate net's clone span.
   - x06:
     - `[q::QW:0]` now keeps the base's ref_obj (fix 1);
     - the `int_typespec` of the imported `QW` is parented by the parameter
       (golden: by a ref_typespec).

   Nothing else in them is this pass's fold.
3. **Bare-name bound.**  Golden's form, proven on pairs:
   - The pair A/a01 (`[W-1:0]`) against A/b01 (`[W:0]`) shows it.  An
     operation folds to a plain constant (INT:3, size 64).  A bare name folds
     to UINT:3, size 32, with vpiTypespec: a ref_typespec named after the
     clone (`t_t`, full name `t_t`; `work@mid.p::k_t` in the module's package
     copy) whose actual is a NEW `int_typespec`, one per clone.  That copy
     carries the parameter type's span (2:13-2:16), vpiSigned, the parameter's
     package as instance, and the ref as parent.
   - **Law 2 (C/c15):** the base already writes exactly this form at the top
     net through the typedef-context arm.  The fold removes the reference
     (measured: go 10 -> 11).  The abstention is a boundary, written as a
     B line.
   - **Law 1 (A/b01, b06, L/l06, l07):** the fold path writes golden's
     constant WITHOUT the reference and the copy.  Measured: the ref_obj key
     becomes golden's constant key, but the cell's dump moves away (b01 gn 200
     -> 261).  Writing the form needs a typespec copy per clone, for every
     parameter type (int, logic vectors, untyped), with the instance package
     and Surelog's span for a qualified name (8:18-8:21 for `q::QW`).  That is
     a law of its own (route the def clone's bare bound through the arm that
     writes it for the top net).  Kept as a named abstention, now with my
     cells L/l06, l07 beside A/b01, b06.
   - Axes varied, laws 1 and 2: an operation of two parameters (L/l02, m02),
     `(W-1)` (l08, m08), `W*V/2-1` (l09), an ascending range (l03, m03),
     another package's parameter (l10, m10), an enum typedef (l04, m04: the
     base is already equal), an interface (l12: the base writes no clone,
     another cause) and a program (l13: toward golden).  Also a module in a
     generate-if beside a second instance (l14), a parameter override with
     output ports only (l15), the top's wire in a generate-for (m12) and the
     top's var and wire (m13: toward golden; another cause remains).  Every one
     of l01-l03, l08-l10, l14, l15, m01-m03, m08 and m10 converts to
     STRICT_EQUAL in both modes.
   - The "instantiated" boundary: a module that nothing instantiates IS a top
     for Surelog (A/a02).  A module in a false generate branch is neither,
     and its clone folds as golden (A/a15, a17; another cause remains).
4. **§ defGenHdrBitsTypeFolds742 clauses.**  The implementer's pairs d12/d28,
   d12/d47, d48/d46 and d48/d45 each varied two properties (a header
   parameter or a localparam added together with its read; a type parameter
   against a package struct and a localparam).  They are replaced by
   one-property pairs, which hold:
   - V/v13 against v13b (module parameter read);
   - V/v14 against v14b (localparam read);
   - V/v19 against v18 (localparam read inside a struct; `Cfg.AW` is the same
     clause);
   - V/v16 against v15 (`$bits(TP)`).

   The nesting clauses (d23, d24, d27, d31) hold for their cells, but golden's
   rule is about the argument.  An UNQUALIFIED type name keeps the call in a
   nested generate block or a generate region (N/n11, n21, n31).  A keyword
   type or a package-qualified name folds there (N/n15, n16, n17, n25, n26;
   V/v32).  The law abstains on those (base bytes): an A line.

   Attack cells:
   - step: fold in golden, now reached (fix 3);
   - `$bits` on the left of the condition (V/v02) and as the whole init
     (V/v03): equal;
   - inside `$clog2` (V/v04): golden folds; the base writes a ref_obj
     `$bits(t_t)`; the law does not reach it (A);
   - enum (D/d38) and keyword packed or unpacked arrays: fold; arrays over a
     named type: keep (fix 2);
   - a variable of the typedef (V/v07): the base's fold, law silent;
   - top (D/d02) against twice-instantiated (D/d42, V/v31, two different
     overrides): equal;
   - interface (V/v33, D/d33): law silent;
   - program (V/v34): the law fires, but the object is not reached, so the
     bytes differ and the content is STRICT_EQUAL to the base;
   - localparam (D/d05), continuous assignment (D/d16), procedural for loop
     (V/v09): law silent, base bytes;
   - a case item (V/v24): golden folds; the law does not reach it (A).

   Setting the flag around `emitCaseItem` would also reach the item's body,
   where golden keeps `$bits` in an assignment.  The pass-500 cells read as
   on the base; the Surelog rows are in the gate.
5. **UH0700.**  Minimal source (any place, not only a generate header):

       module dut (input logic [3:0] a, output logic [3:0] b);
         localparam int K = 4;
         localparam int L = $bits(logic [K:0]);
         assign b = a;
       endmodule

   `surelog -parse -nobuiltin -nocache dut.sv` exits 4 with:

       [ERR:UH0700] dut.sv:3:28: Unsupported expression "<n<> u<66> t<IntVec_TypeLogic> p<77> s<76> l<3:28> el<3:33>>   localparam int L = $bits(logic [K:0]);".
       [ERR:UH0700] dut.sv:3:35: Unsupported expression "<n<> u<75> t<Constant_range> p<76> c<70> l<3:35> el<3:38>>   localparam int L = $bits(logic [K:0]);".

   A module parameter K gives the same, and so does a generate-for condition
   `$bits(logic [K-1:0])`.  `logic [3:0]` and a package parameter
   (`[p::W-1:0]`) are accepted.  IEEE 1800-2017 20.6.2 allows `$bits(data_type)`
   with a constant range, so the LRM decides it.
6. **pmp_cfg_t.**  The verified binary shows the same as the implementer's.
   The module-level copy starts at 433:11, where golden's starts at 114:47.
   Golden also has about 70 per-reference copies of the struct (spans 114:47,
   134:46, 433:11) where ours has 2.  The per-declaration copying stands in
   front of the span.
7. **Beside passes 736 and 739.**  Pass 739 (UhdmExporter.cpp `final739`,
   TypeEmit.cpp `lawSOwnRangeVec739`, `bareScalarTdCopyOfFresh16`,
   `bareScalarTypedefVarTs`) copies the LAW S bare copy of the typedef object
   a declaration's reference points at.  That object is reached through
   `defTdToTop9`, and its range vector is cloned bound by bound (constants
   with their typespec reference shared).  Where that object is this pass's
   clone (portVectorTypedefClone, law 1; materializeDefNetTs's typedefClone,
   law 2), 739's copies inherit the FOLDED bound in place of the operation.
   No hunk of either pass edits the other's lines.  The hunks stand in
   different functions of ModuleEmit.cpp, TypeEmit.cpp and LawState.h (both
   append at its end: a textual conflict only).  Pass 736 (ParamEmit.cpp,
   ExprEmit.cpp, UhdmExporter.cpp) shares no function with this pass.  Two
   cells for the master's rebase:
   - M/m01_port_and_two_locals (tests/probe/v11u742repro): an importer
     instantiated once, a port and two locals of `logic [W-1:0]`.  STRICT_EQUAL
     on this base.  After the rebase each local must hold its own copy with
     its own FOLDED range.
   - L/m13_top_var_and_net (tools/probe/v11u742repro): a top with a `var` and
     a `wire` of the typedef (law 2 plus 739's per-declaration copies).  M/m02
     is the bare-bound twin of m01, where the clone keeps the ref_obj: there
     739 must copy the reference, not a constant.

## Surelog bugs

- UH0700 on `$bits(logic [K:0])` over a module parameter or localparam (item 5).
- A generate loop whose step is `i += $bits(t_t)` does not terminate.  Surelog
  compiles `g[0]` again and again (61833 `CP0335 Compile generate block
  "work@dut.u.g[0]"` lines in 180 s, stopped by the cell runner).  The source,
  kept in the verifier's scratch and not in the patch:

      package p; parameter int W = 4; typedef logic [W-1:0] t_t; endpackage
      module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
        for (genvar i = 0; i < 4; i += $bits(t_t)) begin : g assign b = a; end
      endmodule
      module dut (input logic [3:0] a, output logic [3:0] b); leaf u (.a(a), .b(b)); endmodule

  IEEE 1800-2017 27.4 and 20.6.2: `$bits(t_t)` is 4, so the loop has one
  iteration.  Not usable as a cell.

## Switch-off identity

The verified binary, 197 cells (the implementer's, mine, the master's x01-x06)
x 2 modes, 394 runs, every exit status 0:
- every switch of the pass off (three R11U742, three R11V742): pristine
  bytes, 394/394;
- `R11U742_OFF=1 R11V742_OFF=1`: pristine bytes, 394/394;
- `R11V742_OFF=1` alone: the implementer's binary's bytes, 394/394.

## Grid

The verified binary, both modes: 136 cells STRICT_EQUAL.
- The implementer's 92.
- 38 of mine under tests/probe/v11u742repro (LAW files).  Of these, 10 are
  pristine-equal partners: law-silent cells and the keep side of a pair.
- The master's x02 and x05.
- 4 cells that are equal on both binaries and stay under tools (L/l04, m04,
  m12, V/v28).

lcobjects: no FLAG, idnew 0, no new unreached object.  Residues are under
tools/probe/v11u742repro/cases with the reason in CLAUSES.

## Gate

Predicted movers (written before the gate):
- probe: regressions=0; only-fresh = the 92 implementer cases and the 38
  verifier cases, all EQUAL; no other case moves.
- surelog: regressions=0, no mover.
- uhdm2rtlil: regressions=0, no conversion; ibex_top and ibex_top_tracing
  move content (both modes).
- svtests: regressions=0, no mover.

The gate, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary through the sweep lock, **exited 0**:
- probe: regressions=0 conversions=0 changes=0 only-fresh=130 only-committed=0
- surelog: regressions=0 conversions=0 changes=0 (Google testflags TIMEOUT as
  in the baseline; Earlgrey_0_1 did not time out)
- uhdm2rtlil: regressions=0 conversions=0 changes=0
- svtests: regressions=0 conversions=0 changes=0 (EQUAL=1791 of 2346)

The movers are as predicted.

Content scan against the control sweep of d5ab923b4: content moved on 134
pairs.
- 130 are ONLY_SWEEP: the new probe cases.
- 4 are NOT_EQUAL: uhdm2rtlil ibex_top and ibex_top_tracing in both modes,
  the target rows.  Toward golden: 44 keys nearer in each, no key above
  golden and the base.  These are the only uhdm2rtlil rows whose database
  moved while the verdict stayed (the downstream stage can move only there).
- 2 are RAW_STRICT_EQUAL (bytes only): a pass-123 canon probe case and the
  sv-tests tnoc row.

No other row moved.

## Landing check (master, land-change 1a)

The verified patch on the head three landings later (passes 736, 739
and 741 beneath it; one textual conflict, the appended sections of
`src/law/LawState.h`, both kept whole). Six held-out cells of the
master (`landing/x01` to `x06`: an importing module instantiated twice
and under a generate loop, the import forms, a typedef of the typedef
and bare-name bounds, nets of the top and of an inner module, `$bits`
in generate headers, two packages with explicit imports) and the 10
cells of the first pairs, in the default mode and with `-elabuhdm`,
control binary of the head against the landing binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No key above golden's and the control's count; no new
  object.
- x02 and x05 go from CMP_FAIL to STRICT_EQUAL in both modes. x01,
  x03, x04 and x06 stay CMP_FAIL, nearer (golden's objects ours lacks
  in x03 61 to 59; our objects beyond golden in x01, x03, x04 and x06
  fall). In x03 and x04 the count of typed references under a
  constant falls below the control's (golden 18, control 14, landing
  13; golden 12, control 11, landing 8): by place every one that left
  stood where golden has none (7:25 in x03, 3:18 in x04), a surplus
  of the control.
- The pass's own 191 cases (both directories, tests and tools) on the
  landing binary against the verifier's binary: every case that reads
  STRICT_EQUAL on the verifier's binary reads STRICT_EQUAL on the
  landing binary (134 per mode). 36 cells differ in bytes, by pass
  739 on the head (its per-declaration copies); the three residue
  cells with a key above the verifier's count (r11u742repro A/b13,
  v11u742repro L/m05 and L/m11) give the same bytes on the head's
  control binary and on the landing binary, so this pass moves
  nothing there. The two merge cells the verifier named (M/m01
  equal, L/m13 a residue) read as on its base.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage, no conversion and no change on any
stage; the 130 new probe cases read EQUAL. Content scan against the
control sweep of the head: ibex_top and ibex_top_tracing in both
modes (open before and after, toward golden) and nothing else; the
downstream verdicts are the baseline's.
