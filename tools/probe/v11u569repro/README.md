# Pass 569, verifier (v11u569repro): ACCEPT-WITH-FIX

Direction everywhere: LHS, `-`, golden = Surelog v1.92; RHS, `+` = ours.

Verified on the base that carries passes 567 to 572 (the implementer worked
on an older base), so the binaries' md5s differ from the implementer's; every
number below is measured on this verifier's own builds.

## Verdict

ACCEPT-WITH-FIX.  The implementer's two laws (§ modTdMemberCloneUnreduced569,
§ modUnionMemberSymBound569) reproduce and no attack cell is pristine-right,
patched-wrong.  One defect of the reference naming was found and fixed:
§ anonChainCloneRefs569v below.  It turns the implementer's one
STRICT_NOTEQUAL case (`nested_anon`) and nine of the verifier's cases EQUAL.

## Reproduction (implementer's grid, tests/probe/r11u569repro/cases/a1)

Pristine against the implementer's patch: 21 cases move (20 to EQUAL,
`nested_anon` to STRICT_NOTEQUAL fullname=10), 8 controls EQUAL on both with
the same bytes, the 3 residues (`func_struct`, `gen_td`, `td_of_td`)
CMP_NOTEQUAL on both with pristine's bytes.  All of the implementer's grid
reproduces.  On the verified binary `nested_anon` is EQUAL too: 29 of 29.

## The fix: § anonChainCloneRefs569v (`R11V569_ANONCHAIN_OFF`)

The law's member clone inside an ANONYMOUS aggregate that is itself a
member's type (`typedef struct packed { struct packed { t_t a; } in; } s_t;`,
`typedef union packed { struct packed { t_t a; } s; ... } u_t;`) named its
alias ref and its bound references from the member only (`a.t_t`,
`a.t_t.W`).  Golden names them through the containing member
(`work@dut.s_t.in.a.t_t.W`): Surelog stores no full name there,
BaseClass::ComputeFullName walks the parent chain, and the clone parents at
its member (CompileType.cpp:905-923), so these references are named exactly
like the anonymous aggregate's member refs, which § anonMemberRefChainName134
already prefixes after the fact.  The fix records the law's clones
(`modTdMemberClones569()` in src/law/LawState.h) and, where § 134 prefixes the
member ref that holds a clone, prefixes the clone's alias ref and the bare
`ref_obj`s of its range bounds (through operations) the same way.  A
system-call argument (`$clog2(N)`) and a `hier_path` bound (`K.w`) are already
named in full by their own builders and equal to golden; the fix leaves them
alone (cases AN `an_clog2`, `an_cfg`; a first version that prefixed them broke
both, measured).  Site: src/TypeEmit.cpp, `anonChainCloneRefs569v` above
`anonMemberRefPrefix134`.

## Attack grid (46 new cases; pristine / implementer / verified)

Cases tests/probe/v11u569repro/cases/AT and AN (EQUAL or STRICT_NOTEQUAL on
the verified binary, with LAW files); CMP_NOTEQUAL residues under
tools/probe/v11u569repro/cases/AT.

| case | pristine | implementer | verified |
|---|---|---|---|
| AT anon_union_var, anon_var_array, ascending, child_overrides (three overrides), clog2, iface_port, localparam_chain, member_access, mixed_pkg_mod (a package typedef and a module typedef in one struct), nested_named, program_home, program_union, struct_in_union, tagged_union, task_arg (function argument and cast), two_dim_td, two_typedefs, union_in_struct, unpacked_union, unused_struct | not equal | EQUAL | EQUAL |
| AT controls enum_td, scalar, unpacked_arr_member | EQUAL | EQUAL (pristine bytes) | EQUAL |
| AT packed_arr_member (`t_t [1:0] a`, the law abstains) | STRICT_NOTEQUAL | same bytes | same |
| AN anon_nested_anon, anon_struct_in_union, an_deep, an_iface, an_override, an_shift, an_two_dims | CMP_NOTEQUAL | STRICT_NOTEQUAL fullname | EQUAL |
| AN an_cfg (`K.w-1`), an_clog2 | CMP_NOTEQUAL | STRICT_NOTEQUAL fullname | EQUAL |
| AN func_arg_anon (`struct packed {...} x, y;`) | CMP_NOTEQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL: golden names the shared anonymous struct after the LAST declarator (`work@dut.y.a`), ours after the first; the member refs differ the same way on pristine, not the law's object |
| AN an_union_in_struct | CMP_NOTEQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL: the anonymous union's inline member `logic [W-1:0] b` bound, golden `work@dut.s_t.u.b.W`, ours `s_t.u.W` on pristine too |
| AN an_unpacked | CMP_NOTEQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL endcol: the nested anonymous struct_typespec ends at `struct` in golden (3:26), ours 3:33, on pristine too |

Residues (CMP_NOTEQUAL on every binary; the law's object checked by dump):

| case | first differing object after the law | law's object |
|---|---|---|
| pkg_param, pkg_import (`[p::W-1:0]` module typedef) | the `p::W` operand: golden a constant 6 with a ref_typespec, ours a `ref_obj p::W`; the typedef's own range differs the same way on pristine | operation kept, as golden |
| class_home | the class's own typedef / struct (`work@dut::C::t_t::W`); the law abstains for a class | the module's half equal |
| uses (`localparam type`, struct parameter, net, cast, `$bits`) | the struct's alias prefix `s_t.a` (golden) against `work@dut.s_t.a` (pristine too), `$bits(s_t)` golden folds, ours a sys_func_call | clone and the parameter clone `work@dut.P.s_t.a.t_t.t_t.W` as golden |
| struct_port_child (`sub #(.T(s_t))`) | the type-parameter clone of the struct (golden `s_t.a.t_t.t_t.W` clone, ours none) and the module listing order | the def clone as golden |
| struct_var_and_param | variable vs net of `s_t x = INIT`, alias prefix (pristine too) | as golden |
| enum_member_and_td (`typedef enum t_t {...}`) | the enum's base range (sizes 8 vs 64; pristine too) | as golden |
| signed_bit (`bit signed [W-1:0]`) | outside the arm (`bit_typespec`); same bytes as pristine | abstains |
| gen_struct, gen_td_mod_struct | generate-block homes; same bytes as pristine | abstains |

## Full on/off scan

The verified binary with `R11U569_OFF=1` (probe, surelog, uhdm2rtlil,
sv-tests) against the same binary's full gate run: 42104 databases
(fence-filtered), 100 differ in bytes.

- 53 probe databases: the pass's own new cases (r11u569repro 21,
  v11u569repro 32 that the law moves); with the law off none of them is
  EQUAL (51 CMP_NOTEQUAL, `no_minus` and `ascending` STRICT_NOTEQUAL), so
  every one depends on the law.
- 18 other probe databases (r10v182repro v182_g_names, r11u174repro as/a07,
  r11u177verify S/s05, r11u200dec P/g02 g04 g05, r11u291repro AN/n08,
  r11u297repro NM/m05, r11u298repro NC/nc09, r11v105repro v04, v11u298repro
  VN/vn08, v11u307repro VD/vd05 vd18 vd25, VP/vp04, VR/vr02 vr04, v11u562repro
  VA/a15; 17 EQUAL and 1 NOT_EQUAL in both runs): run-to-run noise.  Each one
  rerun alone, three times on and three off, gives one md5; 15 have identical
  dumps, 3 (v182_g_names, g02, g05) differ only in the order or naming of
  objects in shared lists, which the comparators read equal.
- 6 uhdm2rtlil databases: bits_cfg_struct, typedef_bits_child_port_actual,
  typeparam_relay_member_range in both modes, the rows the implementer
  predicted.  Status unchanged (CMP_NOTEQUAL).  bits_cfg_struct and
  typeparam_relay_member_range get past the member clone to the later layers
  the implementer named; typedef_bits_child_port_actual keeps its first
  divergence (the `$bits` at 27:36), and the law's change there (the
  module typedef `res_addr_t` member clone keeps its operation) moves it
  toward golden: 499 differing dump lines against golden with the law off,
  411 with it on.
- 21 sv-tests databases: every status unchanged; 20 sampled, identical
  dumps once the work directory path written into `builtin.sv`'s location is
  normalised (a harness artifact: the two runs used different work
  directories).  `tnoc` (289 MB) was not sampled.
- 2 surelog databases: Tnoc, both modes (an exception row; a database over a
  gigabyte when dumped): not sampled.  Status unchanged.

No database that was EQUAL changed its verdict, and no sampled database
shows the law writing an object golden does not have.

## Gate (full sweep, all five stages, verified binary, exit 0)

- probe: regressions=0 conversions=1 changes=1 only-fresh=209
- surelog: regressions=0 conversions=4 changes=0
- uhdm2rtlil: regressions=0 conversions=0 changes=0
- downstream: regressions=0
- sv-tests: regressions=0 conversions=0 changes=0

Every mover belongs to pass 572, which the base carries but the committed
baselines do not hold yet: probe r11u425repro/cases/OB/ob02 to EQUAL,
v11u160repro/cases/CP/y06 changing its strict detail, Surelog
ComplexExprSize and ParamUnsignedLiteralSignext in both modes.  Pass 569
moves no existing row.  only-fresh 209 = pass 572's 144 + pass 569's 29
(implementer: all EQUAL) + 36 (verifier: 32 EQUAL; 4 STRICT_NOTEQUAL,
an_union_in_struct, an_unpacked, func_arg_anon, packed_arr_member, each
explained above).

## Switch-off identity

On all 78 sources of the two grids: `R11U569_OFF=1`, and
`R11U569_MODTDMEMBER_OFF=1 R11U569_UNIONSYMBOUND_OFF=1` together, give the
pristine binary's bytes (0 differing); `R11V569_ANONCHAIN_OFF=1` gives the
implementer's binary's bytes (0 differing).
