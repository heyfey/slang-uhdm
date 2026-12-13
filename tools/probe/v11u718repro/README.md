# Pass 718, verifier (v11u718repro)

Verifier of r11u718repro. Base 428a4b48b (Surelog and UHDM v1.96, slang
v12.2, uhdm2rtlil v0.71.4). Direction everywhere: LHS, `<`, golden =
Surelog; RHS, `>` = ours. Cells are judged by verdict, by the object lists
(kind, name, line, parent kind: golden / base / patched) and by the
order-free distance (the multiset of dump lines, `id:N` normalised,
indentation stripped), in both modes (default and `-elabuhdm` /
`--elabuhdm`).

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § foldBindsLocalTdClone718 | `R11U718_FOLDLOCALTD_OFF` | ACCEPT-WITH-FIX (§ foldReadTsAbstain718v) |
| § binNameFollows718 | `R11U718_BINNAME_OFF` | ACCEPT |
| § foldReadTsAbstain718v (verifier fix) | `R11V718_READTS_OFF` | new, in src/TaskFuncEmit.cpp |

uhdm2rtlil `const_func_case_chain` still converts in both modes on the
verified binary (the gate below).

## What broke: the clone where Surelog's setRange retypes the value

The master's held-out cell n04 (copied as cases/R/r12) read FURTHER from
golden on the implementer's binary: order-free distance 77 -> 176
(default) and 100 -> 205 (elaborated), five keys above golden's and the
base's count, among them six `logic_typespec 'w_t' ^ref_typespec` clones
golden does not have. Golden binds there an UNNAMED, unlocated
`logic_typespec` with the bare range `[7:0]` (UINT bounds, no parents):
the typespec Surelog's `CompileHelper::setRange` writes over a parameter's
value constant when the parameter's name is resolved by the elaborator
(the base models it as readFold9 in src/ParamEmit.cpp:
`paramNameIsRead || paramCaFoldRead`, and writes the bare typespec itself
for a parameter that is not of a NAMED typedef). Each shape alone, one
cell each (golden bind of the folded parameter; base; implementer):

| cell | read of `BASE` | golden | base | implementer |
|---|---|---|---|---|
| R r01 | `logic [BASE[1:0]:0] t;` | bare | `pg::w_t` | clone (wrong) |
| R r02 | `logic [BASE:0] t;` | clone `w_t` | `pg::w_t` | clone |
| R r03 | `if (BASE[1])` generate-if | bare | `pg::w_t` | clone (wrong) |
| R r04 | `if (BASE == 3)` generate-if | clone | `pg::w_t` | clone, STRICT_EQUAL |
| R r05 | `for (genvar j = 0; j < BASE[1:0]; j++)` | bare | `pg::w_t` | clone (wrong) |
| R r06 | `logic [7:0] arr [BASE[1:0]];` | bare | `pg::w_t` | clone (wrong) |
| R r07 | `case (BASE[1:0])` generate | bare | `pg::w_t` | clone (wrong) |
| R r08 | `if (1) begin : g assign o = {7'b0, BASE[1]}; end` | bare | `pg::w_t` | clone (wrong) |
| R r09 | `assign o = {6'b0, i[BASE[1:0]:0]};` | clone | `pg::w_t` | clone, STRICT_EQUAL |
| R r13 | `always_comb o = BASE[1:0];` | clone | `pg::w_t` | clone, STRICT_EQUAL |
| R r11 | r01 with an UNTYPED `localparam BASE` | clone | `pg::w_t` | clone |
| R r10, r14 | a select in another parameter's initializer (`localparam int Q = BASE[1:0]`) | clone | `pg::w_t` | clone |
| R r12 | the master's n04 (all of the above in a generate-for, child relays) | bare at BASE and at each `g[k].M` | `pg::w_t` | six clones (wrong) |

What differs from the implementer's grid: its generate-for (g09) and
generate-if (g16) cells never READ the folded parameter in an
elaboration-time position (a range bound, a dimension, a generate
condition, a loop bound, a case-generate, a generate-scope assign).

### § foldReadTsAbstain718v (R11V718_READTS_OFF)

The clone law records no bind of a TYPED vector module parameter that
readFold9 reads; the base's bytes stay there. Pairs: r01 / r02 (a select
in a range bound against the whole name: golden bare / clone); r03 / r04
(a select in a generate-if condition against a comparison of the whole
name); r01 / r11 (typed against untyped: golden bare / clone, the clone
law keeps the untyped fold). Abstentions:

- the bare typespec golden binds is not written for a parameter of a
  NAMED typedef (the base's setRange gate abstains there; a law of its
  own): r01, r03, r05 to r08, r12 keep the base's bytes (CMP_FAIL both);
- narrower than golden, a gap: a select in another parameter's
  initializer (r10, r14) is a read for readFold9 but not for golden
  (golden keeps the clone; the base's own read over-fires there too: in
  the same cell with a `logic [7:0]` parameter the base writes bare where
  golden keeps the local's copy). Those cells keep the base's bytes.

On the verified binary n04 (r12) reads 77 -> 65 (default) and 100 -> 88
(elaborated), golden's objects missing 16 -> 16, objects beyond golden
2 -> 2 (5 -> 5 elaborated), no key above golden's and the base's count.
The master's other cells: n01 258 -> 162, n02 268 -> 74 (both STRICT_EQUAL
both modes), n03 the base's bytes, unchanged by the fix.

## Master's items

1. n04: above. The six clones were the three generate iterations' `M`
   (each read by `if (M[1])`), BASE (read in a range bound and a
   part-select bound) and their listings; golden binds the bare setRange
   typespec at each. The children's overrides `.M(M)` / `.M(BASE)` take
   golden's BIN form (§ binNameFollows718) and golden's `pg::w_t`
   (unchanged).
2. n03 binds no folded parameter the law could touch: `A` and `B` are
   read whole by `assign a = A` (setRange, bare in golden and base), `C`
   (struct) golden `pa::s_t` / base an `int_typespec` (a base gap of
   another law), `D` (enum) equal. Own cells, the parameter unread:
   - alias local (`typedef v_t w_t`, G2 k21 whole write, k22 select
     write, k23 a `v_t` parameter): golden binds a `w_t` copy whose alias
     is a `v_t` copy; the law abstains (its alias test reads the package
     typedef `pa::w_t`, whose alias is `v_t`), base and ours `pa::w_t`.
     A GAP, not a break (k21 to k23 keep the base's bytes);
   - an alias PARAMETER over a `v_t` local (k08): golden `v_t` clone,
     ours alike, STRICT_EQUAL;
   - struct local (k24): STRICT_EQUAL on both binaries; enum local
     (k25): the base's bytes, four lines elsewhere;
   - two localparams from one function plus the same fold in a second
     module (k07): STRICT_EQUAL both modes.
3. n01, n02 convert. The key that falls below golden (`ref_typespec
   ^constant`, n01 13/13/11, n02 22/26/20) and every H-cell's `go_n =
   go_p + 1` are golden's parentless evaluator constant (`constant`
   with no vpiParent) and its `ref_typespec` and typespec copy, printed
   only in golden's `weaklyReferenced` tail (h01: the constant 14:30,
   `BIN:0111`, whose reference points at the function's `logic [3:0]`
   3:15); every reached object of golden is in ours (STRICT_EQUAL, which
   compares value, size, decompile and the bound typespec at every
   listing, both modes). n02's four instances, the third overridden by a
   literal and the last by another fold, each read golden's own value.
4. Value forms of § binNameFollows718 (H2, the child parameter's type
   varied, the source `logic [3:0] X` from select writes): `logic [3:0]`
   m00, `bit [3:0]` m02, `integer` m03, `logic signed [3:0]` m04, a
   typedef m05, a packed struct m06 (golden's third `pk::s_t` copy and
   its members sit in the weakly referenced tail, so `go` rises 7 -> 19
   while the cell reads STRICT_EQUAL), relays in a generate-for m12, two
   folds and a literal into three instances m13: all STRICT_EQUAL both
   modes, golden `4'b0111` BIN of size 4 at each. `int` m01: golden BIN
   size 4 too, ours alike, the cell CMP_FAIL elsewhere (a `vpiSigned`),
   closer 47 -> 38. Wider than 64 bits (m07) and x bits (m08): the
   paramFoldSelBin575 rewrite abstains, the base's bytes. `pk::X` of a
   package parameter folded in the package (m09): the child takes
   golden's BIN, the package listing itself stays UINT (a 575 gap), 50 ->
   10. `.P(g[0].M)`: slang rejects the hierarchical reference (out of
   scope). A defparam naming `X`: Surelog rejects it (`ERR:EL0514`), out
   of scope. No Surelog value against the LRM was found.
5. Tnoc (both modes, the implementer's gate against the control): every
   moved place is a `u_router.ACTIVE_PORTS` override in `tnoc_fabric`
   (five routers read: UINT 21/23/22/29/31 -> BIN `5'b10101` etc.). At
   each, golden's `param_assign` Rhs constant is `vpiDecompile 5'b10101`,
   `vpiSize 5`, `BIN:10101`, `vpiConstType 3`, its reference
   `work@tnoc.u_fabric.g_y[0].g_x[0].u_router` bound to the `bit_typespec`
   5:15, span 5:67-5:75, parent the param_assign: ours after the pass
   alike, field by field. Before: `UINT:21`, decompile `21`, const type 9.
   Toward golden; no other place moved.
6. The late step, counted by `logic_typespec 'v_t'` keys (golden / base /
   ours): two instances k11 22/10/20, three with an override k12
   27/10/25, an untaken generate arm k13 17/10/15 (one clone, the taken
   instance's), a generate-for of three k14 27/10/25: one clone pair per
   elaborated parameter, as golden; the two short of golden per cell are
   golden's tail objects (STRICT_EQUAL both modes). A parameter shared by
   `assign o = X` (pass 710's sharing, setRange bare): the base's bytes,
   STRICT_EQUAL (c05, not kept: the law does not fire).
7. Every case of passes 515, 519, 575, 691 and 710 (867 cells, tests/ and
   tools/, both modes): no cell further from golden. Movers: tools
   r11u710repro OV v01 and v04 convert (CMP_FAIL -> STRICT_EQUAL, both
   modes); v11u710repro landing t04 closer (596 / 640 diff lines; three
   surplus objects gone; `go` +1 is the tail `ref_typespec ^constant`).
   v11u519repro TS u02: slang rejects it on both binaries.
8. The B pairs rerun (both binaries, both modes): golden's bind differs
   across every pair (g01 `v_t` clone with alias / g15 the local's
   `logic [3:0]` 4:15 / g04 an alias-less `v_t` / g03 no parameter / g06
   `pq::v_t`; h01 BIN / h02 UINT / h10 `UINT:7`; h21 BIN / h29 `UINT:7`).
   g01 / g06 move the typedef to a second package, the one property.
9. Switch-off identity, `cmp` of the databases: with `R11U718_OFF=1
   R11V718_OFF=1` the verified binary writes the base binary's bytes on
   every pass case (the implementer's and mine, the master's four; 119
   cells) and on the 867 cells of item 7, both modes; with
   `R11U718_FOLDLOCALTD_OFF=1 R11U718_BINNAME_OFF=1` alone, the base's
   bytes too (the fix gates only the clone law's records); with
   `R11V718_READTS_OFF=1` alone, the implementer's binary's bytes. Suite
   rows: 259 corpus files hold a parameter set from a package function
   call (Surelog, uhdm2rtlil, sv-tests, through scripts/fence.py); the
   rows whose database the verified binary moves are the content scan's
   (below), and those are checked with the switches set. Every run exits
   0 on legal sources.

## Grid axes and what every cell shares

Where the folded parameter stands (module, generate-for, generate-if
arm, an instance of two and three, an untaken arm), how it is read
(unread, range bound, dimension, generate-if / for / case, module and
generate-scope assign, procedural, another parameter's initializer, an
index), its declaration (typed by the typedef, by an alias, by `logic
[7:0]`, untyped), the local's type (typedef, alias, struct, enum, plain
vector), the write form (whole, select, loop of selects), the child's
type for the BIN relay (logic, bit, int, integer, signed, typedef,
struct, wider than 64, x bits) and the name's place (override, own
initializer, generate relay, package parameter). Shared by every cell:
one package, the function automatic, one file.

## Prediction of the gate's movers (written before the gate)

probe: only-fresh = the implementer's 41 cases and my 25, no conversion,
no regression. surelog: none. uhdm2rtlil: `const_func_case_chain`
CMP_NOTEQUAL -> CMP_EQUAL in both modes. svtests: none. Content scan:
const_func_case_chain (both modes), Tnoc (both modes, toward golden), the
pass's new cases.

## Gate and content scan

Stages probe, surelog, uhdm2rtlil and svtests on the frozen verified
binary, exit status 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=66 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    CONVERSION const_func_case_chain default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION const_func_case_chain testflags CMP_NOTEQUAL -> CMP_EQUAL
    svtests     regressions=0 conversions=0 changes=0

The movers are the prediction. Content scan against the base's control
sweep: 71 pairs moved, 66 of them the pass's new probe cases
(ONLY_SWEEP). The other five:

| row | moved place | against golden |
|---|---|---|
| uhdm2rtlil const_func_case_chain, both modes | the conversion | equal |
| Surelog Tnoc, both modes | the `u_router.ACTIVE_PORTS` overrides in `tnoc_fabric` (bytes identical to the implementer's gate) | 7 of the 8 overrides read now carry golden's `BIN` constant field by field (decompile `5'b...`, size 5, const type 3, reference bound to the `bit_typespec` 5:15); `g_y[2].g_x[1]` keeps the base's `UINT:27` (golden `5'b11011`): toward golden, one override left |
| sv-tests generated tnoc | the same `ACTIVE_PORTS` override constants (the strict comparator's first difference control against ours) | as the Surelog row: 7 of the 8 overrides read now equal golden's field by field, `g_y[2].g_x[1]` keeps the base's `UINT:27`; the row's first divergence from golden is earlier and unchanged (`tnoc_pkg` `get_byte_size_width`) |

`probe/r11u123canon__arms__t07_nested_struct_dag16` reads
RAW_STRICT_EQUAL in the implementer's scan too (STRICT_EQUAL under the
canonical comparison): not a content move of this pass.

## Cases

tests/probe/v11u718repro/cases: R r04 r09 r13 (§ foldReadTsAbstain718v),
G2 k01 to k08, k11 to k14, k31 (§ foldBindsLocalTdClone718), H2 m00,
m02 to m06, m12, m13, m31 (§ binNameFollows718): all STRICT_EQUAL both
modes. Residues under tools/probe/v11u718repro/cases (R r01 r02 r03 r05
to r08 r10 to r12 r14; G2 k21 to k25, k32; H2 m01, m07 to m09).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 714 to 716 (the
state header merged with both sides kept), built in the main tree.
Four held-out cells written before verification
(`landing/<cell>/dut.sv`) and the six cases of the three B pairs,
both modes, the base being the head's binary: every run exits 0,
no slang error, no Surelog error, no new object key, no key above
golden's and the base's count, no cell further from golden.

| cell | default: order-free distance, base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| n01 nested typed locals, a relay, an override | 258 to 162 (38 to 26; 6 to 0), CMP_FAIL to STRICT_EQUAL | 258 to 162 (38 to 26; 6 to 0), CMP_FAIL to STRICT_EQUAL |
| n02 a name chain, four instances of which the last differs | 268 to 74 (10 to 12; 34 to 0), CMP_FAIL to STRICT_EQUAL | 268 to 74 (10 to 12; 34 to 0), CMP_FAIL to STRICT_EQUAL |
| n03 alias, struct and enum locals, two modules | 462 to 462: the base's bytes | 465 to 465: the base's bytes |
| n04 a fold in a generate-for, relayed and read as a range bound | 77 to 65 (16 to 16; 2 to 2) | 100 to 88 (16 to 16; 5 to 5) |

n04 was further from golden on the implementer's binary (77 to
176, six clones golden does not have); with
§ foldReadTsAbstain718v it is nearer than the base. One key reads
below the base in n01, n02 and the first case of
§ binNameFollows718's pair: `ref_typespec` under a constant
(golden 13, base 13, landing 11; 22, 26, 20; 6, 6, 5), and
golden's objects missing rise by two in n02 and by one in the
pair case: they are golden's parentless evaluator constant with
its reference and typespec copy in the `weaklyReferenced` tail,
which the base's surplus copy of the assignment's constant used
to match by key (item 3 above); every reached object is equal
(STRICT_EQUAL).

The B pairs read as the clause tables say: the first cases of
§ foldBindsLocalTdClone718 and § binNameFollows718 convert in both
modes (CMP_FAIL to STRICT_EQUAL), their second cases keep the
base's bytes; of the verifier's pair the read side keeps the
base's bytes and the unread side moves nearer.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil const_func_case_chain converts (default
and testflags); 66 new probe cases, all EQUAL; Surelog, the
downstream stage and sv-tests: no mover. Content scan against the
sweep of the previous head: the row's two databases, the new
cases, and three databases of open rows that move by the override
constants of item 5 and stay not equal (Surelog Tnoc in both
modes, the sv-tests tnoc row).
