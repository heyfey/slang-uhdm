# Pass 710, verifier (v11u710repro)

Verifier of r11u710repro on base 924304740 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). The implementer's tree was verified in place; one fix
of mine, switched.

Verdict per law:

| law (switch) | verdict |
|---|---|
| § storeCallValued710 (`R11U710_STORECALL_OFF`) | ACCEPT |
| § compoundSelWriteGoesOn710 (`R11U710_COMPOUNDSEL_OFF`) | ACCEPT-WITH-FIX: § compoundBitSelOnly710v |
| § shadowSelWriteValued710 (`R11U710_SHADOWSELVAL_OFF`) | ACCEPT |
| § binParamContShares710 (`R11U710_BINCASHARE_OFF`) | ACCEPT |
| § childOutScopedPortStaysNet710 (`R11U710_CHILDOUTNET_OFF`) | ACCEPT (clause table corrected) |
| § connTernConstArm710 (`R11U710_CONNTERNARM_OFF`) | ACCEPT |

## The break and the fix: § compoundBitSelOnly710v (`R11V710_COMPOUNDBITOP_OFF`)

§ compoundSelWriteGoesOn710 claimed the IEEE 1800-2017 value for every
compound select write. Golden does that for one shape only.
setValueInInstance (UHDM templates/ExprEval.cpp) handles a compound write
`s[sel] op= e` like this:

- A bit select with `|=`, `&=` or `^=` folds the old bit in (:8151-8159).
  The value is the LRM's, and the BIN form is shared with `assign y = P`.
- A part select or an indexed part select, with any operator, writes `e`
  alone into the select. So do `<<=`, `>>=` and `%=` on a bit select.
- `+=`, `-=`, `*=` and `/=` fold the WHOLE variable: `s = s op e`
  (:8211-8235). The result is a UINT or INT form, and golden keeps two
  objects.

The law wrote the LRM value in the BIN form everywhere. That broke two cells
the base had equal: `s[3:0] *= 4'd3` and `s[3:0] /= 4'd2`, which went from
STRICT_EQUAL to CMP_FAIL in both modes. In the arithmetic cells it lost six
of golden's objects: golden keeps two constants, and the law made them one.
In the master's t03 it wrote `B = pk::comp(2)` as `BIN:00100001`, the LRM
value, where golden writes `11110101`, Surelog's value.

The fix: the law goes on only for a bit select of a one-dimensional packed
vector of scalars, with `|=`, `&=` or `^=`. Everywhere else it abstains, and
the bytes are the base's.

Pairs (each is one property; golden differs across the pair; both modes):

| clause | equal side | residue side |
|---|---|---|
| bit select against a one-bit part select | `V/v_and_bit` (golden 0x0b, LRM) | `V/v_and_part` (golden 0x0f, the right side alone) |
| `&=` against `+=` | `V/v_and_bit` | `V/v_add_bit` (golden UINT 12 = s + 1) |
| `&=` against `<<=` | `V/v_and_bit` | `V/v_shl_bit` (golden 0x0f) |
| bit xor against one-bit part xor | `V/v_xor_bit` | `V/v_xor_part` (golden 0x0b) |

Abstentions where golden still folds the LRM value (A lines):

- `V/v_xor_2d`: `s[0] ^= 4'd3` on a `logic [1:0][3:0]`. Golden gives
  0x08, the LRM value.
- `V/v_xor_int`: `s[3] ^= 1'b1` on an `int`. Golden gives 3, the LRM
  value.

Coverage: of the 16 grid cells where golden folds a compound bit write to the
LRM value, the fixed law reproduces 14. These read STRICT_EQUAL in both
modes:

- under `tests/probe/v11u710repro/cases/V`: v_and_bit, v_or_bit,
  v_or_bit_loop, v_xor_bit, v_xor_bit_desc;
- under `.../R2`: c_and_bit0, c_and_bit_call, c_or_bit_call, c_or_bit_k,
  c_or_loop, c_xor_bit, c_xor_bit_call, c_xor_desc, c_xor_loop.

It abstains on the two A cells. `R2/c_div_part` and `R2/c_mul_part` are
equal again, as on the base.

Lost by the fix: three cells the implementer's law turned equal only because
golden's "right side alone" happens to equal the LRM value there. They are
kept as residues: `R2/c_and_part`, `R2/c_and_part_call` (`s = 8'h0f;
s[3:0] &= 4'd5`) and `V/v_xor_int` (the int case above).

All 57 of the implementer's equal cases stay STRICT_EQUAL in both modes on
the fixed binary. Its compound cases are all bit selects with `|=`.

## Surelog bugs found (bug table rows for the master, minimal sources)

1. A compound write to a local with no value reads the local as 0, where
   IEEE 1800-2017 6.8 gives x. Source `cases/BUG/s14min`:
   `logic [1:0] s; s[0] |= 1'b0; s[1] |= 1'b1; return s;`. Golden 2'b10,
   LRM 2'b1x. The implementer's s14 abstention is confirmed. Ours keeps the
   func_call.
2. A compound part select and an arithmetic compound bit select. Source
   `cases/BUG/partcomp`:
   - `s = 8'h0f; s[7:4] += 4'd3;`: golden 18, LRM 8'h3f;
   - `s = 8'h0f; s[3:0] |= 4'd1;`: golden 8'h01, LRM 8'h0f;
   - `s = 8'h01; s[1] <<= 1;`: golden 8'h03, LRM 8'h01.

   The fixed law abstains on all three.
3. A descending indexed part select write. Source `cases/BUG/ipdesc`:
   `s = '0; s[7 -: 4] = 4'd2;`. Golden 8'h40 (the bits reversed), LRM
   8'h20. The base already folds this to the LRM value; no law of this pass
   writes it.

## The master's items

1. **t03** (golden / base / patched, both modes). The fold of each
   localparam, from the param_assign in topModules:

   | param | golden | base | implementer | verified |
   |---|---|---|---|---|
   | A part | BIN 10010010, shared | BIN, two objects | BIN, shared | BIN, shared |
   | B comp | BIN 11110101, shared (Surelog bug 2) | UINT 33, two | BIN 00100001, shared (LRM, not golden) | UINT 33, two (base) |
   | C memb | BIN 00010010, shared (Surelog; LRM 226) | UINT 226 | UINT 226 | UINT 226 |
   | D cnt | UINT 3, two | same | same | same |
   | E outer | BIN 0101, shared | UINT 5, two | BIN 0101, shared | BIN 0101, shared |
   | F own | BIN 1110, shared | BIN, two | BIN, shared | BIN, shared |

   The key `ref_typespec ^constant`: golden 23, base 25, implementer 21,
   verified 22. Golden's 23 includes two references under the constants of
   the struct members (`UINT:2` under `typespec_member n`), which neither
   base nor patched writes (the base's C struct `cont_assign` is missing).
   The base's 25 includes four `cont_assign` copies (A, B, E, F) that golden
   shares. Matched by parent chain, every reference golden has and the base
   matched is matched on the patched binary. The extra "golden missing" is
   the key count: the base's surplus copies were masking golden's two
   struct references. The one real defect was B's value (the break above).
2. **t04**: golden 20, base 25, patched 19, both modes. Per reader:

   | reader | golden | base | patched |
   |---|---|---|---|
   | u0.P (default) | one shared object | two | one shared |
   | u0, u1, u2 `.w = Q` (wider left side) | one shared object, size 5 | two (UINT, size 8) | one shared |
   | top X (also u2's override) | one shared object | two | one shared |
   | top Y | one shared object | two | one shared |
   | top `~Z` | param only | param only | param only |
   | generate g[0], g[1] G | shared | shared | shared |
   | u1.P, u2.P (override) | shared BIN | two UINT | two UINT (OV residue) |
   | R (struct) | 6 objects | 3 | 3 |
   | interface X | shared | param only | param only |

   The override (u1.P, u2.P), the struct R and the interface X are base
   residues, the same in base and patched. 20 - 3 (R, absent in both) + 2
   (u1.P, u2.P copies) = 19. No reference golden has and the base matched
   is lost. X passed to u2 is not a second continuous-assignment reader:
   golden shares it.

   `strictcmp.parent.bin --parent 1` reads STRICT_EQUAL on every converted
   B and S cell in both modes.
3. **The unreferenced copy.** lcobjects over every grid in both modes:
   `unr_new=0` everywhere, so there is no new unreached object and no new
   parentless one. Over every cell of every grid: uhdm-dump exits 0, and
   neither comparator exits with a signal.

   The shape that crashed (two or three instances, and a generate-for): B
   cells b_inst2, b_inst3, b_gen_inst3 and b_gf3, plus b_inst2_ov and the
   implementer's s04_ov2 and s04_ov3. All exit 0 in both modes and read
   STRICT_EQUAL (b_gf3 was already equal on the base).
4. **§ childOutScopedPortStaysNet710 against 704.** The `u` port kinds,
   golden / base / patched, both modes:

   | case | golden | base | patched |
   |---|---|---|---|
   | n01 | net | var | net |
   | n06 | net | var | net |
   | n02 (import) | var | var | var |
   | n07 (`$unit`) | var | var | var |
   | n08 (`var`) | var | var | var |
   | n09 (nested struct) | var | var | var |
   | n03 (always_comb) | **net** | net | net |
   | n10_alias_min | var | var | var |

   So:
   - n03 is not a boundary of golden: golden writes the net on both sides.
     `childDrivenOut9` is the base's own condition for writing a variable,
     and the law only takes back that decision. The n01/n03 B line is
     removed.
   - n10 (a package typedef of the array) is a B boundary, not an A line:
     golden writes a variable. The minimal pair is n06 against
     `NA/n10_alias_min`.
   - The n07 and n08 pairs now use n06, which differs in that one property.
     The import pair is the new `NB/n02_import_min`, which reads equal.

   Attack cells (`tests/probe/v11u710repro/cases/N`):
   - Convert in both modes: c_base, c_absent (the port not connected),
     c_unconnected (`.o()`), c_parent_net, c_out_and_read, c_two_inst_diff,
     c_wire_kw.
   - Unchanged and equal: c_inout, c_input_read, c_gen_assign,
     c_elem_assign_gen, c_member_assign, c_enum_arr, c_type_param,
     c_unpacked_dim.
   - Unchanged and not equal: c_modport.
   - Nearer, not equal:
     - c_inst_array (`-elabuhdm`, instance array): the u[0] and u[1] nets
       are now golden's; golden's extra element struct_net is a base
       residue.
     - c_nonansi: the kind is now golden's net. The line stays the base's
       (7:24 against golden's 5:18), as in c_nonansi_var on the base. idnew
       flags the key (kind, line); the object is golden's at another span.
   - n11 and n_gf: the child's ports are now nets as in golden; the parent's
     variable remains (residue).

   Overlap with 704: both laws use the same helpers
   (`packedStructArrayElemTs`, `structTsIsNetStrict`) on different flags.
   `genReadPort9` is for an input read in a generate scope, and
   `childDrivenOut9` for an output the child drives. One port cannot be
   both, so no port is taken by both laws.
5. **§ connTernConstArm710.**
   - t02: the 14 objects beyond golden are all the base's: n-beyond ⊂
     p-beyond, and nothing is new against the base. They are the
     `logic_typespec 8:9` copies and u6's `(P ? a : b) & c` operation (a
     conditional that is an operand, which golden reduces too: an A line,
     `T/t_operand_cond`).
   - Held-out grid T, 20 cells over both modes, all convert to STRICT_EQUAL:
     - condition forms: P, !P, a localparam, `K + J == 5`, `$bits`, a genvar
       comparison, a generate-if, the top level;
     - arm kinds: name, concatenation of selects, part select, bit select,
       struct member, sized literal, `'1`, struct, cast, operation, nested
       conditional, parenthesised.
   - The input condition (`t_input_cond`) keeps the operation and stays
     equal.
   - The name arm's ref_obj without an actual is golden's binding: the
     strict comparator reads every reference's binding, and these cells are
     STRICT_EQUAL.
6. **The replay laws** (grids R2 and S, golden / base / patched bit by bit,
   in `cases`):
   - while, do-while, break, a write under `if`, recursion, a signed local
     and a 2-D packed whole-element write all fold to golden's bits. Those
     the base had folded become equal by the shared object.
   - sv_if and sv_while (a select write of an enum-case call) convert by
     § storeCallValued710.
   - Unpacked array element: golden folds, base and patched do not (base
     residue, unchanged).
   - Unvalued argument (`w_unvalued_arg`, `sv_unvalued`): golden keeps the
     func_call. Base and patched are byte-identical (UINT fold, base
     residue); the laws do not make the replay go on.
   - The compound operators: see the fix.
   - Shadow law (grid H2: callee local wider, narrower, written by part
     selects, caller compound `^=`): 4/4 convert in both modes. The
     implementer's h07/h01 abstention stands.
   - Not this pass's: in `sv_bit_loop` golden keeps a func_call where base
     and patched fold (a base residue). The law adds golden's six literal
     stamps there. idnew counts one `ref_typespec ^constant` above both,
     because of the base's fold copies.
7. **Switch-off identity** (`v1.bin` against `pristine.bin`): 249 cells × 2
   modes. These are the implementer's 77 cases, the master's 4 cells and my
   168 cells. With `R11U710_OFF` all 497 legal runs are byte-identical to
   the pristine binary's; the one slang-illegal cell is excluded. Each
   switch alone moves only cells of its own law's group (cell runs):
   - STORECALL 56 (S, SW, CS, BS, SH);
   - COMPOUNDSEL 76 (CS, SH, H2, R, R2, V, M);
   - SHADOWSELVAL 20 (SH, H2, M);
   - BINCASHARE 172 (the folded-parameter grids);
   - CHILDOUTNET 44 (N, NT, M);
   - CONNTERNARM 62 (T, TA, M);
   - `R11V710_COMPOUNDBITOP_OFF` 84 (R, R2, V, BUG, M).

   Every one of the 4980 runs of the binary exits 0, except the slang-illegal
   `t_out_port` (an output port connected to a conditional; slang: "not
   assignable"), which is not kept.

## Axes my grids hold fixed

- One package function per cell (R2, S, B): a function of the module itself
  is in t03 F; a function in an interface is in t04.
- Every folded localparam is read by `assign o = A` with the same width:
  - wider: t04 Q;
  - override: b_inst2_ov, w_part_call_ov;
  - generate: b_gf3, b_gen_inst3;
  - interface: b_iface (unchanged).
- Ternary cells use one sub instance per cell (a generate-for of 3 in
  t_gen_genvar).
- Child-out cells: one-level child, the port named `o`, the struct `s_t`:
  - t01 varies the shapes;
  - c_two_inst_diff varies the width per instance.

## Predicted movers (written before the gate)

- uhdm2rtlil ff_reset_loop_named_pattern_cfg_index, default and testflags:
  CMP_NOTEQUAL to CMP_EQUAL, by § childOutScopedPortStaysNet710.
- probe: only-fresh: the implementer's 57 cases and my 72 cases, all EQUAL.
- No other verdict mover, in surelog, uhdm2rtlil or sv-tests.
- Content moves expected in open rows: const_func_case_chain and
  typedef_packed_alias_elem_dyn_row_select (both modes).

## Three B lines that are mechanism scopes, not golden boundaries

Golden writes the same thing on both sides of these pairs, and so do we:

- `SH/h05` and `h06`: both are BIN 1110, shared.
- `SW/s04` and `BS/s09`: the base already goes on there.
- `NT/n01` and `n03`: both are nets. This line is removed.

Each clause names where the law's code acts. Outside it, the base or another
law of the pass already writes golden's objects. No cell outside these
clauses was found where golden does what the law does and we do not.

## Gate (verified.bin, `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit status 0.

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=129 (57 + 72, all EQUAL and strict-equal) |
| surelog | regressions=0 conversions=0 changes=0 |
| uhdm2rtlil | regressions=0 conversions=2 changes=0 |
| svtests | regressions=0 conversions=0 changes=0 |

The two uhdm2rtlil conversions are ff_reset_loop_named_pattern_cfg_index,
default and testflags, CMP_NOTEQUAL to CMP_EQUAL. This is the prediction.

Per switch, on the three rows the pass moves (both modes, our binary on
the row's own command line):

- ff_reset_loop_named_pattern_cfg_index: `CHILDOUTNET_OFF` alone gives the
  pristine bytes.
- typedef_packed_alias_elem_dyn_row_select: `CONNTERNARM_OFF` alone gives
  the pristine bytes.
- const_func_case_chain: `STORECALL_OFF` alone gives the pristine bytes;
  `COMPOUNDSEL_OFF` and `SHADOWSELVAL_OFF` give partial moves.
  `R11V710_COMPOUNDBITOP_OFF` changes nothing: the row's compound writes
  are bit selects with `|=`. Its `CONV_INT` is now golden's BIN 1111; the
  override `m.ICFG` stays UINT 15 (the implementer's OV residue).

## Content scan against the control sweep of 924304740

The scan found 336 pairs whose content moved:

| what | pairs | reading |
|---|---|---|
| ONLY_SWEEP | 129 | the new probe cases of 710 and v710 |
| uhdm2rtlil target rows | 6 | ff_reset_loop_named_pattern_cfg_index (converted), const_func_case_chain and typedef_packed_alias_elem_dyn_row_select (nearer, above), in both modes |
| uhdm2rtlil ibex and prim rows | 36 | path noise |
| surelog rows | 11 | path noise: SimpleUVM, MiniAmiq, SeqDriver and ApbSlave in both modes, Scoreboard in default, Tnoc in both modes |
| probe r11u123canon t07 | 1 | byte-identical to the pristine rerun |
| sv-tests | 157 | path noise: the UVM rows, the chapter-18 constraint rows and generated tnoc |

How the noise was shown: `pristine.bin` was rerun on each row's own command
line in this worktree and compared with the gate's database.

- All 47 suite rows (36 uhdm2rtlil, 11 surelog) read STRICT_EQUAL under
  `--canon-fullname 2`, except Tnoc in both modes. Tnoc overflows the
  canonical walk; its databases are byte-identical to the rerun.
- A spread sample of 20 sv-tests rows (every 8th) reads STRICT_EQUAL.
- sv-tests generated tnoc reads STRICT_EQUAL under `--no-canon` (3,210,033
  objects).

The only uhdm2rtlil rows whose bytes moved while their verdict stayed not
equal are const_func_case_chain and typedef_packed_alias_elem_dyn_row_select,
both nearer to golden. This is where a downstream verdict could move.

## Residues (`tools/probe/v11u710repro/cases`)

- V: v_add_bit, v_sub_bit, v_shl_bit, v_mod_bit, v_and_part, v_and_ipart,
  v_xor_part (golden is not the LRM value; the law abstains);
- V: v_xor_2d, v_xor_int (golden is the LRM value; the law abstains: A lines);
- R2: c_and_part, c_and_part_call (equal by coincidence before the fix);
- T: t_operand_cond;
- N: c_nonansi, c_nonansi_var, c_inst_array;
- NA: n10_alias_min (the B pair's residue side);
- BUG: s14min, partcomp, ipdesc (Surelog bugs above).

The generators of the grids are in `gen/` (each takes the output directory
as its argument).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 707 (it
applied without a conflict), built in the main tree, against the
binary of that head. Four held-out cells (`landing/`) and the
fourteen cases of the seven clause pairs, default and `-elabuhdm`:
every run exits 0, no cell is further from golden than the base by
order-free distance, no key stands above golden's and the base's
count, no new object is unreached or without a parent. Distance of
the dumps to golden (base to patched; golden's objects missing;
objects beyond golden), default mode (the elaborated mode reads
alike):

| cell | distance | verdict |
|---|---|---|
| t01 nine port shapes of a child in three levels (a scalar package struct, one and two packed dimensions, an enum array, a parameterised dimension, a port driven in a generate-for, by `always_comb`, by a grandchild, by two element assigns) | 219 to 0 (39 to 0; 39 to 0) | CMP_FAIL to STRICT_EQUAL |
| t02 conditional port actuals: parameter, localparam and genvar conditions, literal, concatenation, struct and member arms, nested, an operand of an operation, an input condition | 748 to 84 (16 to 0; 127 to 14) | CMP_FAIL |
| t03 six localparams folded from functions with select writes (part selects from calls, a struct member's bit, compound operators, a counter, a shadowed local, a module's own function) | 197 to 173 (21 to 22; 23 to 6) | CMP_FAIL |
| t04 BIN parameters read by one assign, by an assign and an override, under an operator, in a child (default and overridden), with a wider left side, struct-typed, per generate iteration, in an interface | 442 to 426 (66 to 67; 49 to 14) | CMP_FAIL |

Named counts. t03 and t04 hold one more of golden's objects
missing than the base by the count of one key (the unlocated
typespec reference under a constant: golden 23, base 25, patched
22 in t03; 20, 25, 19 in t04). The verifier read both by parent
chain (items 1 and 2 above): golden's references that are missing
are the struct-member ones, which neither binary writes; the
base's count covered them with the references of its surplus
copies of the continuous assignments' constants, which the
sharing law removes (objects beyond golden 23 to 6 and 49 to 14).
No reference golden has and the base wrote is lost. t02's 14
objects beyond golden are the base's. t03's value for the
compound part-select function is the base's (the call stays):
golden's value there contradicts the LRM.

The clause pairs read as the laws state: the first case of every
pair goes to STRICT_EQUAL in both modes; the second case of the
bit-select pair is the part-select residue and keeps the base's
bytes.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil ff_reset_loop_named_pattern_cfg_index
converts (default and testflags); 129 new probe cases, all EQUAL;
downstream, typedef_packed_alias_elem_dyn_row_select goes from
EQUIVALENT to IDENTICAL; Surelog and sv-tests: no mover. Content
scan against the sweep of the previous head: that row and the two
open rows the pass moves nearer (const_func_case_chain,
typedef_packed_alias_elem_dyn_row_select), both modes; every other
database is identical.
