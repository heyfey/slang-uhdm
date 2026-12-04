# v11u572repro: verifier of pass 572 (r11u572repro)

Verdict: **ACCEPT-WITH-FIX**. Matrix slang v12.2, Surelog / UHDM v1.92.
Base fea3398d6 (the implementer worked on 5ce8f7dd2, same source). Direction
in every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.

## 1. Reproduction

- The implementer's patch applies with `git apply -3` at fea3398d6; the
  patched build is byte-identical to the implementer's frozen binary.
- Grid of the implementer's 49 cases: every cell of the README table
  reproduces (40 cases under tests/probe/r11u572repro EQUAL in the probe
  harness).
- Suite movers: ComplexExprSize and ParamUnsignedLiteralSignext default and
  testflags CMP_EQUAL; RealLiteralSeparators stays CMP_NOTEQUAL. Probe:
  r11u425repro/cases/OB/ob02 STRICT_NOTEQUAL -> EQUAL;
  v11u160repro/cases/CP/y06 differ:type -> differ:name.

## 2. Full on/off scan (the scope the implementer did not cover)

`scan.py` (this directory): the implementer's binary run twice per row, with
and without `R11U572_OFF=1`, over the whole probe set and the surelog and
uhdm2rtlil suites in both modes (42633 runs, fence-filtered, no golden read).

| corpus | SAME | DIFF | rejected by both |
|---|---|---|---|
| probe | 37777 | 32 | 1 |
| surelog default / testflags | 566 / 563 | 3 / 3 | 312 / 310 |
| uhdm2rtlil default / testflags | 1461 / 1461 | 0 / 0 | 72 / 72 |

The DIFF rows, each accounted for:
- 28 implementer cases under r11u572repro (the law's own cases);
- r11u425repro/cases/OB/ob02 (converts), v11u160repro/cases/CP/y06 (one
  difference further), v11u487repro/cases/VV/vv08 (stays NOT_EQUAL; the
  constant's typespec is now golden's int_typespec): the implementer's named
  set;
- ComplexExprSize, ParamUnsignedLiteralSignext (convert), RealLiteralSeparators
  (moves toward golden, stays CMP_NOTEQUAL), both modes;
- r10v182repro/v182_g_names: run-to-run ordering noise (sorted dumps
  identical; three on/off reruns byte-identical; EQUAL on the verified binary).

No row outside the named set has a different database. sv-tests was not
scanned on/off; its verdicts are held by the gate.

## 3. Attack grid (148 new cases, `vgrid.sh`, results in `grid.txt`)

pristine = base binary, pat = implementer's binary, fix = verified binary.
Cases that judge EQUAL or STRICT_NOTEQUAL on the verified binary are under
tests/probe/v11u572repro/cases/{AT,OB,RE,UC} (104, with LAW files); the
NOT_EQUAL ones under cases/ here (44).

Axes: AT every integer-atom type (byte, shortint, longint, integer, time;
signed / unsigned), `'b`/`'B`/`'h`/`'H`/`'o`/`'d`, signed based, unsized and
unbased fills, x, digit separators, wider and narrower than the type, typedef
and type-parameter types, header / body / localparam / package / class /
interface / generate / function scope, override by instance, by parameter,
by defparam (one instance, two instances, multi-assignment, same value), read
in a cont_assign, a range, a generate condition, another parameter, an
initial block; OB `1'b1`/`1'b0`/`1'h1`/`1'd1`/`1'sb1`/`1'bx`/`2'b01`/`'1`/`1`,
read by a cont_assign, always, port connection, if, ternary, concat, select,
negation, two reads, overridden wider / narrower / by defparam, package,
interface, generate, `[0:0]` / `signed [0:0]` / `[1:0]` ranges; RE real,
realtime, shortreal, header parameter, package, expression of reals, whole
values (2.0, 1.5e1, -2.0, 0.0, 1.5e3, shortreal 4.0), exponent, tiny, negative,
separators, onto 1, 8, 32, 64, 128 bits, byte, part select, initial,
variable initializer, port, function argument, override, two instances;
UC `$signed`, parameters, one element, nested, decimal / octal / signed
operands, reductions of a parameter, widths 8 to 72 onto 32 / 63 / 64 / 72 /
128, byte / bit / int / integer / struct / part-select / concat / unpacked
element Lhs, net declaration assignment, localparam, range bound, function
argument, inside an expression, generate, two instances.

| | pristine wrong -> fix right | pristine right -> pat wrong | pristine right -> fix wrong |
|---|---|---|---|
| cells | 65 | 1 (at01_time_hex_read) | 0 |

## 4. What broke and the fixes (each switched, inside the law's own switch)

1. `time` with a hex literal (§ atomTypedLitElabAdjust572). ExprEval::size
   has no `time_typespec` arm (UHDM templates/ExprEval.cpp:1690, `default:
   invalidValue = true`), so adjustSize keeps orig_size
   (CompileHelper.cpp:4470-4472) and re-renders nothing: golden `parameter
   time P = 4'h5` -> `4'h5` size 4. The law wrote `64'h5` size 64;
   `assign o = P` onto 64 bits was EQUAL on pristine and NOT_EQUAL on the
   implementer's binary (at01_time_hex_read). Fix `R11V572_ATOMTIME_OFF`: a
   `time` parameter keeps the producer encoding (no srlgAdjustSize, no
   render). at01 / at03 / at04 / at05 (time) now EQUAL.
2. A defparam'd atom parameter (§ atomTypedLitElabAdjust572). `defparam u.P
   = 3'b111` on `byte P = 2'b10`: golden's elaborated Rhs is UINT:7 size 8;
   pristine had size 8, the law wrote the default literal's size 2. Fix
   `R11V572_ATOMDEFPARAM_OFF`: abstain when the instance's override node
   carries a defparam for the parameter (cases ad01-ad04, at12; residue
   vpiConstType 9/3, pristine's).
3. A whole-valued real (§ realParamReuseKeepsSize572). Golden writes
   `localparam real R = 2.0` as UINT:2 size 32 (residue R-RE); pristine's
   size 32 matched it on the shared object, the law made it 64. Fix
   `R11V572_REALWHOLE_OFF`: abstain when slang's value of the parameter is
   whole (slang's value, not the printed `REAL:%f`). RealLiteralSeparators
   moves two dump lines closer to golden (R3 = 2.1_5e2).
4. A concatenation wider than 64 bits (§ unsignedConcatArgKept572). Golden
   does not fold `$unsigned({8'hff, 64'h…})` at all (keeps the
   sys_func_call); the law re-sized pristine's (already wrong) constant.
   Fix `R11V572_UNSCAT64_OFF`: abstain above 64 bits (uw01 64 bits still
   folds, uw02 65 / uw05 72 / u06 72 keep pristine bytes; residue, census
   head "golden operation, ours constant").

## 5. Switch-off identity (verified binary, 197 cases: the implementer's 49 + these 148)

- `R11U572_OFF=1`, and the four `R11U572_*_OFF` switches together: pristine
  bytes on all 197.
- Each law's switch alone on its group: pristine bytes on all 197.
- `R11V572_OFF=1`: the implementer's binary's bytes on all 197.

## 6. Residues (first differing object)

- AT: signed based literals (`4'shA`, `2'sb11`, decompile); defparam'd
  parameter vpiConstType 9 / 3; a package byte parameter; a bit-select of a
  byte parameter (a20, decompile `10` / `1'b0`); a type-parameter typespec
  location (at06_typeparam_byte, STRICT_NOTEQUAL line).
- OB: `1'bx` and `[0:0] P = 2'b01` / unsized: the shared constant (golden a
  separate copy at the cont_assign) and the `1'b01` decompile; the law writes
  golden's int_typespec there.
- RE: whole-valued reals (R-RE), realtime / shortreal typespecs, package
  reals, expressions of reals, overrides, variable initializer.
- UC: `$signed`, parameter operands, nested concatenations, > 64 bits,
  part-select / concat / unpacked-element Lhs, net declaration assignment,
  localparam / range / function-argument contexts.

No independent second verifier ran on these fixes.

## 7. Full gate on the verified binary (`tests/sweep.sh`, exit 0)

    probe       regressions=0 conversions=1 changes=1 only-fresh=144 only-committed=0
    surelog     regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Movers: ComplexExprSize and ParamUnsignedLiteralSignext default / testflags
CMP_NOTEQUAL -> CMP_EQUAL; r11u425repro/cases/OB/ob02 STRICT_NOTEQUAL ->
EQUAL; v11u160repro/cases/CP/y06 differ:type -> differ:name; 144 fresh cases
(40 r11u572repro, 104 v11u572repro): 137 EQUAL, 7 STRICT_NOTEQUAL (named in
section 6 and in grid.txt). Exactly the implementer's predicted set.
