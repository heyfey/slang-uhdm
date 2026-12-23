# Pass 622 verification (v11u622repro): verifies r11u622repro

Verdict: **ACCEPT-WITH-FIX**.

| Law | Verdict |
|---|---|
| § connIpsBoundParamValue622 (R11U622_CONNIPSBOUND_OFF) | ACCEPT-WITH-FIX: a `defparam` target took the typed producer (fix § connIpsDefparamAbstain622v) |
| § childLoopCaLhsWindow622 (R11U622_CHILDLHS_OFF) | ACCEPT-WITH-FIX: wrong typespec kind / wrong encoding / wrong ref_typespec name in a child window (fix § lhsMintExact622v) |
| § loopCaLhsSelIdxFold622 (R11U622_LOOPLHSIDX_OFF) | ACCEPT-WITH-FIX: the same three, top window too (fix § lhsMintExact622v) |
| sweep connIpsReplacedSweep622 | ACCEPT-WITH-FIX: it left a minted constant in the unreached --elabuhdm copy (fix § unreachedCopyDropsMint622v) |

Base 56cfb2266 (the implementer worked on 07cdd0197; the patch applied with
`git apply -3`). Cases: `cases/{A,B,T,P}` here (residues and controls) and
`tests/probe/v11u622repro/cases/{A,B,T,P}` (STRICT_EQUAL in both modes, with
LAW). All grids ran in both modes (default, `--elabuhdm`).

## 1. Reproduction

The implementer's 60 cells x 2 modes on the rebased binary: golden differs
from the base 44 / 42, converted to STRICT_EQUAL 31 / 29, still not equal
13 / 13, equal on the base and not now 0: reproduced exactly. Switch
identity (R11U622_OFF; the three switches together): pristine bytes on
120 / 120 runs. idnew in --elabuhdm: g01, g02, g13, g18 (note 2 below).

## 2. Breaks found and fixed (each switched, R11V622_OFF drops all four)

1. **§ lhsMintExact622v (R11V622_LHSEXACT_OFF).** The left-side reach of
   childLoopCaLhsWindow622 / loopCaLhsSelIdxFold622 lands on the landed
   fold, whose mint is a DECIMAL over an `int_typespec`; the encoding copies
   (§ loopCaParamReadKeepsLiteral116 for `int`, § loopCaParamReadBitLogic568
   for `bit`/`logic`) run in the top module's window only. Golden's clone
   carries the declaration's own typespec and the value's own spelling:
   - typespec kind (an `int_typespec` golden has as `byte_typespec`,
     `integer_typespec`, `short_int_typespec`, `logic_typespec`): T t3, t5,
     t6, t7, t8, t11 (top window, byte), t12 (top, integer), t15, t16 (top,
     byte), t19, B b26, P x6. The landed right side has the same defect
     (T t1: base bytes = patched bytes, int_typespec where golden has
     logic_typespec), residue R1k of pass 116.
   - encoding (UINT decimal where golden has HEX `4'h4` / `32'h8` / `4'h8`):
     T t13 (untyped `4'h8`), t17 / t18 (int overridden `4'h4`), t21 (top,
     untyped `4'h8`), t23 (child, int `'h8`).
   - name: a select under a member path (`q.hi[IX]`, B b06, T t26): golden
     names the clone's ref_typespec `work@dut.g[0].q.hi[3].hi`, ours
     `work@dut.g[0].hi` (the landed right side writes the same: T t27).
   Fix: the reach abstains (the base's ref_obj stands) unless the parameter
   is declared `int` (any signing) or untyped with no range or signing, AND
   the elaborated value is a decimal (top window: an `int` needs no decimal,
   § 116 copies the spelling; a `bit`/`logic` one is exact when § 568's copy
   answers), AND no hier_path stands between the select and the assignment.
   Converted cells kept: x3, x5, t14, t24, b01..b03, b08, b14, b17, b21..b25,
   x4, t2, t4, t22, t25 and every implementer cell.
2. **§ connIpsDefparamAbstain622v (R11V622_DEFPARAM_OFF).** A parameter a
   `defparam` overrides (A a18: `mid m0; defparam m0.WB = 2;`): golden writes
   UINT:2 size 64 with no typespec (the override producer's form); the law's
   typed producer answered UINT:2 size 32 + ref_typespec + int_typespec
   (two objects golden lacks). isOverriddenParam and slang's isOverridden()
   do not see a defparam (§ defparamHidesTheOverride90v); the law now asks
   hierNodeOverridden90 and abstains. The `#()` override pair T t10
   (STRICT_EQUAL) keeps the law.
3. **§ unreachedCopyDropsMint622v (R11V622_UNREACHDROP_OFF).** In the
   `--elabuhdm` copy of a child's generate body that nothing reaches, the
   left-side constant the laws minted stood where the base wrote a junk
   ref_obj (golden's file holds neither): key `constant ^operation`, golden /
   base / implementer = g01 1 / 3 / 5, g02 1 / 3 / 5, g13 2 / 3 / 4,
   g18 2 / 4 / 6. The replaced ref_obj cannot go back (the arm returns
   before the reference gets its parent and span), so the sweep now takes a
   minted constant nothing reaches out of its unreached holder (operation
   operand, bit-select index, part-select / indexed-part-select bound) and
   out of the file with its own typespec. After the fix the same key reads
   g01 1 / 3 / 3, g02 1 / 3 / 3, g13 2 / 3 / 3, g18 2 / 4 / 4; objects beyond
   golden's multiset (base -> verified): g01 56 -> 52, g02 56 -> 52,
   g13 25 -> 23, g18 48 -> 44; objects of golden missing 2 -> 0 (g01, g02).
   g01 / g02 still read `int_typespec ^ref_typespec` 7 against golden 5 and
   base 5: those are golden's two 3:22 constants' typespecs (reached, the
   law's conversion) plus the base's two junk 3:32 `^operation` constants of
   the RIGHT side (the landed § genCaChildLoopSelFold21), not this pass's.

## 3. The master's notes

1. The sweep touches only objects the laws recorded (connIpsReplaced622:
   the replaced references; connIpsMinted622: the left-side constants), not
   any object that matches; with the three law switches set nothing is
   recorded and the bytes are pristine (switch identity below; the 895 open
   probe cases below). It has no switch of its own; its new half has
   R11V622_UNREACHDROP_OFF. The references it erases are the laws' own
   replaced ref_objs left without parent or span (`ref_obj 'BW' 0:0 ^-`,
   unreached) and the first, discarded emission's references in the
   --elabuhdm cells (g01 lines 197/209 of the base): objects the base wrote,
   golden lacks, inside this pass's cells only.
2. Answered in fix 3: patched held MORE of `constant ^operation` than golden
   and than the base in the four cells; fixed, now equal to the base's count.
3. Wide pairs replaced (CLAUSES): h01/h23 -> P x1/x2 (the same two selects
   trade places between the port connection and the continuous assignment;
   x1 converts, x2 equal on base and now); h01/h09 -> h01/A a01 (the same
   two localparams moved into a package, `a[3:0]` kept; a01 equal on base
   and now); g21/g23 -> B b21/b20 (`q[BW]` against `q[BW:BW]`, top module;
   b21 converts with the constant parented at the bit_select, b20 equal on
   base, bound parented at the param_assign).
4. Law A's predicate, cells (default / elab): imported package parameter
   a01 (keeps, = golden); `$unit` h11; localparam computed from a localparam
   a03, a17 (convert); overridden, two instances with different overrides
   a04 (converts, per-instance values); override by a parent parameter a27
   (abstains, residue); defparam a18 (fixed, abstains, residue); `$bits(T)`
   a05 (abstains, residue); genvar base a06 (abstains, residue); `+:`/`-:`
   h14, a28; input / output / inout h01, h18, a07; named / positional
   a08; instance array a09 (converts; default mode keeps the base's
   `work@dut..d.a` fullname, STRICT_NOTEQUAL fullname, a residue of the
   base); interface instance a10 (abstains, residue); child in a generate
   scope h12, h13, a35 (WB converts, the gen-block localparam LB is h28's
   residue); default mode: golden folds in both modes, the law too. Forms:
   `bit [7:0]` a11, untyped `'h2` a12 / `4'b0010` a13 (the base abstains on
   the based value, converts the decimal width: toward golden, residue),
   typed expression a14, untyped expression a15, constant function a16,
   shortint/longint a19, enum a20, `~sel` a21, `?:` a22, two-dim `m[1][..]`
   a23 (abstains), struct member `s.f[..]` a24 (abstains), unpacked
   element a30 (abstains), concatenation a31, also read by a net a32,
   literal width a33, `WB[1:0]` a34 (abstains). The mirror rule h04 keeps
   the base's bytes.
5. Laws B and C widen § genCaChildLoopSelFold21's child window (right side
   only) to the left side, and the arm's left-side gate (`!inLhs ||
   inPsBound`: part-select bounds of the top window, § genLoopDirectBoundPaConst262)
   to a bit-select index. Edges: two instances with different overrides b01
   / b24 (convert); child inside a parent gen-for b02 / gen-if b03 (convert);
   nested loop g14 / top b27 (keep); gen-if g15 (abstains); named block
   inside the body b04 (keeps the base's bytes, residue); left-side
   concatenation b05 (STRICT_NOTEQUAL col: the base's concatenation span,
   toward golden); struct member b06 (abstains after fix 1); two-dim
   `q[b][IX]` / `q[IX][b]` b07 / b07b (keep the base's bytes, residue);
   part-select bound b08 / b20 / b22, index b19 / b21 / b23; interface child
   b18 (golden folds there, ours now equal at the site; the cell stays
   CMP_FAIL at the base's gen_for named_begin); package parameter index
   b09 / b09b / b09c, gen-block localparam b10 / b10b / b13, `$unit` b11,
   `always_comb` b12: base bytes.
6. Law A's two sites are both in `UhdmExporter::emitExpr` (src/ExprEmit.cpp):
   the lambda `connIpsBoundValue622` (defined beside
   `unitParamFold433` near the operatorAttrsListed403 block) is called
   (SITE 1) in the RangeSelect arm's indexed part-select emission, where
   `ips->Base_expr` / `ips->Width_expr` are set after `genLpUseFoldBound47`
   (`if (auto* v622 = connIpsBoundValue622(rs.left(), b, ips))`), and (SITE 2)
   in the generate-scope port-connection fold of the same arm, before the
   `tryEval557(gcx9, rs.left())` computed-base mint
   (`if (auto* v622 = connIpsBoundValue622(rs.left(), nullptr, ips)) bf9 = ...`).
   SITE 2 is the site pass 623 (connIpsBaseReduceEnc, verified beside)
   also changes.
7. All 895 structurally open probe cases (pc621 cells, default mode,
   PRISTINE = base, PATCHED = verified binary): 0 cases whose bytes move.
8. First sv-tests run: the gate below.

## 4. Clause table and coverage

`../r11u622repro/CLAUSES` holds every law's clauses: the implementer's,
three pairs replaced (note 3), and the fixes' clauses. The fixes' clauses
are abstentions (A): golden folds outside them (the residue cases named),
the law keeps the base's ref_obj there. unreachedCopyDropsMint622v's pair
is g13 / g18 run in --elabuhdm against the same cases in default mode
(nothing is unreached there): the mode is the one property.

Coverage of the held-out grid (A, B, T, P: 95 cells per mode, default /
elab): golden differs from the base in 83 / 83; converted to STRICT_EQUAL
41 / 42; moved toward golden without reaching it 6 / 5 (a09 default: the
base's `work@dut..d.a` fullname; a12, a13: the decimal width converts, the
based base abstains; a35: WB at golden's objects, LB is h28's residue;
b05: the base's concatenation column; b18: golden's objects at the site,
the base's gen_for named_begin); the base's bytes 36 / 36 (the residues
below and controls whose golden differs elsewhere); equal on the base and
not now 0 / 0. Keys (kind, name, parent kind) the verified binary holds
more often than both golden and the base: none that is not golden's own
object plus a base leftover counted in the same key (a12, a16, a20 read
one each: the law's constant or typespec golden holds, beside the base's
loc-less constant / range typespec). Before the fixes the implementer's
binary held such keys in a18, b26, t3, t5..t8, t11, t12, t15, t16, t19
(the int_typespec golden lacks) and wrote wrong fields in t13, t17, t18,
t21, t23 (encoding) and b06, t26 (name).

## 5. Residues (base bytes, ranked by reach)

1. Non-`int` parameters on the left side (t3, t5..t8, t11, t12, t15, t16,
   t19, b26, x6) and the same on the right side (t1, landed): the clone's
   own typespec kind.
2. Based values / overrides (t13, t17, t18, t21, t23): the clone's spelling.
3. Member-path selects (b06, t26; right side t27): the ref_typespec name.
4. Law A: defparam a18, override by a parent parameter a27, genvar a06,
   `$bits` a05, interface instance a10, two-dim / member / unpacked bases
   a23, a24, a30, based untyped localparam a12 / a13 (WB), and the
   implementer's h04, h10, h17, h24..h28.
5. Laws B/C: b04 (named block in the body), b07 / b07b (two-dim select),
   g15 (gen-if).

## 6. Switch-off identity (verified binary)

155 cells x 2 modes: R11U622_OFF -> pristine bytes 310 / 310; the three
R11U622_* switches together -> pristine 310 / 310; R11V622_OFF -> the
implementer's binary's bytes 310 / 310.

## 7. Gate (verified binary, stages probe surelog uhdm2rtlil svtests)

Predicted movers (written before the gate): probe: only-fresh for the new
cases of r11u622repro and v11u622repro, no existing row moves; surelog:
none; uhdm2rtlil: dyn_packed_row_nonzero_lsb_idx and
fill_const_instance_port convert (both modes); svtests: none.

Result: exit 0. probe regressions=0 conversions=0 changes=0
only-fresh=89 (45 r11u622repro + 44 v11u622repro cases, all EQUAL);
surelog regressions=0 conversions=0 changes=0; uhdm2rtlil regressions=0
conversions=4 (dyn_packed_row_nonzero_lsb_idx, fill_const_instance_port,
default and testflags: CMP_NOTEQUAL -> CMP_EQUAL); svtests regressions=0
conversions=0 changes=0. Movers = prediction.

## 8. Content scan (gate against control/56cfb2266)

Pairs with different bytes 48412: STRICT_EQUAL 48114, ONLY_SWEEP 89 (the
new cases), RAW_STRICT_EQUAL 4 (Tnoc default / testflags and sv-tests'
generated tnoc: the trace shows only the child window opening, 742 times,
and no fold, veto or sweep line; one probe case of r11u123canon), content
moved 205 (NOT_EQUAL 203, STRICT_NOTEQUAL col 2: ApbSlave). Each of the
205 was rerun with the PRISTINE binary on its own command line in this
worktree: 201 read STRICT_EQUAL (`--canon-fullname 2`) against the gate's
database (the worktree path noise: the UVM rows, ibex / prim rows, sv-tests'
UVM rows, ApbSlave), 4 read NOT_EQUAL: the four conversions
(dyn_packed_row_nonzero_lsb_idx, fill_const_instance_port, both modes).
No open row's content moved; no uhdm2rtlil row moved bytes while staying
not equal.

## Landing check (master, land-change 1a)

The verified patch on the head it lands on, two landings after the
base it was verified on (passes 623 and 620; the appended sections of
src/law/LawState.h are all kept, src/ExprEmit.cpp merged without a
conflict). Pass 623 changed the value kind of the folded base of a
generate scope's port connection, the second site of the
port-connection law here, so the check covers both passes' cells.

38 held-out cells (sources under `landing/`), default mode and
`--elabuhdm`:
- a01-a21, the port-connection law: the parameter in the base only,
  the width only, the same parameter in both, `-:`, two ports, two
  instances, parameters of the header, untyped localparams, the
  select inside a concatenation, the instance in a generate-if and in
  a generate-for (the base a parameter, the genvar times and plus a
  parameter), an output's select, a parameter of value 0, a
  positional connection, a select of a local vector, a `logic [3:0]`
  parameter, the module instantiated twice under a top, a localparam
  computed from another.
- b01-b17, the left side in a child's generate-for: the parameter in
  the base, in base and width, an `int`, an untyped and an `int
  unsigned` parameter, one iteration, an override by the same and by
  another value, two statements, a bit-select index in the child with
  and without the genvar, a localparam of the body, the child twice,
  twice with two overrides, in a generate-if of the parent, the right
  side reading the parameter too, `-:`, and `always_comb` in the loop.

Read: all 35 cells that are not equal on the head become STRICT_EQUAL
in default mode (33 of 33 in the elaborated mode); the cells equal on
the head stay equal. `idnew.py` prints nothing in any of the 76
cell-modes and the count of objects beyond golden's rises in none. In
b01 and b08, elaborated mode, equal before and after, four unreached
references to the parameter that golden's file does not hold leave
ours (objects beyond golden 51 to 47 and 101 to 97).

The 48 cells of pass 623's landing check
(tools/probe/v11u623repro/landing), both modes, on this binary: every
database is byte-identical to the head's.

Pairs rerun: P/x1 / P/x2 swap the two selects between the connection
and a module continuous assignment and nothing else; g25 / g14 differ
in the outer loop alone; B/b21 / B/b20 in `q[BW]` against `q[BW:BW]`
alone. The clause of the unreached copy is two cells with their
counts against golden's, not a pair.

### The landing gate

Full gate (five stages) on the landing binary, exit 0, no regression
in any stage. Movers, as predicted: dyn_packed_row_nonzero_lsb_idx and
fill_const_instance_port of uhdm2rtlil convert in both modes; 89 new
probe cases, all equal; no mover in the Surelog suite, sv-tests or the
downstream stage. Bytes against the control sweep of the head: the
four converted databases and no other (Surelog suite 0 of 1242,
uhdm2rtlil 4 of 3132). Content scan over the four stages that keep
databases: the four converted databases and the new cases; no open
row moved, so the sweep before the save erased nothing outside the
pass's own cells.
