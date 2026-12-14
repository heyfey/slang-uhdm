# Pass 734, verifier (v11u734repro)

Base 0a857e299.  The implementer's patch was verified in place, applied
uncommitted to the worktree.  The implementer's binary and the base binary
were rebuilt and compared byte for byte with the delivered ones.  The verified
binary is the tree's build with the four fixes below.

## Verdict

| Law | Verdict |
|---|---|
| § modParamPkgTdCloneFold734 (R11U734_MODPARAMTDFOLD_OFF) | ACCEPT-WITH-FIX: three abstentions, each where the fold writes a value or an object golden does not write: § modParamQualTypeAbstain734v, § modParamNameBoundAbstain734v, § modParamTdElemAbstain734v |
| § procOpTdImpFoldTs734 (R11U734_PROCOPTDFOLD_OFF) | ACCEPT-WITH-FIX: a typedef over a typedef got a clone at the outer typedef's span, a new object; § procOpTdChainAbstain734v |
| § elabOvCatOpFormalTs734 (R11U734_OVCATOPTS_OFF) | ACCEPT (no break; every reference it adds is golden's, by parent span and name) |
| § ovCatStructEnumLiteral734 (R11U734_OVCATENUM_OFF) | ACCEPT |
| § ovCatRelayChainBin734 (R11U734_OVCATCHAIN_OFF) | ACCEPT |
| § modArrElemBarePkgBound734 (R11U734_ARRELEMPKGBOUND_OFF) | ACCEPT |
| § pkgBareBoundFoldConst734 (R11U734_BAREPKGBOUND_OFF) | ACCEPT |
| § dpiExportOwnAutomatic734 (R11U734_DPIEXPAUTO_OFF) | ACCEPT |

The ibex rows on the verified binary give bytes identical to the
implementer's binary (md5 of all ten databases, both modes).  Their distances
to golden, by object keys (missing from ours / beyond golden), base to
verified:

| row | missing | beyond |
|---|---|---|
| ibex_dummy_instr | 560 to 554 | 98 to 78 |
| ibex_if_stage | 2142 to 2134 | 350 to 320 |
| ibex_cs_registers | 1322 to 1310 | 223 to 223 |
| ibex_top | 10300 to 10239 | 1724 to 1644 |
| ibex_top_tracing | 13210 to 13143 | 2568 to 2468 |

The two modes give the same numbers.  No row gets a key above both golden and
the base.  The rows' verdicts come from the gate below: in the worktree the
ibex goldens differ by the checkout path.

## The master's items

1. k01, fewer of golden's references (ref_typespec under constant: golden 81,
   base 77, implementer 73, verified 73).  The four the base loses are the
   base's own: the `$clog2(LW)` argument constants inside idx_t's bound
   operation.  Golden folds that bound to INT:4, size 64, with no reference,
   and the law matches golden 4 of 4 (asc_t also 4 of 4).  Golden has 8
   references that both lack: half_t's `[HW:0]` bare-name bound.  Golden
   writes it INT:16, size 32, with a reference to the int typespec.  The base
   writes a ref_obj.  The implementer wrote INT:16, size 64, with no
   reference, a value golden does not write.  Now abstained
   (§ modParamNameBoundAbstain734v, the base's form back).  The other
   residues are golden's per-instance `pk::X` alias copies (another cause).
   Order-free dump distance: default 1679 to 1419, elab 1712 to 1436.
2. k02, the bare package bounds.  Every form the laws write matches golden in
   value, size, reference name and actual:
   - One, Two, Sgn: signed int, UINT:7 size 32, a reference to the int
     typespec.
   - Vec: DEC:9 `4'd9`, size 4, a reference to the logic typespec.
   - Bits, RstAddr, Loc.
   Ports and variables keep the base's bytes, which equal golden's.  The
   residual (missing keys 281 to 240) has three parts:
   - golden's extra element copies (5 against 3);
   - the qualified `[pq::MSB:0]` element (E/e16 abstention);
   - `MSB-1`, where golden keeps an operation and we write UINT:32 (the
     base's cause).
   Distance: 1580 to 1281, and 1638 to 1339.
3. k03 and k04, one reference above golden each.
   - k03: the 4 added references are golden's, by parent span and name.
     They are (17:33, work@dut.mX.l) and (24:33, work@dut.l3), actual
     logic_typespec 8:59.  The count above golden is the base's own
     references on the inner pattern operation 17:34; golden has them on
     operation 4:32 instead.  The parent-aware strict comparison reads no
     reference difference.
   - k04: the 2 NIB references (25:17 and 27:61 in always_ff) are golden's.
     The surplus is the base's `return 1` reference in plain() (20:12).
   - DPI boundaries:
     - Golden marks vpiAutomatic on the automatic exported function and on
       the automatic exported task, and does not mark get_static.  The law
       matches.
     - D/d02 (`module automatic`, no keyword on the function) and D/d03 (a
       static function in an automatic module): golden leaves both unmarked,
       and so do we.
     - D/d04_iface converts.
     - D/d05 (a package) is right; the remaining cause there is the exported
       function's return-constant reference (another cause).
4. The comparison override (`Cnt == 10`): not implemented, time-boxed.
   Golden's rule, measured on cells q01 to q11:
   - golden writes the override's value as `1'b<v>`, BIN, size 1, const type
     3, whatever the formal's type (`bit`, `logic [3:0]`, `int`, untyped,
     signed `int`);
   - this holds for `==`, `!=` and `>`, and for direct and relayed actuals;
   - that constant is the one object the reader's cont_assign shares.
   Ours writes UINT at the formal's width.  With a literal `.U(1'b1)` (q11)
   ours is already STRICT_EQUAL, sharing included.  The pair is
   tools/probe/v11u734repro/cases/Q/q01 against Q/q11.
5. The qualified-type abstention: § modParamQualTypeAbstain734v.  The pair is
   A/a01_bare against A/a02_qual, both STRICT_EQUAL in both modes.  a02 is
   now the base's bytes (it was the base's and golden's before).
   r11u284repro F/f15_sv_header gives the base's bytes again in both modes.
6. The open rows that moved (ibex_cs_registers, ibex_top, ibex_top_tracing):
   - all move toward golden (table above);
   - no key is above both golden and the base, in either mode.
7. Overlap:
   - pass 732's hunks are in the variable emitters and other ParamEmit arms,
     and none holds this pass's anchors;
   - pass 733's unpTdParamNamedClone733 replaces the call into
     makeUnpackedArrayParamTs for a module's unpacked typedef, so that path
     never meets § modArrElemBarePkgBound734;
   - 730 and 723 (dimRedCt79): no shared site;
   - a dotted bound `[Cfg.N:0]` (E/e19 to e21) does not fire
     § pkgBareBoundFoldConst734, which needs a bare name that
     Lookup::unqualified resolves; those cells give the base's bytes.
8. Neighbours: 4326 cases of passes 152, 284, 471, 496, 534, 602, 618, 680,
   691, 698, 707, 708, 709, 714, 719 to 728, 731, plus the implementer's 113
   and my 104 cells.
   - Base against verified, both modes.  No exit status differs; the 13
     cases that fail to compile fail the same way on both binaries.
   - No gate case outside this pass moves.
   - Ten residue cases under tools/probe move, all toward golden by
     order-free dump distance, and seven of them convert:
     - r11u534repro wideref: w21 and w23 convert; pkg_typedef_concat_160,
       w11 and w12 get closer;
     - r11u602repro PT/p26_imported converts;
     - r11u722repro E/e01, e02, e04 and e05 convert.
   - On the implementer's binary, six more moved, each with two new objects:
     a named clone of a typedef over a typedef.  They are r11u284repro
     F/f08_import_bare, v11u284repro VF/vf06, and v11u708repro U/u02, u05,
     u10 and landing m02.  § modParamTdElemAbstain734v gives them back their
     base bytes.
9. Pairs that varied more than one property, replaced in CLAUSES:

   | old pair | new pair | property |
   |---|---|---|
   | F/f01 / B/b01 | r11u734 F/f01 / tools F/f02 | the typedef moves from the package into the module |
   | A/a01 / A/a14 | A/a16_modparam / A/a15_pkgparam | the parameter is declared in the module or in the package |
   | G/g08 / G/g09 | G/g21_comb_twin / G/g20_func_in_comb | the comparison moves into a function |
   | H/h05 / H/h13 | H/h20_pattern_kept / H/h21_literal_fold | one line: the localparam's pattern against a literal |
   | H/h01 / H/h05 | H/h18_setter_enum / H/h19_setter_lit | the setter is an enum constant or a literal |

   The other pairs vary one property each.
10. Switch-off identity, on 233 cases in both modes: the implementer's, mine,
    and the neighbour movers.
    - All off (`R11U734_OFF=1 R11V734_OFF=1`) gives the base's bytes.
    - `R11V734_OFF=1` gives the implementer's bytes.
    - Each of the 12 switches alone moves only the cells of its own grid:
      - ARRELEMPKGBOUND: E arr cells and k02;
      - BAREPKGBOUND: E cells, k02 and p26;
      - DPIEXPAUTO: D cells and k04;
      - MODPARAMTDFOLD: A, B, C and F cells, k01, wideref and the 722 E
        cells;
      - OVCATCHAIN: the C relay cells and w23;
      - OVCATENUM and OVCATOPTS: H cells and k03;
      - PROCOPTDFOLD: G cells and k04;
      - QUALTYPE: a02, k01 and the implementer's A/a02 and C/c10;
      - NAMEBOUND: a05, a12, k01 and the implementer's A/a04;
      - TDCHAIN: g14 and g17;
      - TDELEM: a18 and the six typedef-over-typedef neighbours.
11. The gate is below.

## The fixes

All four are abstentions: each puts the base's bytes back where the law wrote
something golden does not write.

- § modParamQualTypeAbstain734v (R11V734_QUALTYPE_OFF).
  - Shape: a parameter whose declared type is a qualified name (`p::t`).
  - Golden binds the package's typedef and keeps the bound operation.
  - Pair: A/a01_bare against A/a02_qual.
- § modParamNameBoundAbstain734v (R11V734_NAMEBOUND_OFF).
  - Shape: a typedef with a range bound that is a bare or qualified name.
  - Golden folds the bound to a constant of size 32 with a reference to the
    parameter's type.  The fold handed over wrote size 64 and no reference.
  - Residues: A/a05_barebound and A/a12_qual_barebound, and the
    implementer's A/a04.  On a04 the base is 12 dump lines further from
    golden than the implementer's binary was, but the implementer's lines
    held a value golden does not write.
  - Against A/a06_opbound (`[W-0:0]`), which converts.
- § modParamTdElemAbstain734v (R11V734_TDELEM_OFF).
  - Shape: a typedef written over another typedef.
  - Golden has no named clone of it in the module listing.  The fold gave the
    base's clone a range and an element reference, two objects beyond
    golden's.
  - Residue: A/a18_tdelem, and r11u284repro F/f08_import_bare.
- § procOpTdChainAbstain734v (R11V734_TDCHAIN_OFF).
  - Shape: a parameter whose typedef aliases another typedef.
  - Golden's clone has the inner typedef's span (2:11).  The stamp wrote a
    clone named by the outer typedef at its span (3:11), a new object.
  - Residues: G/g14_enum_td and G/g17_tdtd_logic.
  - Against G/g01_comb.

## Attack grid

My cells are scratch cells A, C, D, E, G, H and K; 39 equal ones are under
tests/probe/v11u734repro/cases, and the residues are under
tools/probe/v11u734repro/cases.  The axes:

- A: qualified and bare types, typedef over typedef, bound forms, interface,
  generate local, class, explicit import, package import into a package,
  module and package parameter.
- C: relays (two relays, generate, a local relay, literal concatenation, a
  module-level concatenation, a wider formal, two instances).
- D: the automatic keyword, automatic modules, static functions in them,
  interface, package, C name, export before the declaration, generate,
  arguments, a static task.  D/d09 (`package automatic`) is illegal for
  Surelog and was dropped.
- E: bare, interface, expression value, untyped, class, re-export, right
  bound, generate, generate local, byte, a shadowing local, arrays, dotted
  bounds.
- G: comb, initial, if condition, ternary, task, interface, generate, add,
  latch, nested, localparam right-hand side, case expression, enum and struct
  typedefs, a typedef over a typedef, a continuous assignment, a function.
- H: no enum base, decimal enum, cast or operation readers, two assignments,
  net declaration, generate, qualified enum, hex enum, qualified member,
  positional override, setters.

Every cell is legal for both tools in both modes.  On the verified binary no
cell is further from golden by order-free dump distance, and no cell gets a
key above both golden and the base.  The only such keys left are count
artifacts: the base's surplus at the same key, as in H, k03, k04, and the
implementer's E/e12 and H/h12, where every added reference is golden's by
span and name.

## Residues

- H/h11_gen3: the override is in a generate block of the parent.  Golden
  shares package operation 4:21, whose member constant is BIN `2'b00` at
  4:35.  The law writes BIN `2'b00` into the base's own inner pattern, which
  golden does not have.  Distance 509 to 506, toward golden.
- G/g14 and G/g17: abstained (§ procOpTdChainAbstain734v).
- A/a05, A/a12 and the implementer's A/a04: abstained
  (§ modParamNameBoundAbstain734v).
- A/a18: abstained (§ modParamTdElemAbstain734v).
- The implementer's E/e16, a qualified array element bound.
- The comparison override rule of item 4.
- The DPI cells' return-constant reference (D/d05 and others), another cause.

## Surelog bugs

None found.

## Predicted movers (written before the gate)

- probe: regressions=0 conversions=0, only-fresh=128: the implementer's 89
  cases and my 39, all EQUAL.
- surelog: regressions=0 conversions=0.
- uhdm2rtlil: regressions=0 conversions=4: ibex_dummy_instr and
  ibex_if_stage, default and testflags.  ibex_cs_registers, ibex_top and
  ibex_top_tracing stay open.
- svtests: regressions=0 conversions=0.

Content scan against the base's control:
- the 128 new cases;
- the ten ibex databases;
- no other row.  The implementer's slip on f15_sv_header is gone.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified
binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=128
  only-committed=0
- surelog: regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0
- uhdm2rtlil: regressions=0 conversions=4 changes=0 only-fresh=0
  only-committed=0.  The four are ibex_dummy_instr and ibex_if_stage,
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL.
- svtests: regressions=0 conversions=0 changes=0 (EQUAL=1791 of 2346)

These are exactly the predicted movers.

Content scan against the base's control sweep: 138 databases moved content.

- 128 ONLY_SWEEP: the new cases.
- 10 NOT_EQUAL: the ibex databases of ibex_dummy_instr, ibex_if_stage,
  ibex_cs_registers, ibex_top and ibex_top_tracing, in both modes.
- Two RAW_STRICT_EQUAL, read by hand:
  - r11u123canon t07 is the same as in the implementer's scan.
  - sv-tests tnoc: § ovCatRelayChainBin734 fires 237 times in it, but the
    database is byte-identical with the law switched off.  The law moves
    nothing there.  tnoc's size also differs between two runs of one binary
    from different working directories, so the raw pair is not the law's.

The implementer's slip, r11u284repro F/f15_sv_header, no longer moves.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 730, 733
and 732 (no conflict). The landing binary against the head's binary,
default mode and elaborated mode, on the four held-out cells
(`landing/`) and the first B pair of every law (16 cells): every run
exits 0, both tools accept every cell in both modes, no cell is
further from golden. The three suite rows are project lists and are
read by the gate, not here.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/k01_package_typedef_bounds_in_header_params | 1679 to 1419 | 1712 to 1436 |
| landing/k02_bare_package_bounds | 1580 to 1281 | 1638 to 1339 |
| landing/k03_override_concat_relay_and_enum_member | 256 to 240 | 317 to 301 |
| landing/k04_dpi_export_and_procedural_compare | 305 to 173 | 309 to 173 |

None of the four held-out cells reads equal: each holds forms the
laws abstain on (a name bound, a typedef over a typedef, a qualified
element bound, golden's extra element copies) and causes of the
base. Of the 16 pair cells 9 convert in each mode and 6 are equal
before and after; the second cell of the relay law's pair stays
STRICT_NOTEQUAL (`fullname`, another object: the pair's golden
differs in the relayed value's form).

Named counts (items 1 and 3 above): k01 holds `ref_typespec` under a
constant 73 times where golden holds 81 and the base 77: the four
the base wrote stood on the `$clog2` arguments of a bound golden
folds without a reference; golden's other eight stand on a bound
the name-bound abstention leaves at the base's form. k03 holds
`ref_typespec` under an operation 9 times (golden 8, the base 5) and
k04 under a constant 11 times (golden 10, the base 9): every
reference the laws add is golden's by parent span and name; the one
above golden in each cell is the base's (k03: the references on the
inner pattern operation, which golden has on another operation; k04:
the `return 1` of a plain function).

The pass's own 161 cells (tests/ and tools/, both pass directories)
on the landing binary against the verified binary, both modes: all
161 give the verified binary's bytes; 129 read STRICT_EQUAL in each
mode.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Conversions: uhdm2rtlil
ibex_dummy_instr and ibex_if_stage, each in the default mode and
with the test's flags (CMP_NOTEQUAL to CMP_EQUAL, strict equal). The
128 new probe cases read EQUAL. No downstream row and no sv-tests
row moves. Content scan against the control sweep of the head:
content moved in the five ibex rows (ibex_dummy_instr,
ibex_if_stage, ibex_cs_registers, ibex_top, ibex_top_tracing; both
modes; the last three stay open and move toward golden by the
verifier's key counts) and nowhere else.

One row read a machine timeout in the gate: Surelog Earlgrey_0_1
with the test's flags (our binary ran past the harness timeout
beside four agents' builds). Run again alone on the landing binary
it reads its committed status (CMP_NOTEQUAL) and its database is
byte-identical to the control sweep's. The baseline row is
unchanged.
