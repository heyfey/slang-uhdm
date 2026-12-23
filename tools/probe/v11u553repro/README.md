# v11u553: verification of pass 553 (§ evalFuncSelBinForm553)

Verdict: **ACCEPT**. No cell went pristine-right -> patched-wrong (87 grid cells: the implementer's 24, the verifier's
63). No verifier fix. The full gate ran on 6b3ca26c2 + the patch, against the control rows of 6b3ca26c2: 0 rows moved
away, and the 4 claimed rows converted. Direction in every note: golden = Surelog v1.88, ours = slang-uhdm.

## Citations checked (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp)

| cited | found |
|---|---|
| :7543-7608 part_select Lhs | `else if (lhsexp->UhdmType() == uhdmpart_select)` at :7543; `BIN:` + lhsbinary, `VpiDecompile(lhsbinary)`, size = the string length at :7603-7607. Unwritten bits `x` (:7569-7572). Left/right are raw string indices, not the declared range (residue V4) |
| :7609-7768 bit_select Lhs | the arm opens at :7609; the BIN constant is built at :7770-7774 and typed with `tps` at :7776-7779, so the arm ends at :7801, not :7768. The declared range sets the write position (:7708-7741) |
| (not cited) indexed_part_select Lhs | :7476-7542. Same BIN rebuild. The law covers `+:` / `-:` writes through slang's RangeSelect, so this arm is the source for those writes |
| :6907-7000 part / indexed part-select read | part_select :6907-6949, indexed_part_select :6950-7000. The README's split (:6907-6947, :6948-7000) is 2 lines early |
| :8649-8684 evalFunc return | the logic-return clone is :8653-8684. It truncates a longer BIN to the return width, sets `VpiSize(si)` = the RETURN width (:8683), and rewrites a 1-bit `"1"` under a signed return to `INT:-1` (:8668-8673). The last two explain residues V1 and V2 |
| :7876-7896 the closing stamp | `local_vars[name]` typespec when the constant has none |

## Reproduction (pristine 6b3ca26c2 md5 89754818..., patched 898785b6...)

All 24 implementer cells reproduced as the README states (F f01-f20, f13, P p01-p04). The 19 tests/probe cases on the
patched binary under check_probe: 18 EQUAL, 1 STRICT_NOTEQUAL differ:file(1) (f12).

## Switch-off identity

`R11U553_SELBIN_OFF=1` and `R11U553_OFF=1` each give bytes identical to the pristine binary on:

| set | count | identical |
|---|---|---|
| implementer grid (F, P) | 24 | 24 |
| verifier grid (A, B) | 63 | 63 |
| random tests/probe cases (seed 553) | 20 | 20 |
| random uhdm2rtlil rows, both modes (seed 5531) | 20 | 20 |

## Attack grid (63 cases; tools/probe/v11u553repro/grid.sh)

| pristine -> patched | count | cases |
|---|---|---|
| NOT_EQUAL -> EQUAL | 18 | a06 ascending local, a08 variable-index write from a formal, a12 packed struct with bit and part writes, a13 packed 2-D array element writes, a22 a select write under an if (two calls), a23 a return-variable write read by a part select, a26 always_comb plus a cont_assign, a33 a static function, a35 a part-select read of a formal into a narrower return, a36 a copy of a part-select read, a38 a package function in two modules, b02 `return h(d)`, b06 `f = d`, b07 a call as the select-write Rhs, b20 a generate-for with a variable index, b22 a typedef local, b23 Verilog-95 `reg` with `f = d`, b30 a signed 8-bit local |
| NOT_EQUAL -> STRICT_NOTEQUAL | 1 | b04 `case (d)` over the BIN local: the case-item stamp now matches. The fold is in ours only, because golden does not fold this call (on pristine too) |
| EQUAL -> EQUAL (controls) | 6 | a03 unwritten bits x, a34 non-constant actual, b01 an arithmetic write after the select write, b05 a loop sum over bit reads, b15 `return ~d`, b25 an x Rhs |
| STRICT_NOTEQUAL -> same | 7 | a19 z/x bits, a28 parameter index plus parameter actual, a30 two instances, b11 package localparam index, b14 `return d[3:2] + 1'b1`, b19 a begin-block local, b28 `+:` / `-:` writes. Same first difference on both binaries. In a28 and a30 golden does not fold the call at all |
| NOT_EQUAL -> NOT_EQUAL | 30 | residues below. 20 are byte-identical. In the 10 that changed, the uhdm-dump diff to golden shrank or stayed the same: a01 26->2, a02 27->8, a10 47->11, a11 206->202, a17 38->36, a20 15->13, a24 16->10, a37 18->2, b03 44->10, b26 98->98 |
| Surelog rejects | 1 | a32 (`f(..)[i]` is not legal) |

The 24 EQUAL and 8 STRICT_NOTEQUAL cases are under tests/probe/v11u553repro/cases with LAW files. The 30 residues are
under tools/probe/v11u553repro/cases.

## Residues ranked (all wrong on pristine too)

- V1 a01: a local narrower than the return type (`logic [1:0] d` returned as `logic [7:0]`). Golden `BIN:01` vpiSize 8,
  ours vpiSize 2. The size is min(return width, left side width) (evalFunc :8683 then adjustSize), not
  min(stored width, left side width). f07 and f16 agree with both rules.
- V2 a02: a 1-bit BIN under a signed return. Golden `INT:-1` vpiIntConst (:8668-8673), ours `BIN:1`.
- V3 a37, a27: ours already writes a BIN constant (a 1-bit left side, or the actual's literal handed back), so the
  law skips it. Golden decompiles the bare bits (`1`, `1111`), ours keeps `1'b1` / `4'b1111`.
- V4 a04 a05 a09 a14 a17 a18 a20 a25 b09 b29: a whole literal write before the select writes (`d = '0; d[k] = ..`, or
  a declaration initializer). Our folded VALUE is that literal (`64'h0`, `4'b0000`), on pristine too, and golden
  holds the select-built bits. When it is a HEX/BIN constant the law skips it. a17/a20 are UINT/INT, so the law
  rewrites the wrong value into BIN form (wrong on both binaries). a05 also hits the raw-index part_select quirk
  (:7589-7600).
- V5 a07 a29: select writes in a `for` / `while` loop. Ours `UINT:3`, golden `BIN:0011`.
- V6 a15 a16: locals over 64 bits (the law abstains). Golden is BIN at 65 / 128 bits.
- V7 a11 a31 b10 b26 a10: parameter, typed localparam, parameter-actual, generate-condition and port-actual uses, and
  the typespec of a nested call's inner actual. This is the parameter path (implementer R1).
- V8 a21 b16 b08: a call under an operation or a cast, and `return {a, b}`. The fold is not the call itself.
- V9 a24: an early `return g` of a formal. Golden hands the actual's literal object back.
- V10 b03 b12 b27: an `if (d[1])` branch on a bit read (closer, 44->10), a struct member write after a part write,
  an interface function.

## Gate (6b3ca26c2 + patch; control rows of 6b3ca26c2; final binary md5 898785b6...)

| stage | rows | moved | away |
|---|---|---|---|
| probe (all tests/probe) | 36787 control + 51 new | 0 control rows moved. New: 42 EQUAL, 9 STRICT_NOTEQUAL (r11u553 f12 differ:file, v11u553 8 differ:type) | 0 |
| uhdm2rtlil, both modes | 3066 | negative_lsb_range_select d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) | 0 |
| Surelog suite, both modes, fenced tests dropped | 1758 | NestedFuncSameFormal d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) | 0 |
| sv-tests | 2346 | 0 (rsd.sv read TIMEOUT under load; re-run alone it reads SURELOG_CRASH on both binaries, the same as the control) | 0 |
| downstream (uhdm2rtlil synthesis) | 1533 | 0 | 0 |

The README's mover list holds. PartSelectDeclRange stays CMP_NOTEQUAL, as the implementer predicted.
