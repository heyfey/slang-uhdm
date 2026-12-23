# v11u532repro: adversarial verification of pass 532

Base d56b7638f (v1.88 matrix, passes 494 to 531 landed) with /tmp/r11u532.patch
applied. Direction: golden = Surelog v1.88, ours = slang-uhdm. Binaries:
pristine d56b7638f, pat0 (the implementer's patch), final (pat0 + the fix
below). Every gate number below is final against the d56b7638f control rows.

## Verdict: ACCEPT-WITH-FIX

No pristine-right, patched-wrong cell; no new crash; no row moved. One
refinement added (it converts 7 more cells, breaks none):

| law | switch | rule | evidence |
|---|---|---|---|
| § castOvCastWidthMask532v (ParamEmit.cpp, refines § castOvSimpleValue532) | R11V532_CASTMASK_OFF | a size or type cast (`CastExpression` syntax) masks the reduced operand to the cast's own width before the default-width resize; a signedness cast (`unsigned'`, `signed'`) keeps the 64-bit value | golden `8'(300)` UINT:44, `shortint'(70000)` UINT:4464, `16'(16'hffff + 16'h3)` UINT:2, `t4'(18)` UINT:2, `8'(-1)` UINT:255, `4'(~8'h01)` UINT:14, `8'(300)` over a 64-bit default UINT:44; `unsigned'(-1)` over a 64-bit default UINT:18446744073709551615 (no mask). pat0 wrote the unmasked operand value (300, 70000, 65538, 18, 4294967295, 254) |

## Reproduction

| claim | measured |
|---|---|
| 18 r11u532repro probe cases EQUAL; pristine EQUAL 3 | EQUAL 18 of 18 (check_probe); pristine EQUAL on CO o06, UR r04, r06 (3) |
| TI grid (`--top top`) | i01 i02 i04 i05 i06 i09 i10 i11 NE->EQ; i12 EQ->EQ; i03 i13 NE same bytes; i07 187->30, i08 50->11 dump lines (both reproduce) |
| XG grid | g03 42->14; the other 9 same bytes as pristine (g07 g08 EQ) |
| rggen allModules 20 of 20 | golden 20, pristine 17, final 20; first uhdm-cmp difference now function rggen_bit_field_counter.calc_count_next_simple |
| scr1 three layers | first difference pristine gen_scope_array i_pipe_csr.mtvec_base_rw (694:9), final constant 107:32-107:45 (scr1_tcm `$clog2(SCR1_TCM_SIZE)`) |

## Attack grid (pristine / final; EQ = uhdm-cmp and strictcmp equal, SN strict not equal, NE not equal)

| grid | axis | cases | pristine | final |
|---|---|---|---|---|
| TA `--top top` unreferenced interface-ported module | nested interface port: modport (a01), generic (a02), second port (a03), declared later (a04), second module port (a05), array port (a06), inner instance (a07), parameterised (a23); non-ANSI interface ports (a21); parameter without default (a08) | 10 | NE 7, RC139 3 (a01 a07 a23) | identical bytes / rc to pristine on all 10 (law abstains) |
| TA | type parameter (a09), generic+named (a11), interface parameter read (a13), function call through port (a14), modport expression (a17), two unreferenced (a19), unreferenced beside used (a20), clocking block (a22), parameterised port array with modport (a24) | 9 | NE 9 | EQ 9 |
| TA | parameter port interface (a10), 2-D array modport (a12), package-typed interface ports (a15), virtual interface from port (a16), generate in interface (a18) | 5 | NE | NE, closer (102->46, 172->55, 119->37, 76->6, 141->53) |
| TA, TI without `--top` | every case | 37 | RC3 | RC3 |
| CA cast override actuals | sized, wider, typedef, unsigned, `~` `&` `|` `^` `<<` `*` `-`, concat, nested cast, 1-bit `~`, package parameter, 64-bit operand, positional, unsized / 1-bit default, generate instance | 20 | NE 19, EQ 1 (c36) | EQ 20 |
| CA / CM | narrowing size/type casts (the fix) | 7 | NE | pat0 NE, final EQ |
| CA | residues | 16 | NE | NE (below) |
| UA `$unit` bound Rhs form | sized sub at 8 bits, paren, signed, pow, mul, shift, two modules, two params, `localparam`, generate block, `$clog2`, unpacked (control), struct (control) | 13 | NE 11, EQ 2 | EQ 13 |
| UA | function return range (u07) | 1 | NE | SN (fullname) |
| UA | residues: 4-bit wrap, `32'sd7`, `'h7`, `3'b111`, port range, ternary | 6 | NE | NE (u04 u05 same bytes; u02 48->26, u03 23->10, u11 37->28, u16 37->34) |
| XA cross-file `$unit` parameter | `$clog2`, replication, `$bits` of concat, cast, ternary with concat, localparam chain, case/for generate, port default, hex typed, string, reverse file order, untyped, expression, child override, unpacked pattern | 16 | NE 10, EQ 5, SN 1 | same bytes as pristine on all 16 |

Residues ranked (pristine wrong, final wrong):
1. TA a01 a07 a23 `--top`: rc 139 on pristine AND final (slang
   InstanceSymbol::resolvePortConnections from UhdmExporter::emitInterfaceDef ->
   emitContAssigns): an uninstanced interface whose port is another interface
   and whose body reads through it. Independent of pass 532 (R11U527_OFF=1 and
   R11U532_OFF=1 crash too). Open crash for the next pass.
2. CA int'(neg) (c10 c42) golden UINT:0; signed' casts (c03 c31) golden INT:-7
   for `signed'(4'hf)`; `byte'(200)` (c16) golden keeps the operation; 70-bit
   default (c09) size 70 vs ours 64; x/z operands (c08 c24) golden BIN; `'d4`
   default (c30) golden size 8 = the cast width; expression default (c11)
   decompile 0; real operand (c17); sum of two casts (c12); typed
   `logic [7:0]` parameter (c33); two instances (c34); 80-bit operand (c29);
   signed parameter (c28).
3. UA: wrap / signed sized / based unsized / binary / port / ternary (above).
4. XA: the def-view condition ref_obj actual (the implementer's g01 residue)
   on every case.

## Switch-off identity

| check | cells | identical |
|---|---|---|
| R11U532_OFF=1 (final) vs pristine, every grid and attack case (144 case x mode) | 144 | 144 |
| R11V532_CASTMASK_OFF=1 and R11V532_OFF=1 vs pat0 | 144 + 144 | 288 |
| each R11U532_<LAW>_OFF alone reverts its own grid (CASTOV on C*, UBRHSFORM on U*, XFILEMISEVAL on X*, IFACEDEFCONN on T* except i04 which UNREFIFARR owns) | 53 + 28 + 26 + 37 | all |
| R11U532_OFF=1 vs pristine, 20 random probe cases + 20 random uhdm2rtlil rows both modes (seed 5320, same work directory, old output deleted) | 58 databases | 58 |

## Full gate (final binary, base d56b7638f, against the d56b7638f control rows)

| stage | rows | moved |
|---|---|---|
| probe (tests/probe, all) | 35060 (35001 + 59 new) | 0; new: r11u532repro 18 EQUAL, v11u532repro 40 EQUAL + 1 STRICT_NOTEQUAL (UA u07, as claimed) |
| uhdm2rtlil, both modes | 3066 | 0 |
| Surelog suite minus the fenced tests, both modes | 1758 | 0 (Rggen, Scr1SvTests, Tnoc CMP_NOTEQUAL as control) |
| sv-tests | 2346 | 0 (uart_example read TIMEOUT once: re-run final BOTH_REJECT = control, pristine re-run TIMEOUT; a Surelog-side timeout) |
| downstream | 1533 | 0 |

Cases: tests/probe/v11u532repro/cases/{CA,CM,UA} (41, LAW files);
tools/probe/v11u532repro/cases/{TA,XA,CA,UA} (the `--top`, two-file and
residue cases the probe stage cannot run). Records: grid1.txt (pat0),
grid_ca1.txt (final, CA + CO), swgrid.txt; runners under scripts/.
