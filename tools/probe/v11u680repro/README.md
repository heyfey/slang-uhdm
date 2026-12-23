# Pass 680, verifier (v11u680repro)

Verifier of r11u680 on base bc693d8d9 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `-` / golden = Surelog;
RHS / `+` = ours. "d" is the default mode, "e" the elaborated mode
(`-elabuhdm` / `--elabuhdm`).

## Verdict

| Law | Verdict |
|---|---|
| § modParamArrElemBoundAsWritten680 | ACCEPT-WITH-FIX (§ ovPatRhsBoundAbstain680v) |
| § unpackedCaPatternKeepsTags680 | ACCEPT-WITH-FIX (§ nestedValueParents680v) |
| § packedVarKeyedPatInit680 | ACCEPT |

## What broke and the fixes

1. **§ unpackedCaPatternKeepsTags680: constants left unparented inside the
   kept value** (master's cell e03; X3 f08, f09, f12, f20 to f27). The law
   re-emits the definition's pattern, whose constants are unparented, and
   fixed the parent of the tag's value only. Golden's elaborated copy is a
   clone_tree: every node is parented at its own container. Inside a
   unary (`-1`, `~8'h0`, `-8'h1`), binary (`a + 8'h1`), ternary, concatenation,
   bit, part and indexed part select, system call or nested pattern, the
   constant stayed `^-`, a key golden has once only (the definition's): e03
   line 21 col 37, 22:27, 25:31, golden 1 or 0, base 1, patched 2.
   Fix § nestedValueParents680v (`fixOn(680, "R11V680_NESTEDPARENT_OFF")`,
   src/ModuleEmit.cpp): walk the value and parent every node that has no
   parent at its container (operation operands, a tagged_pattern's value, a
   bit select's index, a part select's bounds, an indexed part select's base
   and width, a call's arguments). After it e03 holds no key above golden's
   and the base's count (idnew 0 in both modes), and X3 f20, f21, f25, f26,
   f28, f29, f31, f32 read STRICT_EQUAL.
2. **§ modParamArrElemBoundAsWritten680: the bound grown in a listing golden
   does not write** (X1 w2w_b_ovrpat, wm1_desc_b_ovrpat, desc_two_inst; oo
   14 to 18). A parameter overridden by a pattern over a DESCENDING
   unpacked dimension: the base mints a typespec for the elaborated Rhs
   (§ ovUnpackedArrActualTree529 types it), golden writes none for a
   packed-vector element (desc_lit_one, wm1_desc_b_ovrpat: no vpiTypespec
   on the override's Rhs; desc_int_one, an int element: typed). The law
   turned that surplus listing's constant bound into the operation tree.
   Fix § ovPatRhsBoundAbstain680v (`fixOn(680, "R11V680_OVPATRHS_OFF")`,
   src/ParamEmit.cpp, a file-static flag set around the Rhs call when
   § ovUnpackedArrActualTree529 holds): the law abstains in that listing.
   After it the three cells are the base's bytes there; the surplus listing
   is the base's (law 529), named.

## The master's notes, settled

1. **Held-out cells** (copies under scratch, results on the verified
   binary, both modes): every run exits 0; e01 to e05 hold no key above
   golden's and the base's count; every cell is nearer than the base.
   - e03: after fix 1, idnew 0, oo 19 to 6 (d) and 22 to 6 (e), golden's
     objects missing 61 to 9 (d), 68 to 9 (e). Per assignment (split as X3
     f01 to f12): `8'hA5`, `'1`, `0`, an index key before the default, a
     40-bit element, a 4-bit element, an int element, `'x`, a parameter
     value, an expression value read STRICT_EQUAL in both modes; the nested
     pattern (f08) and the signed `-1` (f09) stay CMP_FAIL for another cause
     (golden keeps the inner tagged_pattern of a nested pattern; the signed
     negation's elaborated value), with idnew 0. "A value wider than 32 is
     cut to 32" is golden's: golden's elaborated constant is
     `40'h1234567890`, vpiSize 32, HEX:1234567890 (the size is cut, the
     value is not), and so is ours.
   - e06: the surplus `ref_typespec ^tagged_pattern ''` (golden 8, base 7,
     patched 9) is not an object of the law. Site by site, the patched
     database holds golden's references at every site golden has one (the
     interface variable, `cv` of c0 and of c1, `gv` of both generate
     iterations, `hv`), and the law adds exactly golden's two (`cv` of c0
     and c1). The one above golden's count is the BASE's: the generate-if
     block's definition-view initialiser `hv = '{0: 4'h7, default: 4'h8}`
     (line 18) where base and patched write the index key `0` as
     `tagged_pattern ''` with `string_typespec '0'` under an `assignment`
     (golden: `tagged_pattern '0'` with an `integer_typespec`). Named, not
     this pass's.
   - e05 (split as X5 v00 to v11): the law fires on every keyed pattern of
     literals (v00 to v04, v10) and those read STRICT_EQUAL in both modes,
     constants unparented as golden's; the parameter (v05), positional (v06,
     equal on the base), struct (v07, v08), nested (v09) and signed `-8'sd2`
     (v11) forms keep the base's bytes.
   - e01, e02: per listing, the element bound `W-1` of the wrapper's `T`
     (e02 line 6 col 49): golden 8 listings as the operation, base 3 plus 1
     folded constant, patched 4 operations (the missing four are other
     listings golden clones per use, another cause). e01 is unchanged by
     the fixes (its overrides are over ascending dimensions).
   - e04 (split as X4): the net (t05) and output port (t06) targets keep the
     base's bytes (golden shares the definition's cell, STRICT_NOTEQUAL type
     on both binaries); positional, replication, generate-for, generate-if
     and interface cont_assigns are not the law's site (base bytes).
2. **The resize clause, pairs on golden** (each pair differs in the value
   only; the implementer's q30/q25 and q12/q39 varied more than one
   property and are replaced): unsized based `'h5` size 32 against `8'h5`
   size 8 (X3 f17/f33); `'1` UINT:4294967295 size 32 against `8'hA5` (f02/f01);
   `40'h1234567890` size 32 against `8'h5` size 8 on the same 40-bit
   element (f05/f13); a default after an index key keeps its size (the
   implementer's q28/q27, minimal). Also equal: a signed default `8'shF0`
   kept at 8 (f14), `'x`, `'z`, `8'b1x0z_0101` (f10, f15, f16), a localparam
   (f18), a 1-bit and a byte element (X4 t16, t17). A real array
   (`'{default: 1.5}`, f19): the default is golden's; the cell differs at
   the use's column (another cause).
3. **Abstentions keep the base's bytes** (pn=SAME in both modes on the
   verified binary): UB b12, b13 (package-parameter bound: golden
   substitutes the parameter's value constant typed by its typespec), b17
   (`$bits`: golden folds the call inside the kept operation), DQ q35 (enum
   value: golden folds it to a constant inside the kept tag), q06, q31
   (struct element: golden shares the definition's cell), q14, q18 (net,
   output port: golden shares the definition's cell), DI v15 (parameter
   value: golden folds it to an unparented constant).
4. **Golden's weakly referenced objects**: lcobjects over every grid in
   both modes (implementer's 66 equal cases and 42 residues, my 139 cells,
   the master's 6): no cell holds fewer of golden's objects than the base
   (go_n <= go_p everywhere), unr_new 0 everywhere.
5. **Records for the master.**
   - Surelog segmentation fault (PD p19, p20): the sources are not legal
     SystemVerilog: the implementer's generator wrote `logic [31 data_i [4]`
     (the `:0]` landed inside the pattern). Minimal source:
     `module top; logic [31 o; endmodule` (an unclosed packed dimension):
     Surelog v1.96 dies with SIGSEGV (exit 139) instead of a syntax error.
     The legal form of the cell (`input logic [31:0] data_i [4]`,
     `.data_i('{default: 32'h5})`) runs.
   - packed_param_ascending_inner_select: it is the known Surelog bug, an
     element select of a parameter of two packed dimensions folded to ONE
     bit of its value (IEEE 1800-2017 7.4.5, 7.4.6: `P[1]` is a row). Measured:
     `bit [2:0][3:0] P = 12'hc38; ROW = P[1]` gives golden `1'b0`, with
     `12'hc3a` `1'b1` (bit 1 of the value; the row is 4'h3); the ascending
     `bit signed [1:-1][0:3]` of the test gives a single bit as well.
6. **The implementer's slips**: the worktree holds the source change, the
   pass's cases and README, tests/LAWS.md, nothing else. Every case under
   tests/probe/r11u680repro reads STRICT_EQUAL in both modes on the verified
   binary (132 of 132).

## Switch-off identity (251 case directories, both modes, 502 cells)

- `R11U680_OFF=1`: byte-identical to the pristine binary, 502/502.
- the three law switches set: byte-identical to the pristine binary, 502/502.
- `R11V680_NESTEDPARENT_OFF=1 R11V680_OVPATRHS_OFF=1`: byte-identical to the
  implementer's binary, 502/502.

## Attack grid (held out, both modes, verified binary)

Axes: the value form (sized, unsized based, unsized decimal, `'1`, `'x`,
`'z`, x/z digits, signed, parameter, localparam, unary, binary, ternary,
concatenation, selects, function and system calls, nested patterns, real),
the element (4, 8, 40 bits, int, byte, bit, signed, typedef'd array,
C-style size, descending range, 2-D), the target (variable, `var`, net,
output port, interface, typedef'd array), the home (top, child once,
twice with another size, child in a generate-for, generate-for, generate-if
locals, interface, package, function, always block), the bound form
(`W-1`, `W:1`, `2*W-1:W`, ascending, signed, `$clog2`, product/quotient,
ternary, another parameter, localparam, body parameter) crossed with no
override, a pattern override, a `'{default:}` override and a width override,
and the unpacked dimension's direction.

| Grid | Cells | Law fires, STRICT_EQUAL both modes (tests/probe/v11u680repro) | Residues (tools/probe/v11u680repro) |
|---|---|---|---|
| X1 bounds | 46 | 2 | 44: d-mode def-view full names of a once-instantiated module (base too; e-mode equal in 22), override cells, desc overrides (named) |
| X3 values | 35 | 27 | 8: nested patterns (inner tag), `-1` signed, real, paren column, expression key, function call |
| X4 targets | 19 | 11 | 8: abstentions and other sites |
| X5 inits | 23 | 14 | 9: abstentions, positional (equal on base), expression key |
| X6 homes | 16 | 7 | 9: equal on base (interface, unpacked init, always local, package) or other sites |

Coverage: of the 61 cells where the law fires and golden's behaviour is the
law's whole difference, 61 read STRICT_EQUAL; no cell equal on the base
reads otherwise on the verified binary; no cell further from golden than the
base; after the fixes no key above golden's and the base's count except the
three named ones (e06 base def-view key, X4 t18 parameter key, X3 f24
parenthesised value column: copies of the base's definition form).

## Residues

- packed bound/unpacked default forms the base writes otherwise in the
  definition view (copied by the law): X4 t18, X3 f24.
- nested pattern's inner tag in the elaborated cont_assign: X3 f08, f22, f23.
- surplus Rhs typespec of a descending pattern override (law 529): X1
  wm1_desc_b_ovrpat, w2w_b_ovrpat, desc_lit_one, desc_two_inst.
- d-mode def-view full names of a once-instantiated module: most X1 cells.
- generate-scope packed variable with an index pattern: X6 p06, p07.

## Predicted movers (written before the gate)

- probe: only-fresh, the 66 r11u680 and 61 v11u680 cases, all EQUAL.
- surelog: none.
- uhdm2rtlil: func_param_table_wrapper_override and
  yosys_issue_6120_default_assignment_pattern, both modes, to EQUAL. Content
  may move in the ibex rows (no verdict change).
- svtests: no conversion predicted; content may move in the ibex and VeeR
  rows (`assign <unpacked> = '{default: 'b0}` in ibex_top, pic_ctrl) and
  5.11-arrays-key-index.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=127 only-committed=0`
  (66 r11u680 and 61 v11u680 cases, all EQUAL)
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`:
  func_param_table_wrapper_override default/testflags and
  yosys_issue_6120_default_assignment_pattern default/testflags,
  CMP_NOTEQUAL to CMP_EQUAL. As predicted; no other mover.
- svtests: `regressions=0 conversions=0 changes=0`.

Object identity on the two conversions (lcobjects, golden / base / ours):
yosys_issue_6120 golden's objects missing 9 to 0, beyond golden 1 to 0,
both modes; func_param_table_wrapper_override 5 to 2 missing, 5 to 4
beyond, idnew 0. Its remaining differences are the base's own parent
records (not this pass's): `import_typespec 'func_param_table_pkg'`
(19:49) parented at the module_inst (golden: none), `logic_typespec
'func_param_table_pkg::nib_t'` (1:39) parented at the elaborated
module_inst (golden: the definition's), and one unreached `constant 0:0`.

## Content scan (against the control sweep of bc693d8d9)

55618 pairs differ in bytes; 332 in content: 127 ONLY_SWEEP (the new probe
cases), 4 the conversions, 1 probe row RAW_STRICT_EQUAL (r11u123canon t07),
and 200 suite and sv-tests rows (the ibex and prim_lfsr_perm rows of
uhdm2rtlil, SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave, Tnoc of
surelog, 157 sv-tests rows: UVM, testbenches, ibex, VeeR, tnoc). Every one
of those 204 database pairs was rerun with the PRISTINE binary on the row's
own command line in this worktree: 201 read STRICT_EQUAL (`--canon-fullname
2`) to the gate's database, the 3 Tnoc databases are byte-identical. The
control's difference is its checkout path: this pass moves no open row, and
no uhdm2rtlil row's bytes moved besides the two conversions (no downstream
verdict can move elsewhere).

## Landing check (master, land-change 1a)

The verified patch on the head after passes 679 and 678, landing
binary against the binary of that head: 6 held-out cells
(`landing/`) and the first pair of every clause table, 14 cells,
both modes. Every run exits 0 and no cell is further from golden.
In each mode 5 convert to STRICT_EQUAL, 3 stay equal and 6 stay
open. No cell holds fewer of golden's objects than the base, none a
new object without a parent that golden does not have the same
way; reached objects beyond golden over all cells 273 to 191. One
cell holds a key above golden's and the base's count, named:
`landing/e06` (golden's objects missing 33 to 6 in both modes), one
`ref_typespec` under a tagged_pattern: the law adds golden's two
references, and the one above is the base's definition-view
pattern in a generate-if, whose index key the base writes unnamed
where golden names it `0` (the "e06" paragraph above). The three
parentless constants `landing/e03` showed on the implementer's
binary are gone with § nestedValueParents680v.

### The landing gate

Full gate on the landing binary of this pass and pass 681 together
(one gate for the two passes), exit 0, regressions=0 on all five
stages. Of this pass: uhdm2rtlil 4 conversions
(func_param_table_wrapper_override and
yosys_issue_6120_default_assignment_pattern in both modes);
downstream: yosys_issue_6120_default_assignment_pattern from
DIVERGENT to IDENTICAL. Surelog and sv-tests: no row of this pass
changed. Probe: 127 new cases, all equal; no older case moved.
Content scan against the control sweep: the converted rows and
nothing else.
