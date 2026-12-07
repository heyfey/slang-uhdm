# Pass 613 verifier (v11u613repro): § declIfaceArrayElab613

Verifier of the implementer's pass r11u613repro. Golden is Surelog v1.95's
database; LHS / `-` is golden, RHS / `+` is ours. Base 16652e87f (pass 610
landed); the implementer's patch applied with `git apply -3`.

## Verdict: ACCEPT-WITH-FIX

One law, `§ declIfaceArrayElab613` (R11U613_DECLIFACEARR_OFF, R11U613_OFF).
The array, its elements, its place in the scope's list and the duplicate's
parameters are golden's on every cell measured. The size reducer was wider
than golden: where it could not reduce an operand it fell back to
fillSizeDimRange's unreduced operand and wrote objects golden does not have
(a `ref_obj`, an `operation`, a `func_call`, a `hier_path` under the array's
range), and in other cells it wrote a constant in another encoding or at
another location. The fix (switch `R11V613_SHAPE_OFF`, under the law's own
switches) makes the law abstain where it cannot reduce, BEFORE any element's
duplicate is minted (the database is then the base's, byte for byte), and
corrects four rules golden contradicts.

## Reproduction

- `scratch/A/pristine.bin` handed to this slot was NOT the base binary: its
  md5 is the implementer's v5.bin (it holds `R11U613_DECLIFACEARR_OFF`); on
  it every implementer cell reads EQUAL for both binaries. The base binary
  used here is the control binary of 16652e87f (the master's `control.bin`,
  md5 25c6cf95d81e942e74921ecc2b9c2364, no pass-613 string).
- The rebased patched binary has build/slang-uhdm's md5
  (ab2558d984c18bdead6cef8d2a7add2d), as the brief says.
- Implementer grid on the new base: 61 cases under tests/probe/r11u613repro
  read EQUAL on the patched binary (58 NOT_EQUAL on the base, 3 boundary
  halves EQUAL on both); the 9 residues read NOT_EQUAL on both. Reproduced.
- Abstentions p05, p09 (an array inside an interface) and s07 (2-D): the
  patched database is the base's byte for byte (implementer's binary and
  verified binary). s24 (`$unit` parameter) was NOT an abstention in the
  implementer's patch: it wrote the array with an unreduced `ref_obj UN`
  under its range; with the fix it is the base's bytes.
- The 35 probe rows "returned to their old strict heads": 12 sampled
  (r10rgg3 f1, h1; r10rgg4 c9; r10vrgg17 v8; r11u220 IA/i08; r11u264
  P/p19; r11u311 GI/g34; v11u287 VR/vr01; v11u303 VT/vt09; v11u413 VA/va06;
  v11u523 VI/vi04; v11u518 ve/whole_pass): each head (field and count) is
  the v1.94 baseline's strict detail (`git show ffd2cebfa^:results/golden_probe.csv`).

## Breaks found (implementer's binary) and the fix

Held-out attack grid: 129 cells under tests/probe/v11u613repro/cases (86,
strictly EQUAL on the verified binary) and tools/probe/v11u613repro/cases
(43 residues). Axes: S the size form's operand (sized, based, unsized
literal; `+ - * / % ** << |`; three operands; nested parentheses; unary
minus; ternary; cast; function call; `$clog2` `$bits` `$size` `$high`; a
localparam of type int, int unsigned, longint, bit [3:0], integer, untyped,
a sized initialiser; a package, imported and struct-member parameter); R the
range form's bounds (the same forms, negative, ascending, nonzero); H the
hierarchy (an override two levels up: literal, expression, sized, based,
chain to a default, `$clog2`, ternary; a parameterised interface; a module
array parent; nested and case generate; the same module twice); G genvars
(bare, `g+1`, `(g)`, `g*N`, a range bound, a block localparam, a module
without parameters); O order (arrays, single instances and a module array
interleaved; arrays in two generate blocks; a port-view array beside
declared arrays; same name at top and in a block; an element passed down
two levels; unconnected ports; an interface whose array feeds another).

Implementer's binary: in 56 of the 128 first cells the array it wrote is
not golden's (golden writes the array in all 128):

| what | cells (v11u613repro) | golden | implementer |
|---|---|---|---|
| unreduced operand under the range (objects golden lacks) | S/a07-a10, a22, a28, a29, a35-a39, G/g01, g02, g04, g05, H/h06, r11u613 S/s24 | one constant | `ref_obj` / `operation` / `func_call` / `hier_path` / `sys_func_call` |
| literal re-encoded | S/a01 `4'd2`, a02 `'h2`, R/r03, r04 | the literal as written (DEC size 4, HEX size -1) | INT 64 |
| location at the leftmost primary | S/a03 `N+M-1`, a33, a41, a48; R/r24 | the top operation's left operand (`N+M`) | `N` |
| `$bits(...)` inside an operation or of an expression/typedef | S/a52-a55 | the whole call | the system name |
| range bound `+`, shift, `$clog2`, genvar | R/r20, r21, r27, r15, r31, G/g03 | UINT | INT |
| range bound parentheses | R/r12, r23, r30 | stripped; `(N)` is N's value object with its type link | first token, INT |
| override chain ending in an operation | H/h04, h18, h20, R/r26 | UINT (`K+1` reduced) | INT (§ sizeDimOvrChain4) |
| conditional / unary minus / negative bound | S/a07, a20, a65, R/r01, r16 | another vpiSize (1, or none) | the element count |
| a genvar in a module without parameters | G/g02, g05 | UINT 64 at `g` | unreduced (`Param_assigns()` was required before the genvar test: a clause from the template, every implementer genvar cell had a parameter) |

The fix (ModuleEmit.cpp, all under `fixOn(613, "R11V613_SHAPE_OFF")` and
inside the law's own switches):

1. `declArrShapeOk613` (new member): the array is written only where every
   operand of the dimension is modelled: an unsized decimal literal; a
   parameter of the instance (its param_assign constant; overridden: the
   override chain's terminal unless that is an operation, `declArrOvrIsOp613`);
   a loop genvar (`declArrIsGenvar613`: the block's implicit localparam, its
   syntax the loop identifier, not a localparam declared in the block);
   `+ - * /`, `$clog2`, `$bits` and parentheses over those
   (`declArrEnc613`). Refused anywhere in the dimension: a conditional or a
   unary operator, and a negative bound. Evaluated before the element loop,
   so an abstention mints no duplicate.
2. `declArrEnc613` / `declArrLeadRange613`: the implementer's encoding and
   location hoisted out of `declArrSizeFold613` and shared with the range
   form; the genvar test precedes the `Param_assigns()` test; the location
   is the left operand one level down; `$bits` at its system name only for a
   keyword data type alone.
3. Range form: a bound's parentheses are stripped before `paramBound` /
   `mkFold`; an operation bound reads `declArrEnc613`'s encoding and the
   shared location.
4. A bare genvar size `[g]` goes through `declArrSizeFold613`.

What `-`, `*`, `/` do not need: golden folds them to INT 64 whatever the
operand (a package parameter, a call, `$size`, a struct member, a sized
literal, an override to a sized or based literal: S/a60-a64, H/h30, h31 all
golden's array on the implementer's binary). Kept.

## Grid (base | implementer | verified | verified's output)

`array`: the verified binary writes the array; `abstain`: its database is
the base's byte for byte. Every `array` cell that is not EQUAL has golden's
interface_array block (dump of the array identical); its first difference
is an older one (the definition view's module_array / port array_typespec
for O/o03, o04, o08 and the `$bits` / `$size` / call cells).

| cell | dimension | base | impl | verified | output |
|---|---|---|---|---|---|
| G/g01_genvar_bare | `ifc x[g]` | NE | NE | EQ | array |
| G/g02_genvar_plus_lit | `ifc x[g+1]` | NE | NE | EQ | array |
| G/g03_genvar_range | `ifc x[g:0]` | NE | NE | EQ | array |
| G/g04_gen_localparam | `ifc x[L]` | NE | NE | NE | abstain |
| G/g05_genvar_paren | `ifc x[(g)]` | NE | NE | EQ | array |
| G/g06_genvar_mul_param | `ifc x[g*N]` | NE | EQ | EQ | array |
| H/h01_ovr_two_levels | `ifc x[N]` | NE | EQ | EQ | array |
| H/h02_ovr_two_levels_expr | `ifc x[N+1]` | NE | EQ | EQ | array |
| H/h03_ovr_two_levels_range | `ifc x[N-1:0]` | NE | EQ | EQ | array |
| H/h04_ovr_expr_value | `ifc x[N]` | NE | NE | NE | abstain |
| H/h05_ovr_sized | `ifc x[N]` | NE | EQ | EQ | array |
| H/h06_ovr_sized_plus | `ifc x[N+1]` | NE | NE | NE | abstain |
| H/h07_ovr_mul | `ifc x[N*2]` | NE | EQ | EQ | array |
| H/h08_ovr_range_bound | `ifc x[N:1]` | NE | EQ | EQ | array |
| H/h09_param_ifc_ovr | `` | NE | EQ | EQ | array |
| H/h10_modarr_parent | `ifc x[2]` | NE | EQ | EQ | array |
| H/h11_nested_gen | `ifc x[2]` | NE | EQ | EQ | array |
| H/h12_case_gen | `ifc x[2]` | NE | EQ | EQ | array |
| H/h13_param_size_ovr_top | `ifc x[N]` | NE | EQ | EQ | array |
| H/h14_genfor_param_size | `ifc x[N+i]` | NE | EQ | EQ | array |
| H/h15_genvar_mul | `ifc x[i*2]` | NE | EQ | EQ | array |
| H/h16_ovr_chain_default | `ifc x[N]` | NE | EQ | EQ | array |
| H/h17_ovr_clog2 | `ifc x[N]` | NE | EQ | EQ | array |
| H/h18_ovr_expr_plus | `ifc x[N+1]` | NE | NE | NE | abstain |
| H/h19_ovr_chain_default_plus | `ifc x[N+1]` | NE | EQ | EQ | array |
| H/h20_ovr_expr_bare | `ifc x[N]` | NE | NE | NE | abstain |
| H/h21_ovr_lit_bare | `ifc x[N]` | NE | EQ | EQ | array |
| H/h22_ovr_ternary | `ifc x[N]` | NE | EQ | EQ | array |
| H/h30_ovr_sized_minus | `ifc x[N-1]` | NE | EQ | EQ | array |
| H/h31_ovr_based_mul | `ifc x[N*1]` | NE | EQ | EQ | array |
| O/o01_interleaved | `` | NE | EQ | EQ | array |
| O/o02_two_genblocks | `` | NE | EQ | EQ | array |
| O/o03_portview_and_decl | `` | NE | NE | NE | array |
| O/o04_portview_after_decl | `` | NE | NE | NE | array |
| O/o05_elem_passed_down2 | `` | NE | EQ | EQ | array |
| O/o06_gen_and_top_same_name | `ifc x[2]` | NE | EQ | EQ | array |
| O/o07_array_unconnected_ports | `ifc x[2]` | NE | EQ | EQ | array |
| O/o08_iface_with_iface_array_port | `ifc x[2]` | NE | NE | NE | array |
| R/r01_neg_bound | `ifc x[-1:0]` | NE | NE | NE | abstain |
| R/r02_asc_exprs | `ifc x[N-2:N-1]` | NE | EQ | EQ | array |
| R/r03_sized_bounds | `ifc x[4'd1:4'd0]` | NE | NE | NE | abstain |
| R/r04_based_bounds | `ifc x['h1:0]` | NE | NE | NE | abstain |
| R/r05_localparam_bound | `ifc x[L:0]` | NE | EQ | EQ | array |
| R/r06_uns_bound | `ifc x[U:0]` | NE | EQ | EQ | array |
| R/r07_bit4_bound | `ifc x[B:0]` | NE | EQ | EQ | array |
| R/r08_untyped_bound | `ifc x[P:0]` | NE | EQ | EQ | array |
| R/r09_nonzero_both_expr | `ifc x[N+2:N+1]` | NE | NE | EQ | array |
| R/r10_pkg_bound | `ifc x[pk::N:0]` | NE | NE | NE | abstain |
| R/r11_clog2_bound | `ifc x[$clog2(4)-1:0]` | NE | SNE:endcol | EQ | array |
| R/r12_paren_bound | `ifc x[(1):0]` | NE | NE | EQ | array |
| R/r13_integer_bound | `ifc x[I:0]` | NE | EQ | EQ | array |
| R/r14_longint_bound | `ifc x[L:0]` | NE | EQ | EQ | array |
| R/r15_shl_bound | `ifc x[1<<0:0]` | NE | NE | NE | abstain |
| R/r16_neg_asc | `ifc x[0:-1]` | NE | NE | NE | abstain |
| R/r17_lit_minus_lit | `ifc x[2-1:0]` | NE | EQ | EQ | array |
| R/r20_lits_plus | `ifc x[1+1:0]` | NE | NE | EQ | array |
| R/r21_param_plus0 | `ifc x[N+0:0]` | NE | NE | EQ | array |
| R/r22_param_mul | `ifc x[N*1:0]` | NE | EQ | EQ | array |
| R/r23_paren_op | `ifc x[(N-1):0]` | NE | SNE:col | EQ | array |
| R/r24_nested_left | `ifc x[N-1+0:0]` | NE | SNE:endcol | EQ | array |
| R/r25_ovr_op | `ifc x[N-1:0]` | NE | EQ | EQ | array |
| R/r26_ovr_bare_expr | `ifc x[N:0]` | NE | NE | NE | abstain |
| R/r27_uns_plus | `ifc x[U+0:0]` | NE | NE | EQ | array |
| R/r28_ovr_bare_param | `ifc x[N:0]` | NE | EQ | EQ | array |
| R/r30_paren_param_bound | `ifc x[(N):0]` | NE | NE | EQ | array |
| R/r31_clog2_bound_bare | `ifc x[$clog2(2):0]` | NE | NE | EQ | array |
| R/r32_paren_param_op | `ifc x[(N)-0:0]` | NE | SNE:endcol | EQ | array |
| S/a01_sized_lit | `ifc x[4'd2]` | NE | NE | NE | abstain |
| S/a02_based_unsized | `ifc x['h2]` | NE | NE | NE | abstain |
| S/a03_three_ops | `ifc x[N+M-1]` | NE | SNE:endcol | EQ | array |
| S/a04_shl | `ifc x[1<<1]` | NE | NE | NE | abstain |
| S/a05_pow | `ifc x[2**1]` | NE | SNE:endcol | NE | abstain |
| S/a06_mod | `ifc x[5%3]` | NE | SNE:endcol | NE | abstain |
| S/a07_ternary | `ifc x[N>1?2:1]` | NE | NE | NE | abstain |
| S/a08_func | `ifc x[f(1)]` | NE | NE | NE | abstain |
| S/a09_size_of | `ifc x[$size(arr)]` | NE | NE | NE | abstain |
| S/a10_high_plus | `ifc x[$high(arr)+1]` | NE | NE | NE | abstain |
| S/a11_uns_param | `ifc x[N]` | NE | EQ | EQ | array |
| S/a12_longint | `ifc x[N]` | NE | EQ | EQ | array |
| S/a13_bit4 | `ifc x[N]` | NE | EQ | EQ | array |
| S/a14_integer | `ifc x[N]` | NE | EQ | EQ | array |
| S/a15_untyped_plus | `ifc x[N+1]` | NE | EQ | EQ | array |
| S/a16_mixed_sign | `ifc x[N+U]` | NE | EQ | EQ | array |
| S/a17_bit4_plus | `ifc x[N+1]` | NE | EQ | EQ | array |
| S/a18_sub_lits | `ifc x[3-1]` | NE | EQ | EQ | array |
| S/a19_div | `ifc x[N/2]` | NE | EQ | EQ | array |
| S/a20_neg_neg | `ifc x[-(-2)]` | NE | SNE:endcol | NE | abstain |
| S/a21_sized_plus | `ifc x[4'd1+1]` | NE | SNE:endcol | NE | abstain |
| S/a22_param_plus_sized | `ifc x[N+4'd1]` | NE | NE | NE | abstain |
| S/a23_clog2_param | `ifc x[$clog2(N)]` | NE | EQ | EQ | array |
| S/a24_paren_op | `ifc x[(N+1)]` | NE | EQ | EQ | array |
| S/a25_lit_plus_param | `ifc x[1+N]` | NE | EQ | EQ | array |
| S/a26_uns_plus | `ifc x[U+1]` | NE | EQ | EQ | array |
| S/a27_longint_plus | `ifc x[L+1]` | NE | EQ | EQ | array |
| S/a28_bitwise_or | `ifc x[N|2]` | NE | NE | NE | abstain |
| S/a29_cast | `ifc x[int'(2)]` | NE | NE | NE | abstain |
| S/a30_sized_param | `ifc x[N]` | NE | EQ | EQ | array |
| S/a31_mul_params | `ifc x[N*M]` | NE | EQ | EQ | array |
| S/a32_sub_params_uns | `ifc x[U-1]` | NE | EQ | EQ | array |
| S/a33_plus_three | `ifc x[1+0+1]` | NE | SNE:endcol | EQ | array |
| S/a34_minus_paren | `ifc x[(3)-1]` | NE | EQ | EQ | array |
| S/a35_pkgparam | `ifc x[pk::N]` | NE | NE | NE | abstain |
| S/a36_pkgparam_plus | `ifc x[pk::N+1]` | NE | NE | NE | abstain |
| S/a37_import_param | `ifc x[N]` | NE | NE | NE | abstain |
| S/a38_import_param_plus | `ifc x[N+1]` | NE | NE | NE | abstain |
| S/a39_struct_member | `ifc x[SP.a]` | NE | NE | NE | abstain |
| S/a40_bits_type | `ifc x[$bits(logic [1:0]` | NE | NE | NE | array |
| S/a41_nested_plus_top | `ifc x[N-1+1]` | NE | SNE:endcol | EQ | array |
| S/a42_paren_longint | `ifc x[(N)]` | NE | EQ | EQ | array |
| S/a43_paren_uns | `ifc x[(N)]` | NE | EQ | EQ | array |
| S/a44_plus_nested_paren | `ifc x[(1+0)+1]` | NE | EQ | EQ | array |
| S/a45_lit_plus_uns | `ifc x[1+U]` | NE | EQ | EQ | array |
| S/a46_bit4_plus_lit | `ifc x[B+1]` | NE | EQ | EQ | array |
| S/a47_param_type_untyped_plus | `ifc x[P+P]` | NE | EQ | EQ | array |
| S/a48_mul_nested | `ifc x[2*1*1]` | NE | SNE:endcol | EQ | array |
| S/a50_clog2_plus | `ifc x[$clog2(4)+1]` | NE | EQ | EQ | array |
| S/a51_param_plus_clog2 | `ifc x[N+$clog2(2)]` | NE | EQ | EQ | array |
| S/a52_bits_plus | `ifc x[$bits(v)+1]` | NE | NE | NE | array |
| S/a53_bits_expr_bare | `ifc x[$bits(v)]` | NE | NE | NE | array |
| S/a54_bits_type_plus | `ifc x[$bits(logic [1:0]` | NE | NE | NE | array |
| S/a55_bits_typedef_bare | `ifc x[$bits(t2)]` | NE | NE | NE | array |
| S/a56_bits_param_bare | `ifc x[$bits(P)]` | NE | SNE:endcol | EQ | array |
| S/a60_pkg_minus | `ifc x[pk::N-1]` | NE | NE | NE | array |
| S/a61_func_minus | `ifc x[f(2)-1]` | NE | NE | NE | array |
| S/a62_size_mul | `ifc x[$size(arr)*1]` | NE | NE | NE | array |
| S/a63_struct_minus | `ifc x[SP.a-1]` | NE | EQ | EQ | array |
| S/a64_sized_minus | `ifc x[4'd3-1]` | NE | EQ | EQ | array |
| S/a65_ternary_minus | `ifc x[(N>1?3:1)-1]` | NE | NE | NE | abstain |
| G/g07_genloop_localparam | `ifc x[N]` (block of a for loop) | NE | - | EQ | array |

Coverage: golden writes the array in all 129 cells; the verified law
reproduces golden's array in 97 (86 EQUAL, 11 with an older difference
after it) and abstains to the base's bytes in 32. The implementer's law
wrote golden's array in 72 of 128 and another array in 56.

Object identity (`idlist195`: every object with kind, name, location,
parent; a cell flags an object the verified database has beyond golden's
count and the base's surplus): no cell has an object that is neither
golden's nor the base's. The flagged counts (H/h10, O/o04, S/a62,
r11u613 U/u07, the 610 generic-port cells) are mixtures of the base's older
surplus and golden's new objects at the same key (each read by hand:
h10 is strictly EQUAL; a62's extra constant is golden's array beside the
base's older definition-view constant; o04/u07 a port view the base writes
in excess).

### Template invariants of the attack grid and the cell that flips each

| invariant | flipped by |
|---|---|
| the interface `ifc` has one port, one modport, no parameter | H/h09 (parameterised `ifp #(.W(4))`), O/o08 (a second interface `wrap`) |
| the array is named `x` and read at `x[0].d` | O/o01 (`a`, `b`, `s`, `c`), O/o06 (`x` twice), R/r01 (`x[-1]`) |
| one array in the scope | O/o01, O/o02, O/o04, O/o06 |
| the scope is `top` | H/h01-h08, h10, h13 (a leaf two levels down), G/*, H/h11, h12 (generate) |
| the clock is connected by name | O/o07 (no connection) |
| the size is a constant of `top` | H/* (overrides), G/* (genvars) |
| no element is bound to a port | O/o03, O/o04 (port view arrays), O/o05 (an element passed two levels) |

## Pass 610 interaction

- tools/probe/r11u610repro/cases/C (17) and tools/probe/v11u610repro/cases/VC
  (27 present; the brief counted 16 + 25): on the base all 44 read NOT_EQUAL;
  on the verified binary 27 read EQUAL, 13 NOT_EQUAL, 3 STRICT_NOTEQUAL
  `actual` (vc18_genshadow_nonport, vc19_recv_in_gen, vc23_paren), 1
  STRICT_NOTEQUAL `col` (vc25_paren_positional); identical verdicts on the
  implementer's binary. No object moved away from golden (identity check
  above; the flagged keys of c10, vc07, vc08, vc11, vc21, vc22, vc24 are the
  base's older port-view surplus beside golden's new array).
- The 27 now strictly EQUAL are copied (not moved: the 610 CLAUSES name
  them) to tests/probe/v11u613repro/cases/X610: r610_c01_base,
  c02_size1, c03_param, c04_asc, c05_desc, c07_depth0, c08_depth2,
  c09_samename, c11_elem, c12_positional, c13_twice, c14_gen,
  c16_recvtwice, c17_passport, c18_passlocal, c19_gen_shadow; v610_vc01_dotname,
  vc03_paren, vc04_genfor, vc05_gennest, vc09_twomodports, vc10_paramitf,
  vc12_twoports, vc13_inner2ports, vc14_size4, vc15_portnamed_diff,
  vc20_twoinst_mixed.

## Switch-off identity

242 cells (the implementer's 70, this grid's 128, pass 610's 44), byte
comparison of the database:

- verified + `R11U613_OFF=1` vs base binary: 242 identical, 0 differ.
- verified + `R11U613_DECLIFACEARR_OFF=1` vs base binary: 242 identical.
- verified + `R11V613_SHAPE_OFF=1` vs the implementer's binary: 242 identical.

## Clauses

`tools/probe/r11u613repro/CLAUSES` holds the implementer's lines with the
`$bits` line split (the system-name location is the keyword-type case only)
and the fix's lines (B: one-level location a48/s21; genvar vs parameter
g01/g07; range bound `+` vs `-` r20/r17; bound parentheses r30/r23. A: an
unmodelled operand form a01/a08; a conditional, unary or negative bound
a07/r01; an override ending in an operation h20/h18).

## Residues (verified binary), ranked

1. Abstentions where golden writes the array (32 cells): an override chain
   ending in an operation (H/h04, h06, h18, h20, R/r26), sized and based
   literals (S/a01, a02, a21, a22, R/r03, r04), shift / power / modulo /
   bitwise / cast (S/a04, a05, a06, a28, a29, R/r15), calls and `$size` /
   `$high` (S/a08, a09, a10), package / imported / struct-member parameters
   (S/a35-a39, R/r10), a generate-block localparam (G/g04), conditional and
   unary (S/a07, a20, a65, R/r01, r16), and r11u613 S/s24 (`$unit`).
   Golden's values there are in the dumps (`<cell>/g.dump`); each is a
   rule to measure, not one the law guesses.
2. Array right, older first difference: O/o03, o04, o08 (definition view's
   module_array / port array_typespec), S/a40, a52-a55 (`$bits` in the
   definition view), S/a60-a62 (definition-view range).

## Gate prediction (written before the gate)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, against the baselines of 16652e87f:

- probe: the implementer's interface-array conversions (464 on its base;
  the same rows here, none refused by the fix: no probe case of the census
  uses an operand form the fix refuses, other than r11u303 MA/m02, m14 and
  v11u531 vm/vm09, which stay NOT_EQUAL); the 35 CHANGEs back to their
  v1.94 strict heads; only-fresh 174 (r11u613repro 61, v11u613repro 113),
  all EQUAL; regressions 0.
- surelog: CONVERSION IfaceArrayPortParamSize, InstArraySizeExpr,
  InterfArrayBind, SVSwitch, both modes.
- uhdm2rtlil: the implementer's 19 tests convert in both modes; the 4
  `actual` tests (iface_array_actual_in_genscope,
  iface_array_of_one_port_passthrough, iface_array_port_elem_count_deep,
  iface_modport_omits_iface_port) at least change to STRICT_NOTEQUAL.
- svtests: no mover (no sv-tests row instantiates an interface array; a
  scan of every row's source for `<interface> <name> [..] (` found none).

## Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`)

Exit status 1. The one failing check is the sweep's first step,
`law_index.py --check`: tests/LAWS.md went stale between its regeneration
and the run (an extra evidence cell, tools/probe/v11u613repro/extra/H/h32,
was added after it; the index is regenerated and `--check` reads it
current). Every stage:

- probe: `regressions=0 conversions=471 changes=28 only-fresh=174 only-committed=0`.
  The 174 fresh rows (r11u613repro 61, v11u613repro 113) are all EQUAL.
  The 28 CHANGEs each end at the row's v1.94 strict head (field and count,
  every one compared with the v1.94 baseline). Against the implementer's run
  on the old base, 6 of its 35 CHANGEs convert to EQUAL here (pass 610's
  binding in the base): r10rgg3 h1_two_level_arr, n5_gen_scope_recv,
  r10rgg4 a7_ovr_pos_paramref, r10rggen7 t4, r10vrgg3 x9_nested_iface_port,
  v11u518 ve/whole_pass.
- surelog: `regressions=0 conversions=8 changes=0`: IfaceArrayPortParamSize,
  InstArraySizeExpr, InterfArrayBind, SVSwitch, both modes (as predicted).
- uhdm2rtlil: `regressions=0 conversions=42 changes=4`: the 19 predicted
  tests plus iface_array_of_one_port_passthrough and
  iface_array_port_elem_count_deep (pass 610 in the base) convert in both
  modes; iface_array_actual_in_genscope (actual 1) and
  iface_modport_omits_iface_port (actual 2) change to STRICT_NOTEQUAL.
  Their reference (`g_rbr.register_if`, `gen_fence.a` / `.b`, a whole-array
  connection read in a generate block) is bound in golden to element 0's
  col-0 duplicate (`register_if[0]` line 35:0, `a[0]` 33:0) and in the base
  AND the verified output to the element's own interface_inst (35:3, 33:3):
  this pass does not move it; it is the HighConn binding of a generate
  scope's read, the ground of pass 610's binders.
- svtests: `regressions=0 conversions=1 changes=0`: CONVERSION
  generated/hdlconv_std2017/hdlconvertor_std2017_p770.sv (DIFFERENT ->
  EQUAL). Not predicted: its `:files:` line points at
  hdlconvertor/tests/sv_test/std2017/p770.sv, which declares `SBus s[1:4] ()`;
  the prediction's scan read only the wrapper file. An interface array: this
  law's row.

## Content scan (gate directory against the control sweep of 16652e87f)

`contentscan.sh` (this worktree's scripts/content_scan.sh lacks
`--canon-fullname 2`): 46368 STRICT_EQUAL, 1 RAW_STRICT_EQUAL, 175
ONLY_SWEEP (the 174 new probe cases and one sv-tests row the control did
not keep), content moved in 773 rows (771 NOT_EQUAL, 2 STRICT_NOTEQUAL).
By stage:

- probe, 500 rows: 499 are the gate's CONVERSION and CHANGE rows. The other
  one is open: v11u281repro/cases/VI/vi39_iface_array_ordered (NOT_EQUAL
  before and after). The law adds golden's interface_array `u` (block
  identical to golden's), no object outside golden; its first difference is
  the older type-parameter typespec, unchanged. Toward golden.
- surelog, 23 rows: the 8 conversions; Rggen, InterfacePortMethodCall and
  Tnoc (both modes) gain declared arrays; SimpleUVM, MiniAmiq, SeqDriver,
  Scoreboard and ApbSlave have no interface array in golden or in ours
  (path and column noise). Rggen (17 arrays in golden and ours, 8 in the
  base) and InterfacePortMethodCall (5 / 5 / 2): every declared array's
  dump is golden's; the port-view arrays that differ from golden are the
  base's bytes. Tnoc: golden 1486 interface_array objects, verified 1476,
  base 988; the verified binary writes 488 declared arrays, the
  implementer's 497: the 9 it no longer writes are
  `g_output_block[4].g.u_output_block.switch_if[SWITCHES]` with
  `localparam int SWITCHES = (is_local_port(PORT_TYPE)) ? CHANNELS : 1`,
  where the implementer wrote a `ref_obj SWITCHES` under the range (cell
  tools/probe/v11u613repro/cases/H/h40_lp_ternary_call reproduces it: the
  param_assign value of that localparam is not a constant in ours, so the
  fix abstains). No object beyond golden's (idlist).
  In h40's other instance (value 1, a constant) golden's constant carries an
  `int` type link ours lacks (the same with and without the fix): a residue
  of the param_assign value, not an added object.
- uhdm2rtlil, 92 rows: 46 are the gate's movers. The rest: the ibex and
  prim rows (empty law trace on ibex_top, ibex_csr, prim_lfsr_perm: path
  noise) and 5 open rows that gain declared arrays:
  iface_array_elem_member_named_pattern, iface_array_elem_member_partsel,
  iface_array_port_elem_member_elem_read, iface_method_nested_query_call
  (every declared array's dump is golden's; the one differing block,
  `top.dut.receiver_if`, is a port view equal to the base's), and
  iface_typeparam_struct_member_bind (no interface_array anywhere: a
  single `obi_if` whose only parameter is a type parameter, bound to a
  port; the law's duplicate-parameters clause (i07/i10) now lists
  `type_parameter work@dut.dif.REQ_TYPE` under the col-0 duplicate, as
  golden does and the base did not; same object list as the base, one new
  reference; toward golden). None has an object outside golden's
  (idlist); each keeps the base's first difference. These are the rows
  where a downstream verdict could move.
- svtests, 158 rows: the UVM, constraint (chapter 18), chapter-16 UVM and
  generated UVM rows; law trace empty on a spread sample of 16 (positive
  control: the converted p770 row traces `declIfaceArrayElab613 work@top.s`).
  Path noise.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 610, 608 and
614. The verifier's grid varied the size expression; the 30 held-out
cells here (sources under `landing/`, goldens of Surelog v1.95) vary
WHERE the array stands and how often its parent is elaborated: the
declaring module instantiated twice (same parameters, an override, a
localparam size, an ascending range, size one), three levels deep, as
an instance array, in a generate-for of two iterations (and that module
twice), nested generate, generate-if with else, generate-case; two
arrays and a single instance, two interfaces, a parameterized
interface (one and two arrays, a type parameter), an interface with a
port (ordered and named), elements passed to modport ports, the array
passed to an array port and to an instance array, hierarchical
references, beside a program, a virtual interface, an array inside an
interface next to one outside, the same array name in two modules, a
bound module, an uninstantiated module.

- 25 of 30 from not equal to STRICT_EQUAL.
- m14, m28 (the array passed to an array port), m24 (an array inside an
  interface: the abstention), m29 (a type parameter of the interface):
  golden's array is gained, the row stays not equal on differences the
  base has too (the port-side objects, the abstention); distance to
  golden 174 to 124, 264 to 164, 180 to 116, 213 to 85 lines.
- m26, a module with the array BOUND into another (`bind tgt holder
  h();`): golden's array and duplicates are gained (72 lines to 12); the
  duplicates carry the element's own full name `work@dut.t.h.a[0]`,
  where golden names a bound instance's duplicates without the target's
  path, `work@dut.h.a[0]` (its elements keep `work@dut.t.h.a[0]`). A
  residue of golden's naming under a bind, STRICT_NOTEQUAL `fullname`.

A line the patched binary adds that golden lacks, read at its object:
the two full names of m26 and no other. An object neither golden nor
the base has (by kind, name, span and parent): 0. Right before and
wrong after: 0.

Pairs rerun: s01 / s00 differ in the dimension alone; p03 / p15 in the
generate condition alone; s16 / s21 in the operator alone; s02 / s05 in
the form of the dimension alone.

### The landing gate

Exit 0, `regressions=0` in the five stages, the movers the verifier's
gate read and no other: 471 probe cases to EQUAL, 174 new probe cases,
all EQUAL, 28 probe cases back at the strict head they had on v1.94;
IfaceArrayPortParamSize, InstArraySizeExpr, InterfArrayBind and SVSwitch
to equal in both modes; 21 uhdm2rtlil tests to equal in both modes,
iface_array_actual_in_genscope and iface_modport_omits_iface_port to a
strict `actual` difference; one sv-tests row to EQUAL
(hdlconvertor_std2017_p770). No downstream verdict moves.

Bytes against the control sweep: 14 of 1242 Surelog-suite databases, 56
of 3132 uhdm2rtlil, 28 of 1570 downstream: the converted and changed
tests and the open rows of the verifier's scan (Rggen,
InterfacePortMethodCall, Tnoc; iface_array_elem_member_named_pattern,
iface_array_elem_member_partsel, iface_array_port_elem_member_elem_read,
iface_method_nested_query_call, iface_typeparam_struct_member_bind).

Content against the control sweep (`scripts/content_scan.sh`): moved in
500 probe pairs (the 499 gate movers and v11u281repro VI/vi39, which
gains golden's array), in the same 14 and 56 suite pairs and in the
sv-tests rows rggen and tnoc. No other pair moved content. (sv-tests
keeps no database of an EQUAL row, so the converted row shows in the
verdict alone.)
