# Pass 882, verifier: the actual of a connection to a module no file defines

The adversarial verification of r11u882 (tools/probe/r11u882repro). Base:
7e26ef7dff (the pushed head, every pass up to 880); the implementer's patch
(written on a base without passes 879 and 880) moved onto it by the master
with `git apply -3`, no conflict marker. Direction in every diff: `<` golden =
Surelog v2.3, `>` ours. A cell is judged in both views (d = definition view,
e = `-elabuhdm`), uhdm-cmp then the strict comparator, and by object keys
(idlist23: kind, name, line:col, parent kind and name) against golden and the
base: a key whose count in ours is above both golden's and the base's is a
break whatever the verdict.

Grids (cells in the verifier's scratch; the ones that carry a clause or hold
a converted form are under `cases/`): the implementer's P, Q, R, V, W (477
cells) rerun on the moved binary; A (29 forms of the stub step, each as a
pair `s_` stub / `k_` the same source with `module sz` defined), B (50
forms of a variable read as an actual: type, initializer, connection,
actual form, child, direction, later writes, place of the declaration), C
and D (12 and 10 more: $unit, import, package-scoped, generate-block
variables, two parents, string and x initializers), E (18 more stub-step
forms: package and defparam bounds, typed localparam, 2-D and member
selects, replications with x, z, genvar bodies and counts, two parents),
F (7: bind instances, a named subroutine argument), G (6 more
replications: a string, a localparam and a parameter count, mixed x,
a signed negative literal, beside a select). 252 cells of mine, 729 in
all, 1458 views.

## Verdicts

| law | verdict | site | written twice? |
|---|---|---|---|
| stubActualKnownForm882 | ACCEPT WITH FIX (§ stubReplUnknownAbstain882v) | ModuleEmit.cpp `stubActualWrites866` (the gate: RangeSelect bound, Replication), `stubConnPorts307` (the writer step before `hcConcatFolds866`), `emitUnknownInsts858` (the untrusted-parameter visitor) | YES: the decision which bound and which replication fold is written in the known arm of `emitInstance` (the inline part-select bound block with § genConnPselBoundKeepsRef632, § genPselGenLocalAbstain632v, § pselConnArrPathName261, § pselConnNameNotFrozen155, `opBoundA155`, and the depth-0 ReplicationPassedToInstance fold) and a second time in the stub step, which calls the same leaves (`foldBareParamBound`, `hcBoundRecord809`, `foldBareParamBoundIn`, `replBinConst54`, `foldConnReplNested54`) under a gate of its own. Not merged: see item (a) |
| connVarInitActual882 | ACCEPT WITH FIX (§ connVarScopedRef882v, § connVarGenScopeAbstain882v, § connVarStrInit882v) | ModuleEmit.cpp `connVarInitActual882` (the writer: emitInstance's connection arm and the end of `stubActualExpr866`), `varInitActualRead882` (the stub's gate, in `stubActualWrites866`), `varValueKind882`, `namedConnActual882` | YES, inside the law: the gate decides from slang's initializer (a literal list), the writer from our variable's UHDM `Expr()` (a constant or not). Where they disagree the gate admits a stub the writer then writes as a reference golden lacks (a generate-block variable) or the gate refuses a form the writer folds (a string literal). The two now share one scoped-name predicate (`connVarScoped882v`); the rest stays two texts, named below |

## Item (a): the two callers of § stubActualKnownForm882

Every form as a pair of cells, the same source with and without the child's
definition, both views. G: golden's high connection of `u1.d` at the stub
against the known child (definition view, the stub's own port line and the
select's full name `u1.d.v` / `v` normalised). Then base>verified verdicts,
d / e, at the known child and at the stub (EQ strict equal, NE strict
difference, CF uhdm-cmp fails).

| form | G | known child | stub |
|---|---|---|---|
| P c01..c03, c06, c09, c11, c13..c20, c22, c27..c30, p01..p03 | same | EQ>EQ / EQ>EQ | EQ>EQ / EQ>EQ |
| P c04 `v[4-1]`, c05 `v[P+1]`, A a11 `v[P+1]` | same | CF>CF / NE:endcol | CF>CF / CF>CF (abstains: M3) |
| P c07 `v[P:0]`, c08 `v[P+:2]`, c10 `{2{1'b0}}`, c12 `{v[3:0],{4{1'b0}}}` | same | EQ>EQ | CF>EQ / CF>EQ |
| P c21 real variable with an initializer | same | NE:name>EQ | CF>EQ (law 2) |
| P c23 `fz(v)` | same | EQ>EQ | CF>CF (abstains: a hole) |
| P c26 `$clog2(Q)` | same | CF>CF | CF>CF |
| A a01 gen-if `v[P+1:0]`, a02 gen-for `v[i+1:i]`, a03 gen-for `v[P+1:0]`, a05 nested gen-if, a15 gen-for `v[P-:2]`, a20 gen-if `{2{1'b1}}`, a31 case-generate | same | EQ>EQ | CF>EQ (a02 NE:fullname>EQ) |
| A a07 named `v[P:0]`, a13 `v[L:0]` localparam, a14 `L = P+1`, a16 `{v[P:0],1'b0}`, a18 `~v[P:0]`, a19 `{3{2'b10}}`, a12 `{P{1'b1}}`, a25 `v[(P):0]`, a26 `v[L+:2]`, a28 `v[P+Q:P]`, a29 `{v2[1:0],{2{1'b1}},v[P:0]}`, a30 two folded ports, E e03 typed localparam, e13 `v[P-1:P-2]`, e14 `int signed P`, e17 `{2{1'b1}}` | same | EQ>EQ | CF>EQ |
| A a07 ORDERED `sz u1 (v[P:0], o)`, E e08 ordered `{2{2'b01}}` | differs (the stub's unnamed port: golden names the select `u1.v`) | EQ>EQ | a07 CF>CF (abstains: a hole, golden folds the bound), e08 CF>EQ |
| A a08 `{(P+1){1'b0}}`, a09 `{2{P}}`, a22 `v[$clog2(Q):0]`, a24 `v[P*2-1:P]`, E e01 `v[pk::W:0]`, e02 a defparam'd bound, e07 `{(i+1){1'b0}}`, e15 `{2{i[0]}}` | same | EQ>EQ | CF>CF (abstains: holes) |
| A a04 gen-if localparam bound, a27 gen-for localparam bound, a10 constant function, E e05 2-D select, e06 unpacked element, e11 member select, e16 `{v[3:0],{4{1'bz}}}`, e18 `{2{'x}}` | same | CF>CF (the known writer is not golden's) | CF>CF |
| E e10 `{2{1'bx}}` | same (binary constant `XX`) | CF>CF (the known fold refuses unknown bits: an operation) | implementer: CF>CF with the stub written as that operation (3 keys neither golden nor the base has); verified: abstains (§ stubReplUnknownAbstain882v) |
| G g01 `{2{"a"}}`, E e19 `{2{i}}` in a generate-for | same (`STRING:aa`; 128 bits) | CF>CF (the known fold: BIN, 64 bits) | implementer: CF>CF with the stub written with the known fold's value (a value golden does not write, no new key); verified: abstains (§ stubReplUnknownAbstain882v) |
| G g04 `{L{1'b1}}`, g05 `{P{2'b01}}`, g08 `{{2{1'b1}}, v[P:0]}` | same | EQ>EQ | CF>EQ |
| G g07 `{2{-2'sd1}}` | same | NE:fullname>NE:fullname | CF>NE:fullname (the known child's residue) |
| A a06 stub instance array | same | slang rejects the known child (a 3-bit actual to each 8-bit port) | CF>CF, moved toward golden (no new key) |

Golden's rule in one sentence: a stub's named actual is the known child's
actual (one reduced form; the stub differs only in its own port fields and
in the select's full name), so golden's two columns agree on every named
form; the ordered connection is the one boundary (the stub's port has no
name).

Verdict: TWO FUNCTIONS, one rule. Where the known child is golden's and
the stub abstains (c23, a07 ordered, a08, a09, a22, a24, e01, e02, e07,
e15) the stub step is narrower than golden: the abstentions the
implementer named for the count operation, the parameter body and the
function call are holes, not golden's boundaries (golden folds them at the
stub as at the known child), and the ordered part select is a hole too
(golden folds its bound). What stops the merge: the known arm's bound block
is inline in `emitInstance` (about 250 lines) and reads the instance's
state (`encA9`, `parentM`, `lazyA155`, `genvarConnFold`, `genConnPrefix`,
the 155 / 261 renaming of a frozen chain name, the 632v generate-local
exception, the 632v kept-reference sweep, `opBoundA155`), which a stub
(an `UninstantiatedDefSymbol` with its `HierarchicalInstanceSyntax`) does
not have; the stub step re-derives a subset (its generate rule renames a
bare reference only). One function `connPselBoundsFold(part_select,
enclosing body, parent module, scope kind, full name)` called by both is
the merge, for a merge pass, with byte identity on passes 155, 261, 629,
632, 809, 866, 873, 875, 878.

## Item (a): § connVarInitActual882

The variable's table (grids V of the implementer, B, C, D of mine; every
row a pair stub / known child, both views; golden's high connection read
on the dumps):

| axis | cells | golden at the port | base > verified, known / stub |
|---|---|---|---|
| int, integer, integer signed, int unsigned, shortint, longint, real with a literal | V k/s_n_*_lit, B b01, b02, b07 | the initializer's constant (the variable's own Expr object, parent the port) | NE:name>EQ / CF>EQ |
| byte, bit, bit[7:0], logic[7:0], reg, reg[7:0], string, enum, packed struct, time, realtime, shortreal | V *_byte_*, *_bit_*, *_logic8_*, *_reg_*, *_string_*, *_time_*, *_realtime_*, *_shortreal_*, B b03..b06, b72 | the reference | EQ>EQ (time CF>CF) / the stub written as the reference (realtime, shortreal, byte: CF>EQ) |
| initializer: sized 8'h5, 'h10, '1, '0, 'x, (3), 2.0 to int, 1 to real, 64-bit longint, "A" | B b10, b12, b16, b17, b18, b21, b22, C c04, c05, c12, D d07 | the constant | NE>EQ / CF>EQ (the string literal at the stub: abstained under the law alone: § connVarStrInit882v) |
| initializer: a parameter, a localparam, a real localparam | V *_param, B b14, b20, b70 | the parameter's constant, typespec reference named after the port | NE:fullname>EQ / CF>EQ |
| initializer: -3, -1.5, f(2), int'(3), another variable, an enum member, P + 1 | B b11, b19, b13, C c11, B b15, C c03, V *_expr | a constant (the folded value) | abstains at both (CF>CF, b15 NE>NE): residue of the variable writer (our Expr is an operation, a call or a reference) |
| connection: named | all above | the constant | |
| connection: ordered, `.*`, `.d` | V k_o_*, B b32, b30, b31, D d10 | the reference | EQ>EQ / ordered stub CF>CF (abstains: a hole, golden's stub is the reference) |
| actual: `(rv)` | B b40 | the constant | NE>EQ / CF>EQ |
| actual: `rv + 0`, `rv[0]`, `{rv}`, `8'(rv)`, `rv[7:0]` | B b41..b45, V sel_* | a constant (folded) | abstains (CF>CF): the law reads a whole bare name only |
| child: interface instance | B b53 | the constant | known NE>NE (the interface arm does not ask the writer: hole) / stub CF>EQ |
| child: instance array | B b54 | slang rejects the known child; stub CF>CF, moved toward golden, no new key | |
| port direction OUTPUT `.q(rv)` | B b50 | the CONSTANT on the output port's high connection | NE:name>EQ / CF>EQ |
| child port `input int d`, `input real d` | B b51, b52 | the constant | NE>EQ / CF>EQ |
| written later: `always @(b) rv = 5`, `initial rv = 4`, read by `assign` | V *_litw, B b55, b56, b57 | the initializer's constant all the same (golden's object at this site, not a value) | NE>EQ / CF>EQ |
| two instances, two ports, two parents, two parents with P overridden | V k_two_*, B b58, D d01, d02, E e12 | one constant (the variable's) per parent instance | NE>EQ / CF>EQ |
| declared after the instance, `static`, `var int`, `int rw = 2, rv = 3` | B b59, b63, b64, b65 | the constant | NE>EQ / CF>EQ |
| declared in $unit, read as `rv` | C c01 | the constant | NE>EQ / CF>EQ |
| package variable through `import pk::*`, read as `rv` | C c06, D d04 | the constant | NE>EQ / CF>EQ |
| package variable read as `pk::rv` | B b62, C c07, D d03 | THE REFERENCE `work@dut_top.pk::rv` | implementer: known EQ>CF (a constant golden lacks: a BREAK), stub CF>CF with the constant; verified: EQ>EQ / CF>EQ (§ connVarScopedRef882v) |
| $unit variable read as `$unit::rv` | D d09 | the constant | CF>CF / CF>CF, the constant now golden's at both |
| variable declared in a generate block, the instance in it | B b60, b61, C c08, D d05 | the constant | known NE>NE (our Expr is written after the instance: residue); implementer: stub CF>NE:depth with the stub written as a ref_obj golden lacks (a key neither golden nor the base has); verified: abstains (§ connVarGenScopeAbstain882v) |
| module variable, instance in a nested generate block | C c10, D d06, V gf_* | the constant | NE>EQ / CF>EQ |
| realtime / shortreal with a parameter initializer (pass 879 in the base) | V s_n_realtime_param, s_n_shortreal_param, B b68, b69, b71 | the reference | realtime: EQ / CF>EQ; shortreal: NE:fullname at both (the variable's own initializer: pass 875's abstention `shortreal`), P+1: CF>CF at both |

Golden's rule in one sentence: a named connection whose whole actual is the
simple or $unit-scoped name (not a package-scoped one) of an int, integer,
shortint, longint or real variable is that variable's initializer object
(its folded constant) whatever the port's direction and whatever writes
the variable later; any other kind, an ordered connection, a selected or
operated name, and a variable without an initializer stay the reference.

(3) The typespec reference: at a parameter initializer the constant's
ref_typespec is `work@dut_top.u1.d` (the port's full name), the actual the
parameter's int_typespec; strict equal field by field in V k/s_n_int_param,
B b14, b20, b70. (4) Re-parented: the constant's parent is the port
(the strict comparator with `--parent 1` reads V k_n_int_lit, k_two_int
(the last port's, both views), s_n_int_lit, B k_b50_out, k_b58_two_ports
STRICT_EQUAL; V k_n_int_param and V k/s_pkg_scoped read a parent
difference that the base has the same: the parameter's int_typespec and
the import_typespec, not objects of the law); the law mints no object (it
returns the variable's own Expr): the ref_typespec is renamed, not made. (5) On this base (pass 879 in it):
`realtime rv = P` is strict equal at both sites; `shortreal rv = P` keeps
NE:fullname at both (the variable writer's abstention of pass 875, not a
port's); `realtime rv = P + 1` CF at both.

## Fixes (each switched; with R11V882_OFF=1 the binary gives the implementer's bytes, 1458 views)

- § connVarScopedRef882v (R11V882_SCOPED_OFF): a package variable named
  `pk::rv` keeps the reference, in the gate and the writer (one
  predicate, `connVarScoped882v`). Pairs V k_pkg_scoped / k_pkg_import, s_pkg_scoped /
  s_pkg_import; the scope boundary s_unit_scoped / s_pkg_scoped.
- § connVarGenScopeAbstain882v (R11V882_GENVAR_OFF): the stub's gate
  abstains for a value variable declared in a generate block (the writer
  has no constant there; residues V s_gen_int, k_gen_int).
- § connVarStrInit882v (R11V882_STRLIT_OFF): the stub's gate admits a
  string literal initializer, which the writer folds at the known child
  (pair V s_str_init / s_int_none; k_str_init).
- § stubReplUnknownAbstain882v (R11V882_REPLX_OFF): the stub's gate does
  not admit a replication of a literal with an x or z bit (the known fold
  refuses it and writes the operation: 3 keys neither golden nor the base
  has; residues A s_repl_x, k_repl_x; against A s_repl_01), of a string
  literal (`{2{"a"}}`: golden `STRING:aa`, the known fold a BIN constant,
  a value golden does not write; A s_repl_str) or of a genvar (`{2{i}}` in
  a generate-for: golden 128 bits, the fold 64; A s_repl_genvar). The
  known child has the same three differences on the base: not this pass.

After the fixes, over the 729 cells and both views: 0 keys neither golden
nor the base has (the only no-line key left, an unparented constant in P
s_c07 / s_c08 / s_c12, is the base's own real-variable constant: 0 with
the line); 0 cells right on the base and wrong after.

## Switch-off identity (the cell runner's command line, byte comparison, 729 cells x 2 views, verified binary)

| switches | against | views identical |
|---|---|---|
| R11U882_OFF=1 | the base (pristine.bin) | 1458 / 1458 |
| R11U882_STUBFORM_OFF=1 R11U882_VARINIT_OFF=1 | the base | 1458 / 1458 |
| R11V882_OFF=1 | the implementer's (rebased.bin) | 1458 / 1458 |
| R11V882_SCOPED_OFF, _GENVAR_OFF, _STRLIT_OFF, _REPLX_OFF all set | the implementer's | 1458 / 1458 |

## Item (d): the merge with passes 879 and 880

The prep log: clean `git apply -3`. No hunk of this pass stands in a function
pass 879 or 880 changed: 879's ModuleEmit hunks are the forward declarations
(line 31), the real-parameter variable initializer in emitInstance
(`drainRealVarInit875`'s arm, about 5000 lines before this pass's
connection-arm hunk) and emitContAssigns; 880's are `implicitNetFirstRef880`,
emitModuleDef, `portArrTsStart880` and its three callers. They meet in
meaning: pass 879's variable initializer is the constant § connVarInitActual882
returns (V k/s_n_real_param, B b20, b70 strict equal on this base). The
implementer's 477 cells on the moved binary read as on its final binary
except 12 Q lines where the BASE moved (pass 879): Q k_bin_narrow,
k_int_narrow, k_str_lit, ok_bin_narrow, ok_int_narrow, o_str_lit, s_str_lit
are strict equal on the base now (the stub cells s_bin_narrow,
s_int_narrow, s_sized_narrow still abstain by § stubParamConstTrusted866v:
the known child is golden's there now, so that guard is narrower than
golden on this base, for pass 881's ground). The string form of the Unisim
shape (Q k_str_narrow, s_str_narrow) is still not golden's at the known
child.

Neighbours: every case under tools/probe of passes 54, 181, 188, 204, 307,
402, 449, 675, 738, 751, 752, 809, 842, 843, 858, 865, 866, 873, 875, 877,
878, 879, 880 and 882 (implementer's and verifier's directories), plus
every case under tools/probe whose source connects by name an int,
integer, shortint, longint or real variable declared with an initializer
(a grep of both probe trees: 849 case directories, 316 of them under
tools/probe in 97 pass directories, pass 204's among them; the 533 under
tests/probe are in the gate): 2063 directories under tools/probe, both views,
the base against the verified binary, byte for byte: 4126 runs, 0 crashes,
92 runs where both binaries reject the source alike (slang), 48 runs moved
(24 directories). Through the cell runner against golden: 22 of them move
to strict EQUAL in both views (r11u556 UA/ua15_portname, r11u858 R/q05,
r11u866 A/a01, a02, a06, a08, r11u878 L/l02, l03, l04, v11u837 CR/port_aff,
port_none, v11u858 V/n_int_init, v11u866 A/s_two_inst_abst, v11u878 CN/c07,
c08, c10, c12, c21, CO/c07, c08, c10, c12: the forms this pass writes), the
two others are the implementer's residues (V s_n_realtime_expr,
s_n_shortreal_param), nearer golden, no new key. The cases under
tests/probe are the gate's probe stage (below).

## Item (b): the 22 lines left, on this base

Key distance (golden keys our database lacks / our keys golden lacks, the
key listing of idlist, both modes alike) on control/base880 and on this
gate (the verified binary). The lines of the brief's list that this gate
converts are RFADC.v (d, t: CMP_EQUAL, 11 strict keys left, first
`integer_typespec 40:13`), sparc_exu_shft.v (d, t: 0 / 0) and
t_param_first_a.v (d: 0 / 0).

| row | base880 | verified | first key left | mechanism |
|---|---|---|---|---|
| ISERDESE3 | 39 / 0 | 39 / 0 | constant 258:18 ^port DATA_WIDTH | a stub port's constant from a parameter the stub does not trust (the stub abstains, M4) |
| TX_BITSLICE | 111 / 0 | 111 / 0 | constant 481:18 ^port DATA_WIDTH | the same |
| TX_BITSLICE_TRI | 59 / 0 | 59 / 0 | constant 326:18 ^port DATA_WIDTH | the same |
| RX_BITSLICE | 119 / 0 | 119 / 0 | constant 503:15 ^port CASCADE | the same |
| RXTX_BITSLICE | 163 / 0 | 163 / 0 | constant 717:19 ^port DDR_DIS_DQS | the same |
| BITSLICE_CONTROL | 201 / 0 | 201 / 0 | constant 748:27 ^port CONTROL_DLY_TEST_EN | the same |
| HSDAC | 123 / 0 | 123 / 0 | constant 324:16 ^port SIM_DEVICE | the same (a string parameter) |
| HSADC | 131 / 12 | 131 / 12 | constant 198:22 ^port VIN0_N | the same, plus 12 keys of the base's own |
| ILKN | 499 / 0 | 499 / 0 | constant 1355:14 ^port BYPASS | the same |
| CMAC | 899 / 0 | 899 / 0 | constant 2187:30 ^port CTL_PTP_TRANSPCLK_MODE | the same |
| CMACE4 | 1035 / 0 | 1035 / 0 | constant 1958:19 ^port CTL_CSSD_EN | the same |
| GTHE4_COMMON | 479 / 0 | 479 / 0 | constant 1000:21 ^port SDM0INITSEED0_1 | the same |
| GTYE4_COMMON | 511 / 0 | 511 / 0 | constant 1000:15 ^port BIAS_CFG3 | the same |
| GTHE3_COMMON | 3 / 0 | 3 / 0 | constant 768:0 (unparented) | a parameter override's constant (param_assign), not a port actual |
| GTHE3_CHANNEL | 1783 / 0 | 1783 / 0 | constant 3733:0 (unparented) | the same, then stub-port constants |
| GTYE3_CHANNEL | 1974 / 0 | 1974 / 0 | constant 4057:0 (unparented) | the same |
| PCIE_3_1 | 2563 / 0 | 2563 / 0 | constant 8098:0 (unparented) | the same |
| PCIE40E4 | 2473 / 0 | 2473 / 0 | constant 12278:0 (unparented) | the same |
| PCIE4CE4 | 2625 / 0 | 2625 / 0 | constant 13228:0 (unparented) | the same |
| sctag_snpdp | 44 / 0 | 44 / 0 | bit_select instr0 103:14 ^port q | a bit select actual golden writes (another site) |
| efc_lib | 22 / 5 | 22 / 5 | constant 48:23 ^operation | an operand's constant (another site) |
| t_mod_interface_array1 (d) | 25 / 24 | 25 / 24 | constant 0:0 (unparented) | an interface-array port (another site) |

Pass 879 is in base880: the lines it moved (ISERDESE3 41/1 to 39/0 and the
bitslice family) stand as base880 gives them, and this pass moves none of
the 22 (the stub step abstains on a parameter the stub cannot trust; its
parameter-trust gate is § stubParamConstTrusted866v's, narrower than
golden since pass 879, and widening it is its own pass).

## Gate

PREDICTION: probe: this pass's fresh cases (38 of the implementer, 113 of
mine, all strict EQUAL) and one conversion, r11u204verify V191/rp2
(a real variable read as a named actual); surelog: five lines, RFADC.v
(d, t), sparc_exu_shft.v (d, t), t_param_first_a.v (d); uhdm2rtlil: none;
sv-tests: none.

Measured (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`,
the verified binary, exit status 0):

- evidence cells: runs=149081 deaths=4 exit5=4 exit4=280: the 4 deaths are
  the two cells of results/known_deaths.txt in both views (slang's
  TaggedPattern::evalImpl), 0 the base does not have;
- probe: regressions=0 conversions=1 changes=0 only-fresh=151
  only-committed=0 (r11u204verify V191/rp2 STRICT_NOTEQUAL to EQUAL; the
  151 fresh cases EQUAL);
- surelog: regressions=0 conversions=5 changes=0 (RFADC.v d and t,
  sparc_exu_shft.v d and t, t_param_first_a.v d: CMP_NOTEQUAL to
  CMP_EQUAL);
- uhdm2rtlil: regressions=0 conversions=0 changes=0;
- sv-tests: regressions=0 conversions=0 changes=0.

The movers are the prediction, line for line.

## Content scan against control/base880

`scripts/content_scan.sh` with two jobs: 77449 STRICT_EQUAL, 2
RAW_STRICT_EQUAL (tnoc and the probe case t07_nested_struct_dag16, the
known raw-walk rows: bytes only), 151
ONLY_SWEEP (this pass's fresh probe cases), 6 NOT_EQUAL: rp2 and the five
surelog lines above, each a conversion. No open row's content moved.

## Residues

- holes of the stub step (golden folds, the stub abstains, the known child
  is golden's): a function call, a replication whose count is an
  operation or whose body is a parameter, a `$clog2` or a nested
  operation bound, a package-parameter bound, a defparam'd bound, a genvar
  count or body, an ORDERED part select (cases/A s_a07_o_part, s_a08_repl_cop,
  s_a09_repl_par, s_a22_part_sys, s_a24_part_mul, E s_e01_pkg_bound,
  s_e02_defparam, s_e15_gf_repl_genvar);
- both sites not golden's: an index that is an operation (M3), a
  generate-block localparam bound (A s_a04_gi_loc), a replication of x or z
  literals (A s_repl_x, k_repl_x, E s_e16_cat_repl_z);
- § connVarInitActual882: an initializer the variable writer does not fold
  (B k_b11_neg, s_b11_neg, k_b13_func), an operated actual (B k_b41_plus0),
  the known interface child (B k_b53_ifc), the ordered stub (D s_d10_o_int),
  a generate-block variable (V s_gen_int, k_gen_int), a BIND instance
  (F k_f01_bind: golden the constant where the law abstains; a trial
  extension to bind instances broke F k_f06_bind_two, a bind into a module
  instantiated twice, where golden keeps the reference: the boundary is not
  measured, the law keeps the implementer's bind abstention), the `$unit::rv` cells
  (V s_unit_scoped, k_unit_scoped: the actual is golden's, another field
  is not), shortreal with a parameter (B s_b69_shortreal_p, k_b69_shortreal_p).

## Surelog bugs

None confirmed. Golden's constant on an OUTPUT port's high connection
(B b50) and a variable's initializer read where a procedural block writes
the variable (b55, b56) are what Surelog writes at this site (reproduced);
as a value they are not the variable's value at any time after
initialisation, but the LRM defines no object model for a port's high
connection: not a bug record.

## Landing check (master, land-change 1a)

The verified patch applied on the pushed head (the verifier's base)
without a conflict, and src/ModuleEmit.cpp in the landing tree is the
verifier's file byte for byte. The base binary of this check is the
landing build of pass 880, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the verified patch was read: selects whose index or bounds read
parameters, named and ordered, with an index that is an operation
(z01); operations, concatenations and replications as actuals (z02);
variables with initializers, reals and strings as actuals (z03);
generate blocks and instance arrays of an undefined module beside a
defined one (z04). z01 writes the same bytes before and after in both
views (it holds an ordered part select and an index that is an
operation: the law's named abstentions). z02 moves to golden: 60 keys
only golden has before, none after, STRICT_EQUAL in the elaborated
view (the dump lines outside golden go from 373 to 4 in the definition
view). z03 is STRICT_EQUAL on the patched binary in both views (48
keys only golden has and 3 only ours has before). z04 moves toward
golden and stays open (keys only golden has 27 to 16 and 36 to 16, the
5 keys only ours has are the base's). No cell holds a key that neither
golden nor the base has.

Deaths: the patched binary was run on every source of the pass's four
directories (193 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 344 and 346 a
view): every one writes the same bytes before and after in each view
(two of the elaborated view, `v11u771repro/landing/z02` and
`v11u793repro/landing/z03`, were compared by hand: Surelog passed the
cell runner's time limit on them in this run).
`v11u844repro/landing/z04` has no database on either binary.

Own cells (189 a view): the 151 gated cases (38 of the implementer,
113 of the verifier) are STRICT_EQUAL after in both views (8 before).
Of the 38 evidence cells one is STRICT_EQUAL in each view, before and
after; the others are the residues the two READMEs name. By object keys 294 cell
views are nearer golden and 84 the same; none is further, and no cell
view holds a reached object above golden's and the base's count.

### The landing gate

The landing binary, all five stages, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=151 only-committed=0
    evidence    runs=149089 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=5 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The rows are the ones the verifier's gate read: Unisim RFADC.v and UtdSV
sparc_exu_shft.v in both modes, Verilator t_param_first_a.v in the
default mode, the earlier probe case r11u204verify V191/rp2 and the 151
fresh probe cases (38 of the implementer, 113 of the verifier), all
EQUAL. Content scan against the control sweep of the head: the 157
moved databases are the 157 the verifier's scan names (the 151 cases
and the six conversions), and none else.
