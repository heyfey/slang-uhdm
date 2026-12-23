# Pass 804 (verifier): lshiftSizedOperandWidth804

Base: cf6602bd5b (the head that moved 7346 probe cases into the gate; the
implementer wrote the pass on the pin-move commit 57f2a4245c and the master
moved it onto cf6602bd5b with `git apply -3`). Pins: slang v12.3, Surelog
and UHDM v2.3, uhdm2rtlil v0.71.5. Direction everywhere: golden (Surelog)
first, ours second.

## Verdict

§ lshiftSizedOperandWidth804: **ACCEPT-WITH-FIX**.

Golden's rule (UHDM `ExprEval.cpp:4988-5023`: a folded `<<` / `<<<` of a
constant of size w0, 0 < w0 < 64, value that fits w0 bits, shift
0 <= s < 64 - w0, has size w0 + s) holds on golden on every cell of the
held-out grid where the left operand reduces to a sized constant. The law
was wider than golden in four places. In each one it wrote a size where
golden writes another size or keeps the operation unfolded. Two of them
took a probe-equal shape out of equal:

1. **The parameter itself overridden** (`defparam u.P = 4'd1 << 3`, a
   hierarchical defparam, a body parameter set by a defparam). The guard
   reads the DEFAULT initializer `8'd1 << 2`, so the law wrote 10 on the
   defparam's value, where golden writes 7. Golden writes 6 for `6'd3` and
   67 for `1 << 3`. Fixed: § lshiftOwnOverrideAbstains804v
   (`R11V804_OWNOVERRIDE_OFF`), cells `D/d01`-`d09` and `O/o06`; the law
   abstains (the base's 64). Instance actuals on P never reached the law
   (the base's bytes before and after).
2. **A parameter operand that UHDM reduces to an UNSIZED constant** (size
   -1, `invalidValue`, no fold: golden keeps the operation):
   - an untyped `A = 'd3`, `'h3`, `'b11`, `'o3`, `'sd3`, `'sh3`, `('d3)`, a
     port-list parameter of it, or a parameter that reads one (`B = A`,
     `B = pk::X`);
   - a typed or ranged parameter written with an unsized DECIMAL based
     literal (`int A = 'd3`, `[7:0] A = 'd3`). The same types with `'h3`,
     `'b11` or `'o3` fold at the type width.

   The law read our param_assign constant, whose size the final pass of the
   listing turns to -1 only after the law ran (or which is the type's 32 /
   8), and wrote 36 / 12 / 40. Inside a `+`, the -1 side gives way to the
   other side: `(8'd1 + A) << 4` with `A = 'd3` is golden 12 (the law wrote
   36), and with `A = 'd255` it is golden 64, an EQUAL probe shape that the
   law took out of equal (36).
3. **An untyped operand that reads an OVERRIDDEN parameter** (`B = A`,
   `B = {A}`, with `#(.A(5))`). Golden reduces through to the actual's own
   constant (64 for an unsized one); the law read B's param_assign (32) and
   wrote 34. This took `C/o40_chain_ov_5` (EQUAL on the base) out of equal.
   A typed `logic [9:0] B = A` keeps its type width under every override
   (golden 12).

   Fixed (2 and 3): § lshiftParamOperandReduce804v
   (`R11V804_PARAMOPERAND_OFF`), cells `U`, `W`, `V`, `C`.
4. **An implicit type that writes only its signing** (`localparam signed
   P = 8'd3 << 4`, `unsigned`) is an int: golden 32, equal on the base
   (§ signedImplicitRhsIntTs535 sizes the 64 this arm leaves). The law
   wrote 12, which took two EQUAL shapes out of equal. Fixed:
   § lshiftSigningKeywordInt804v (`R11V804_SIGNING_OFF`), cells
   `G/g08`, `G/g12`.

With the fixes, no cell of 347 (both modes) has a size, object or field the
patched binary writes that golden lacks or holds otherwise, except fields
golden holds otherwise for an OLDER cause, where the size now equals
golden's (listed under residues).

## Item 1: the merge (pristine.bin = base, rebased.bin = the implementer's law on cf6602bd5b)

rebased.bin md5 4dcf04c29836481b14793c1174d011d6: the same as the
implementer's `final.bin`, and the same as the tree's build.

| set | cells | base -> rebased, default mode | elaborated mode |
|---|---|---|---|
| own cases (tests/probe/r11u804repro) | 51 | 35 NE->EQ, 16 EQ->EQ | the same |
| residues (tools/probe/r11u804repro) | 18 | 17 bytes the same, b11 moves (size 63 = golden) | the same (d04 reads NE in the elaborated mode, SNE in default) |
| probe conversions ga10, ct09, vu13, vb12 | 4 | NE->EQ | NE->EQ |
| first-gate regressions ct10, dd18 | 2 | EQ->EQ, bytes the same | the same |

Exit status 0 for our binary and for `uhdm-dump` on every cell.
`R11U804_OFF=1` and `R11U804_LSHIFTWIDTH_OFF=1` give the base's bytes on
75 of 75 cells in both modes. The three targets
(`--corpus surelog --filter '^(Scr1SvTests|YosysOldOpen)$'` on
rebased.bin): `regressions=0 conversions=4` (both tests, default and
testflags, CMP_NOTEQUAL -> CMP_EQUAL). sv-tests scr1 comes from the gate.

## Item 2: the operand table (held-out grid `T`, `U`, `V`, `W`; `module top; [decls] localparam P = <expr>;`)

Golden / base / verified size of P's elaborated constant. Both modes give
the same sizes. "eq" means the cell reads STRICT_EQUAL on the verified binary.

| form | golden | verified |
|---|---|---|
| `8'b1`, `8'o3`, `8'hF`, `8'd3`, `8'sd3` (top bit clear) `<< 4` | 12 | 12 eq |
| `'d3`, `'h3`, `'b11 << 4` (unsized based) | no fold | no fold (base) |
| `3 << 4` (plain decimal), `72'd3 << 4` (wider than 64) | 64 | 64 eq |
| `8'sd200 << 4`, `8'shF0 << 2` (signed, top bit set) | 12, 10 | 64 (abstains; base) |
| `8'b1x << 4`, `8'b1z << 2` | 12, 10 | no fold (older; base) |
| `1'b1 << 4`, `63'd1 << 0`, `8'd0 << 4` | 5, 63, 12 | eq |
| `'0 << 4`, `'1 << 4` | no fold | eq |
| `8'(3)`, `W'(1)` (parameter width) `<< 4` | 12 | eq |
| `8'(300) << 4`, `4'(8'd200) << 2`, `W'(300) << 4` | 12, 6, 12 | size eq, value older (slang's truncated value / INT -64) |
| `int'(3) << 4` | 64 | eq |
| `byte'(3) << 4` | no fold | 64 (base) |
| `shortint'(3)`, `signed'(8'd3)`, `unsigned'(8'd3)` | 20, 12, 12 | 64 (abstains; base) |
| `{4'd1, 4'd3}`, `{CA, CB}`, `{{2'd1,2'd3},4'd3}`, `{1'b1}` | 12, 12, 12, 5 | size eq, value older (the base folds a concatenation to its last member) |
| `{2{4'd3}}`, `{2{CB}}`, `"ab"` | 12, 12, 20 | 64 (abstains; base) |
| `+`: sized+sized, sized+param, param+param, mixed widths, three terms, `8'd254 + 8'd1`, `8'd1 + 16'd2`, hex and binary | 12 / 20 | eq |
| `+` with an unsized side (`8'd1 + 2`, `2 + 8'd1`, `A8 + 1`), overflow (`8'd255 + 8'd1`, `8'hFF + 8'h01`, `8'd255 + 4'd1`) | 64 | eq |
| `-`, `*`, `|`, `&`, `^`, `>>`, `/`, `%`, `**`, `$clog2`, `$bits` | 64 | eq |
| `? :`, `~`, `f(3)` (a function) | 12 | 64 / no fold (abstains; base) |
| `-8'd3` | 64 | 64 (value older) |
| `==`, `<`, `!`, `|8'd3` | 5 | 64 (abstains; base) |
| parameter: `8'd2`, `3`, `8'd3 << 4`, int, integer, `logic [7:0]`, `bit [3:0]`, `logic signed [7:0]`, typedef `logic [6:0]`, `[5:0]`, `int unsigned`, byte, shortint, `{4'd1}` concat, `[3:0] = 4'd4`, chain of three, `parameter` (not localparam) | 12, 36, 14, 36, 36, 12, 8, 12, 11, 10, 36, 12, 20, 8, 8, 14, 12 | eq |
| parameter `8'sd3` | 12 | 12 (cell not equal for an older cause) |
| parameter `-8'sd3` | 64 | 64 |
| parameter `8'd1 + 8'd2` (a folded `+`) | 12 | 64 (abstains; base) |
| parameter `{2{4'd3}}` | 12 | size eq, value older |
| parameter `40'hFF_FFFF_FFFF` | 44 | size eq, value older (40-bit truncation) |
| parameter `'d3` (untyped, every base, `'sd`, `('d3)`, port list, `B = A`, `B = pk::X`) | no fold | 64 (fix 2; base) |
| parameter `int` / `integer` / `int unsigned` / `logic [7:0]` / `bit [7:0]` / `[7:0]` `= 'd3` | no fold | 64 (fix 2; base) |
| the same types `= 'h3` / `'b11` / `'o3` | 36 or 12 | eq (1 cell, `[7:0] A = 'o3`, not equal for an older cause, size eq) |
| `(8'd1 + A) << 4`, `A = 'd3` / `'d255`; `(A + B)`, both `'d` | 12 / 64 / no fold | eq / eq / base |
| `$clog2`, `$bits` parameter | 64 | eq |
| shift amount: a parameter, an expression, 0, a sized amount, an int parameter, `32'd1 << S4` | 12, 12, 8, 12, 12, 36 | eq |
| `32'd3 << 31`, `8'd3 << 55` (the limit 63 - w0) | 63 | size eq, value older (slang's width) |
| `32'd3 << 32`, `8'd3 << 56`, `8'd3 << 70`, `8'd3 << -1`, `<< SN` (SN = -1) | 64 | 64 (values older) |
| `8'd3 << 4'bx` | no fold | eq |

There are 173 held-out cells (all grids) where golden's size at P is not
64. In 114 of them the verified law writes golden's size: 103 are equal
and 11 have an older value difference. In 2 two-instance cells (O o30,
D d05) one instance gets golden's size and the other gets the base's. In
57 the law abstains, and those cells give the base's bytes; the residues
below list them. The abstentions are the
inheritance of the next pass. 13 operator forms, where golden applies the rule:
ternary, `~`, a function call, a signing cast, a shortint cast, a
replication, a string, `==`, `<`, `!`, a reduction, a signed literal with
its top bit set, x/z literals. The rest are 4 generate-scope cells
(golden 32, another site), a package parameter through `::`, and the
overrides (item 3).

## Item 3: overrides (grids `O`, `D`, `C`)

| cell | golden | base | verified |
|---|---|---|---|
| `P = 8'd1 << 2` default (o01) | 10 | 64 | 10 eq |
| `#(.P(5))` | 64 | 64 | eq |
| `#(.P(4'd1 << 3))` / `#(.P(8'd1))` / `#(.P(8'd1 << 2))` | 7 / 64 / 10 | INT -1 (older) | the base |
| `defparam u.P = 5` | 64 | 64 | eq |
| `defparam u.P = 4'd1 << 3` / `6'd3` / `1 << 3` / `8'd1 << 2` | 7 / 6 / 67 / 10 | 64 | 64 (fix 1; implementer: 10 on all four) |
| `A = 8'd1; P = A << 2`, default / uninstantiated / top module | 10 | 64 | 10 eq |
| `#(.A(5))`, `defparam u.A = 5` | 64 | 64 | eq / older value (base) |
| `#(.A(4'd5))` / `#(.A(8'd1))` / `#(.A(8'd5))` / `#(.A(8'd1 + 8'd2))` / `#(.A(6'(5)))` / `#(.A(4'd1 << 2))` | 6 / 10 / 10 / 10 / 8 / 8 | 64 | 64 (abstains) |
| `#(.A(Q))`, parent `Q = 6'd3` / `Q = 3` | 8 / 34 | 64 | 64 (abstains) |
| `#(.A('d5))` | no fold | 64 | 64 |
| `int A = 1`, `#(.A(5))` / default | 64 / 34 | 64 | eq / 34 eq |
| `S` overridden `#(.S(3))` / `#(.S(4'd3))` / `#(.S(60))` | 11 / 11 / 64 | 64 | 11 eq / 11 eq / 64 (value older) |
| two instances, one `#(.A(4'd5))` | 6 and 10 | 64 | 64 and 10 |
| two levels `mid #(.A(4'd5))` -> `m #(.A(A))` / default | 6 / 10 | 64 | 64 / 64 (abstains: A overridden by the parent's A) |
| `B = A; P = B << 2`, `#(.A(5))` / `4'd5` / `8'd1` / default | 64 / 6 / 10 / 10 | 64 | eq / 64 / 64 / 10 eq (fix 3; implementer: 34 / 6 / 10) |
| `B = {A}` alike | 64 / 6 / 10 | 64 | 64 (fix 3; implementer: 34 / 6 / 10) |
| `logic [9:0] B = A`, any override | 12 | 64 | 12 eq |

The abstention's boundary is "the operand is overridden", not "the
override's constant has no size". Pair: `O/o10_a_default` (10, applied)
against `O/o19_a_ov_same_sized` (`#(.A(8'd1))`, the default's own value and
size: golden 10, the law abstains, 64). Golden reduces an overridden
operand to the override's own constant, whatever the parameter's
declaration says: `int A` overridden by `5` is golden 64, not the int's 34;
`[7:0] T` overridden by `3` is golden 64 (y01 u3.R). The law does not model
the actual's constant, so it abstains on every override (h01, o12-o1d,
o31: named abstentions).

## Item 4: the guard's clauses

- typed (a08), ranged (a07), package (p_pkg): the implementer's pairs, rerun equal.
- `concatFold`, `boolInit9`, `sizeCastVal`, `pkgElabSizeCast9`,
  `rangedCast554`, `elabRefFold9`, `bitsFoldInit`: no source reaches them
  beside a shift. Each one needs the initializer to be a concatenation /
  replication, a comparison or logical operator, a size cast, a parameter
  name or a `$bits` call at the top, and the law needs a left shift at the
  top. They are dead in the guard.
- `castSizeFold` (the parameter is used as a cast width `P'(x)`):
  `G/g06`, `G/g07` read golden 10 and 6, equal; the flag is not raised
  there.
- `defUntypedImport` (the def-view copy of an imported untyped parameter):
  `X/x04`, `G/g13`: golden 32, ours 32 at that copy (the cells are not
  equal for older causes).
- A shift under parentheses: equal (g01). Under a size cast `8'(1'b1 << 3)`
  (g02, 8) and a concatenation `{1'b1 << 3}` (g03, 1), as the right operand
  of `+` (g04) or `|` (g05), and inside a comparison (g11): not the top, the
  base's bytes, all equal. A ternary over a shift (g09): golden 12, the
  base's 64 (abstention).
- An implicit signing keyword: fix 4.

## Item 5: the other sites of the rule (grid `X`, by golden against the base; the pass moves none of them)

| site | golden | ours (base = verified) |
|---|---|---|
| typed `int` / ranged `[15:0]` parameter | 32 / 16 | equal |
| interface (x05) | 12 | 12, equal (the law) |
| program, class localparam | equal | equal |
| generate-if / generate-for / `<< i` / a module parameter read in a generate block | 32 | 8 (older; another site) |
| function localparam, package parameter (typed and untyped) | older differences | not moved |
| module in a generate-for / generate-if (x20, x27) | 12 | 12 equal (the law) |
| the same with `#(.A(4'(i)))` | 8 | 64 (abstains) |
| port actual `m u(.i(A << 4))` (x12) | UINT 48 size 12 (folded) | the operation, unfolded |
| parameter actual `#(.Q(A << 4))` (x13) | 12 | 32 |
| range bound `logic [A << 1 : 0]` (x14) | 5 | 64 |
| continuous assignment `assign o = 8'd3 << 4` / `A << 4` / `c ? 1'b1 << 8 : 1'b0` | equal | equal |
| enum value `E0 = 8'd3 << 4` (x16) | older difference (E1's value) | not moved |
| struct member default (x17) | older difference | not moved |
| `pk::A << 4` (x25) | 12 | 64 (abstention e03) |

x12, x13 and x14 are where the next pass on shift_fold_port_actual starts.

## Item 6: neighbours

Search: every `dut.sv` under tests/probe and tools/probe whose text holds
`parameter` or `localparam` and `<<` on one line (342 case directories,
pass 804's own left out), and the case directories of passes 435, 487, 489,
491, 554, 557, 755, 86 and 9 and their verifiers (1403): 1734 cells, 443
under tools/probe and 1291 under tests/probe. Base against verified, both
modes, `--single-unit`: 1730 byte-equal in both modes. 4 move: the four
conversions (r11u435 GA/ga10, r11u487 CT/ct09, v11u489 VU/vu13, v11u491
VB/vb12, golden 33 for `B = A << 1`), each NE -> EQ, objects 0 above golden
or the base. Exit status 0 on all.

## Item 7: rows

Sources holding `parameter`/`localparam` with `<<` on one line: 30
Surelog-suite test directories (black-parrot 27 files, Rsd 13, ariane 9,
Earlgrey_f49474bc 7, ...), 23 uhdm2rtlil files, 1 sv-tests file. These
rows are read through the gate and the content scan against the base's
control sweep (below), not by hand. The large rows are read from their
cached goldens.

## Item 8: the master's y01

Golden / base / verified per instance (u0 default, u1 `#(.A(8'd5))`, u2
`#(.W(2), .P(4'd1 << 3))`, u3 `#(.A(5), .T(3))`), both modes identical:
64 shift-parameter slots. Golden sizes 55 of them by the rule; 9 are 64.
The verified law writes golden's size in 45 of the 55 and the base's
bytes in 10:

- u0/u1/u3 L: a replication, abstention, and the value is older;
- u1 B, C, H, M: the operand A is overridden by `8'd5`, abstention;
- u2 L: a replication over the overridden W;
- u2 P: P itself overridden, the base's INT -1, older;
- u2 Q: it reads the overridden P.

All 9 slots at 64 are equal. No size, value or key is above golden's and
the base's count (idlist23 by key and by key with location: 565 = 565 =
565 objects). rebased.bin gives byte-identical output here: none of the
fixes fire on y01.

## Fixes: switches and identity

| switch | cells it moves (of 347, default mode) |
|---|---|
| `R11V804_OWNOVERRIDE_OFF` | 8 |
| `R11V804_PARAMOPERAND_OFF` | 34 |
| `R11V804_SIGNING_OFF` | 2 |
| `R11V804_OFF` (all three) | 44: the implementer's bytes on 347 of 347, both modes |
| `R11U804_OFF` / `R11U804_LSHIFTWIDTH_OFF` | the base's bytes on 347 of 347, both modes |

Objects: on every one of the 347 cells, both modes, no key (type, name,
parent type, parent name; also with the location) of the verified
database is above both golden's and the base's count, and none falls
below both (idlist23).

## Residues (tools/probe/v11u804repro/cases, every one the base's bytes or the size moved to golden's)

- abstentions where golden applies the rule: T t09 t17 (signed top bit),
  t10 t11 (x/z), t24 t25 t27 (casts), t33 t36 t35 (replication, string),
  t56 t57 t61 (ternary, `~`, function), t59 t63 t64 t68 (one-bit operators),
  t7b (older), t7d (a folded `+` parameter), G g09; O o12-o1d, o31, o35
  (overridden operand); C o40-o43 with sized actuals; D d01-d09 and O o06
  (the parameter itself overridden); U/W/V the unsized-constant operands
  (golden keeps the operation: the base's 64 is an older difference);
- the size now golden's, the value older: T t26 t28 t29 (casts), t30 t31
  t34 t37 t7k (concatenation and replication values), t103 t111 (slang's
  width), U u15 (40 bits);
- other sites: X x04 x08 x09 x10 x19 x21 x25 x26, and x03 x11 x12 x13 x14
  x16 x17 x22 (item 5).

## Surelog

No bug recorded. Two observations, both outside the LRM's reach:

- `defparam u.P = 1 << 3` gives a constant of vpiSize 67 (64 + 3) on a
  64-bit UINT. That is outside the UHDM rule's own bound w0 < 64, so it
  comes from another road of the defparam value.
- `int'(3) << 4` folds at 64 where `shortint'(3) << 4` folds at 20.

## Gate

Prediction (written before the gate): probe `regressions=0 conversions=4`
(ga10, ct09, vu13, vb12) and only-fresh 51 + 142 = 193 (the implementer's
cases and mine). surelog `conversions=4` (Scr1SvTests and YosysOldOpen,
default and testflags). uhdm2rtlil `conversions=0`. svtests `conversions=1`
(generated/scr1/scr1.sv). No regression. Content scan: the 8 converted rows
and the 193 fresh cases; no open row moved.

Before the gate: `--corpus "surelog uhdm2rtlil"` on the verified binary:
surelog `regressions=0 conversions=4`, uhdm2rtlil `regressions=0
conversions=0`.

Result: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary, exit 0:

    probe       regressions=0 conversions=4 changes=0 only-fresh=193 only-committed=0
    surelog     regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=1 changes=0

The movers are exactly the predicted ones: probe r11u435repro GA/ga10,
r11u487repro CT/ct09, v11u489repro VU/vu13 and v11u491repro VB/vb12; surelog
Scr1SvTests and YosysOldOpen, default and testflags; svtests
generated/scr1/scr1.sv. The 193 fresh cases all read EQUAL.

Content scan (`scripts/content_scan.sh`, the gate against
control/basecensus, uhdm-strictcmp md5 96e3c0ea, the same as strictcmp.bin):
70410 pairs with different bytes, content moved in 201 of them.

- 193 ONLY_SWEEP: the fresh cases, 51 of the implementer's and 142 of mine.
- 8 NOT_EQUAL: the converted rows (probe ga10, ct09, vu13, vb12; surelog
  Scr1SvTests and YosysOldOpen in both modes).
- 2 RAW_STRICT_EQUAL: probe r11u123canon t07_nested_struct_dag16 and the
  sv-tests tnoc row, the known noise of every scan.
- 70207 STRICT_EQUAL.

No open row's content moved, and no uhdm2rtlil row's bytes moved: the
downstream stage has nothing new to read.

## Landing check (master, land-change 1a)

The verified patch applied on the head it was verified on; the tree's
build is the landing binary. Base binary: the head's build.

- The pass's own 322 cells (the 193 gate cases of both directories and the
  129 residue cells), each in four views (parse and elaborated, with and
  without `--single-unit`): 193 STRICT_EQUAL in every view (125 from not
  equal, 68 equal on the base too), the 129 residues not equal as on the
  base. 143 cells stand nearer to golden by dump lines, 179 keep the
  base's bytes, none stands further.
- 143 held-out cells of earlier landings and of this one, parse and
  elaborated view: 142 keep the base's bytes. `landing/z01` (fifteen shift
  parameters over the operand forms, read by four instances: no override, a
  sized override of the operand, an override of the shift amount and of a
  shift parameter itself, an unsized override beside a ranged parameter)
  moves from 148 to 58 differing dump lines in both views, with 565 objects
  in golden, the base and the landing binary. Two held-out cells have no
  golden in the elaborated view (Surelog v2.3 dies of a segmentation fault
  on them) and are not compared there.
- By object keys (kind, name, line, parent kind), over all 465 cells and
  views: no key above golden's and the base's count, no reached object
  beyond golden that the base lacks, no object of golden's lost.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=4 changes=0 only-fresh=193 only-committed=0
    surelog     regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=1 changes=0

The conversions: Scr1SvTests and YosysOldOpen in both modes, sv-tests
generated/scr1/scr1.sv, and the probe cases r11u435repro GA/ga10,
r11u487repro CT/ct09, v11u489repro VU/vu13 and v11u491repro VB/vb12. The 193
fresh probe cases read EQUAL.

Content scan against the head's control sweep: content moved in 201 pairs,
the 193 fresh cases and the 8 converted rows whose database the sweeps
keep. No open row's content moved. 163 sv-tests rows that include the UVM
differ in bytes only: their database holds the path of a file the harness
writes into the sweep's work directory, and the two work directories had
names of different lengths, so the scan's path mask did not apply (the
dump of `uvm/uvm_files` differs in those path lines and in nothing else).
