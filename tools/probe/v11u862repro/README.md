# Pass 862, verifier (v11u862repro)

Direction in every diff: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.
Base: the pushed head 830417dbdc (every pass up to 857); base binary the build of
exactly its sources (`pristine.bin`).  The implementer's patch (r11u862) moved onto
it without a conflict marker; its build has the implementer's md5 (the exporter
sources were the same).  Every run of ours takes the gate's accept options
(`SLANG_ACCEPT`).  Every cell was run in both views (Surelog `-parse` and
`-parse -elabuhdm`; ours without and with `--elabuhdm`), with five databases per
cell: golden, base, verified, verified with every switch of the pass set
(`R11U862_OFF`, `R11V862_OFF`) and verified with only the verifier's switches set
(`R11V862_OFF`); the exit status of ours (five runs) and of `uhdm-dump` checked on
every cell; object keys (`idlist23`: kind, name, line:col, parent kind and name,
as a multiset) of golden, base and verified compared per cell.

## Verdict

| law | verdict |
|---|---|
| § mergedAnsiPortOwnNet862 | ACCEPT-WITH-FIX: two gaps closed (the deferred definition-port road, § mergedAnsiPortDefPendingTs862v), one break fixed by an abstention (§ mergedAnsiNetHeadTypeName862v), six clause pairs replaced by minimal pairs |
| § varKeywordVarUnsigned862 | ACCEPT-WITH-FIX: two gaps closed (unpacked and dynamic arrays § varKwArrayVarUnsigned862v; a split port's body variable § varKwSplitPortUnsigned862v), five clause pairs replaced by minimal pairs |
| § ifaceWildcardConnRefSpan862 | ACCEPT: two clause pairs replaced by minimal pairs |

## Reproduction

- The implementer's 41 cases under tests/probe/r11u862repro: STRICT_EQUAL in both
  views on the merged binary (82 of 82 databases); the 63 cells under
  tools/probe/r11u862repro read as the implementer's README says (w05: Surelog
  rejects `. *`, not evidence; f50 exits 4 on base and patched alike, the residue
  of pass 861).
- Switch-off identity on the implementer's cells: with every switch of the pass
  set, the base's bytes on 206 of 206 databases; on the verified binary the same
  (206 of 206), and with only `R11V862_OFF` set the implementer's binary's bytes.
- Objects neither golden nor the base has: 0 on the implementer's cells.
- Neighbouring laws' cases, verified binary against base, byte for byte, both
  views: 1421 cases of tests/probe r11u130, r11u139netbind, r11u180, r11u191dec,
  r11u235, r11u237, r11u251, v11u251, r11u313, v11u313, r11u412, v11u412, r11u476,
  v11u476, r11u662, v11u662, r11u664, r11u854, v11u854, r11u856, v11u856, r11u857,
  v11u857, r11u90, r11u92, r11u93, v11u93: 1418 identical in both views; the three
  that move are r11u251 BP/b08_wildcard, r11u313 GQ/q01_wildcard_conn, v11u476
  VI/vi14 (STRICT_NOTEQUAL endcol -> STRICT_EQUAL in both views, keys unchanged:
  the `.*` high conn's end column, nothing else, nothing past golden).

## (a) Is a rule written twice

Golden's table (cases T/t1 ANSI declared again, T/t2 non-ANSI split, T/t3 non-ANSI
complete, T/t4 ANSI alone; the same module `a`, `q` with `= 4'd1`, `y` with a
written `assign y = a;`; `def` = the definition listing, `elab` = the elaborated
instance):

| object asked | ANSI declared again | non-ANSI split | non-ANSI complete | ANSI alone |
|---|---|---|---|---|
| signals listed | two per port: the header's (at the port name) then the body's | one (at the body declaration) | one (at the port declaration) | one |
| reference in an expression (def, elab) | the header's | the one | the one | the one |
| port low conn, def | the body's | the one | the one | the one |
| port low conn, elab | the header's | the one | the one | the one |
| declaration assignment Lhs (`q = 4'd1`) | def: the body's; elab: the body's under its own cont_assign and the header's in the module's | the one | the one (initial process) | the one (initial process) |
| written `assign` Lhs | the header's | the one | the one | the one |

The non-ANSI split port is ONE signal in golden; the ANSI port declared again is
TWO.  They are two rules of golden, not one table with the style as a clause, so
law 1 is not a second copy of pass 857's reader: `nonAnsiPortDeclOf` answers
"which member declaration is the port half of a split port", law 1 answers "which
of two signals"; no row of the table is the same in golden and written by two
functions.  Law 1 has ONE reader: `mergedAnsiPortOwnSym862` (memoized per
`PortSymbol`); `portTypingSym862`, `collectNetOrder`, `ansiOwnRemap862`,
`emitContAssigns` and `emitPorts` all ask it; `ansiBodyOf862` walks no syntax (a
map from the own net's object to the body's).  Syntax walks: one, in the helper
(the header inheritance and the body's strength).

The wildcard: § wildcardConnRefSpan130 (emitInstance, module and program
instances) and § ifaceWildcardConnRefSpan862 (emitInterfaceInstance) are the same
five lines written twice in two functions; the interface instance is emitted by
its own function and does not call law 130's site.  Golden per cell: a program
instance (W/x01) and a module instance with `.clk` beside `.*` (W/x05) were
equal on the base already (law 130); an interface instance with `.clk, .*`
(W/x04) converts; an interface instance array `intf ia[2](.*)` (W/x02) and a
module instance array `m ua[2](.*)` (W/x03) are residues of another mechanism
(golden writes the `.*` as a constant `.*` port on the array, the base too).

`var` and the sign: "`var` was spelled" is read once (`hasVarKeywordDecl`); the
rule "a `var` declaration's variable carries no vpiSigned" now stands at five
sites: § bitSignedElabVar412 (bit_var arm, pass 412), § varKeywordVarUnsigned862
(the predefined integer arm, the logic_var arm, the generate block's copy), and
§ varKwArrayVarUnsigned862v (the fixed and the dynamic array_var).  The written
sign of a split port's body (§ splitPortVarWrittenSign857v) is another reader
(`splitPortWrittenSign857`); the two now compose: `var` wins (u07 against u08).

## (b) Law 1 builds a symbol slang does not have

The own symbol is a `NetSymbol` or `VariableSymbol` made by the compilation's
allocator (`comp.emplace`), parented to the port's instance body at the port's
index, never added to the body's member list; the memo `ansiOwnSym862` is keyed
by the `PortSymbol`, so each instance body (each parameterization, each
generate iteration) and the definition body have their own.  Attack grid
(tests/probe/v11u862repro/cases/A, T, P, M; tools/probe/v11u862repro/cases/A):

| axis | cells | result (both views) |
|---|---|---|
| direction | a03 inout, g09 | equal |
| header kind | a04 `output logic`, a05 `output var logic`, a06 `output integer`, a40 `default_nettype none` + `input wire`, a42 `input logic` + `wire` body, a28 `input wire signed` | equal |
| body kind | a07 tri, a08 wand, a41 `logic` body of an input, a06 integer | equal |
| header and body disagree | a09 `[7:0]` / `[3:0]`, a10 `output signed` / `reg`, a11 header range from a parameter | equal |
| body with initializer, delay, attribute, NDA | a12, a13, a14, a15 | equal |
| what reads the port | a16 function, a17 assertion, a18 child high conn, a19 hierarchical reference, a20 generate block, a21 `$display` | equal |
| several ports | a22 two merged and an ordinary one, a23 / a24 `input a, b` with b alone declared again | equal |
| instances | a01b top with a parameter, a01d/a30/a31 two instances / two modules with the same port name, a02 generate loop, a43 `.*` connection of the merged port | equal |
| parameter override | p01 `#(8)` header and body `[W-1:0]`, p02 `reg [W-1:0] q = 0` two widths, p03 body names W, p04 header names W, p05 `#(k+2)` in a generate loop, p06 two instances `#(8)` / `#(4)`, p07 `#(4)` | equal after the fix (before: the definition port typed by the BODY declaration, golden the header) |
| a type name in a net header | a25 `input wire my_t a` | BREAK on the implementer's binary (below), abstained |
| scoped type name | a26 `input p::my_t a` | equal |
| strength on another body net | a27 | improved, CMP_FAIL (the strength law's own residue, g23) |
| unpacked dimension | a38 `input [3:0] a [2]` + `wire [3:0] a [2]` | residue: the port's array_typespec is the body's (2:8), golden the header's (1:16) |
| initializer on the header | a39 `output reg q = 1'b1` + `reg q;` | residue: golden an initial process for the own variable, ours none |

THE BREAK (a25): `typedef logic [3:0] my_t; module m(input wire my_t a, ...);
wire [3:0] a;` — the implementer's abstention on a type name read only the
variable port header; for a net keyword header the own net was built and took
the typedef's shared `logic_typespec my_t` as its child: key `logic_typespec
'my_t' 1:9 ^logic_net 'a'`, golden has it with parent none (2) and design (1),
the base with parent design.  Fixed by § mergedAnsiNetHeadTypeName862v (the same
abstention for the net header; the cell gives the base's bytes).

THE GAP (p01-p07): a non-top definition whose port range names an overridden
parameter takes the deferred road of `emitPorts` (`pendingNetTs`, resolved by
`materializeDefNetTs` with no port context), which asked the body declaration:
golden p01 types the port by the header's `logic_typespec` 1:36 with the
operation `W-1`, ours by the body's 2:3.  Fixed by § mergedAnsiPortDefPendingTs862v
(the deferral asks and defers the port's typing symbol).

The assertion of `initval` (the 1/1 key difference): see (e).

## (c) `var`

| cell | declaration | golden variable vpiSigned | base | verified |
|---|---|---|---|---|
| c01 | port `input var int a`, `output var logic signed [3:0] q` | as base (equal) | equal | equal (law does not fire: no data declaration) |
| c02 / c03 / c04 / c05 / c14 | function formal and local, task local, block local, `for (var int i ...)`, `var static int` | as base | equal | equal (no change) |
| c06 | class property `var int x` | none | signed | equal |
| c07 | `var struct packed {logic signed [3:0] a;}` | as base | equal | equal |
| c08 | `var my_int_t x` | | CMP_FAIL | CMP_FAIL, unchanged (residue, other differences) |
| c09 / c10 / c11 / c12 | `var int unsigned`, `var bit signed [3:0]`, `var time`, `var real` | as base | equal | equal |
| c13 | `const var int x = 1` | none | signed | equal |
| c16 | `var shortint unsigned`, `var longint` | none on longint | signed | equal |
| c17 = u07 | split port, `var logic signed [3:0] o` | none | signed | signed on the implementer's binary; equal after § varKwSplitPortUnsigned862v (u08, bare: signed) |
| c19 / c24 | generate loop x3, generate if | none | signed | equal |
| c20 / c21 | split port `var integer o`, merged ANSI `var integer q` | none | signed | equal |
| c22 | two instances | none | signed | equal |
| c23 | `var logic signed x`, `var reg signed [3:0] z` | x: none | | x right; z: ours a logic_net (another mechanism), residue |
| u01 / u02 | `var int a [2]` / `int a [2]` | none / signed | signed / signed | none after § varKwArrayVarUnsigned862v / signed |
| u03 / u04 | `var logic signed [3:0] a [2]` / bare | none / signed | | sign right; both keep base differences (residues) |
| u05 / u06 | `var int q [$]` / `int q [$]` | none / signed | | equal after the fix |
| u09 | `var byte d []`, `var integer e [string]` | none | signed | equal |
| u10 / u11 | `var int a [2]` in a generate loop, an interface | none | signed | equal |
| u12 | class property `var int a [2]` | none | signed | signed (residue: the class property array has another builder, and other base differences) |

What the typespec says: golden's int_typespec / logic_typespec keeps its own
vpiSigned under `var` in every cell (c06, c13, c16, u01, u05: the typespec line
is the same in golden, base and verified).  v18 (`var signed [3:0] c`): golden
writes a logic_var with no vpiSigned over a logic_typespec with vpiSigned; ours
the same sign now, the rest of the cell (the typespec's span and net type) is
another mechanism.

## (d) The wildcard

The three older cases convert by the end column alone (above).  w11 (a module's
interface port connected by `.*`): golden writes a `hier_path` high conn; ours a
ref_obj; another mechanism.

## Grids, totals (both views, verified binary)

| grid | cells | right on base | right after | right before, wrong after |
|---|---|---|---|---|
| implementer G, V, W, S0 (w05 not usable) | 62 | 15 | 54 | 0 |
| verifier A, P (merged ports) | 49 | 1 | 45 | 0 |
| verifier T (port style table) | 4 | 3 | 4 | 0 |
| verifier C, V (var) | 36 | 15 | 31 | 0 |
| verifier W (wildcard) | 7 | 2 | 5 | 0 |
| verifier M (minimal pair partners) | 16 | 11 | 16 | 0 |

(a cell is right when both views are STRICT_EQUAL.)

Cells with an object neither golden nor the base has: 0 (a25 had one on the
implementer's binary; fixed).  Unreached objects: a04, c18, c32 (STRICT_EQUAL)
keep 2 keys of an unparented typespec that the collection erases at save; not
counted.  Switch-off identity on the verified binary: every switch set, the
base's bytes on 192 of 192 verifier databases and 206 of 206 implementer
databases; only `R11V862_OFF` set, the implementer's binary's bytes on 164 of 164
verifier databases run on both.

## Fixes (switches, pairs)

| fix | switch | site | pair |
|---|---|---|---|
| § mergedAnsiPortDefPendingTs862v | R11V862_DEFPENDTS_OFF | emitPorts (ModuleEmit.cpp), the `pendingNetTs` deferral | P/p03 against P/p04, P/p01 |
| § varKwArrayVarUnsigned862v | R11V862_ARRVAR_OFF | emitArrayVar, emitDynArrayVar (TypeEmit.cpp) | V/u01 against V/u02, V/u05 against V/u06 |
| § varKwSplitPortUnsigned862v | R11V862_SPLITVAR_OFF | makeVar's logic_var arm (TypeEmit.cpp) | V/u07 against V/u08 |
| § mergedAnsiNetHeadTypeName862v | R11V862_NETTYPENAME_OFF | mergedAnsiPortOwnSym862 (EmitHelpers.h) | abstention, A/a25 (base bytes) |

Clause pairs replaced in tools/probe/r11u862repro/CLAUSES (the implementer's pair
varied more than its property): g01/g16 -> g01/M g01m; g15/g05 -> M g15m/g05;
g11/g02 -> g11/M g11m; g08/g07 -> M g08a/g08b; g12/g22 -> g12/M g12m; g18/g07 ->
g18/M g18m; v07/v13 -> v07/M v07b; v09/v02 -> v09/M v09b; v16/v15 -> v16/M v16b
and v15/M v15b; v17/v19 -> v17/M v17b and v19/M v19b; w02/w09 -> w02/M w02b;
w07/w02 -> w07/M w07b; w10/w01 -> w10/M w10b.  Every replaced pair: golden
differs across it, the two sources differ in the named property alone.

## Where the pass stands in makeTypespec (for pass 863)

`makeTypespec` and `sharedTypespec` (TypeEmit.cpp) gain, as their FIRST
statement, a re-entry with the port's own symbol (`portTypingSym862`) when the
port is a merged ANSI port; the range emission is not touched.  Pass 863's
range code will see the own symbol (the header's declared type) for such a
port.  Textually the hunks do not overlap.

## Residues

| cell / row | mechanism | golden at the first difference |
|---|---|---|
| A/a38 | an unpacked merged port: the port's array_typespec is built from the body | array_typespec 1:16-1:26 (header), ours 2:8-2:18 |
| A/a39 | an initializer on the merged port's header | an initial process `q = 1'b1` (1:21), ours none |
| A/a25 | a net header with a type name (abstained) | as the base |
| C/c08 | `var my_int_t x` | other differences on the base |
| C/c23 | `var reg signed [3:0] z` | golden a logic_var, ours a logic_net |
| V/u03, V/u04 | `logic signed [3:0] a [2]` | other differences on the base |
| V/u12 | class property `var int a [2]` | the array_var's vpiSigned (another builder) and an order difference on the base |
| W/x02, W/x03 | instance arrays connected by `.*` | golden a constant `.*` port |

## Prediction for the gate (written before it)

- probe: regressions=0; conversions=3 (r11u251repro BP/b08_wildcard, r11u313repro
  GQ/q01_wildcard_conn, v11u476repro VI/vi14); fresh: the implementer's 41 and
  the verifier's 101 cases, all EQUAL.
- surelog: regressions=0; the implementer's 15 conversions (Icarus pr859 x2,
  Verilator t_var_dup2_bad default, Yosys and YosysTestSuite sat/initval,
  simple/mem_arst, simple/memory x2 each); possibly a row with a merged port under
  a parameter override or a `var` array; Verilator t_var_types.v stays open,
  moving toward golden.
- uhdm2rtlil: regressions=0; conversions=10 (issue_924, issue_3819, initval,
  issue_331, issue_798, both modes).
- svtests: regressions=0, no conversion.

## The gate

Verified binary (frozen, the tree's build), `tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"`, exit 0.

| stage | line | against the prediction |
|---|---|---|
| probe | regressions=0 conversions=3 changes=0 only-fresh=142 | as predicted: r11u251 BP/b08_wildcard, r11u313 GQ/q01_wildcard_conn, v11u476 VI/vi14; the 41 + 101 fresh cases EQUAL |
| evidence census | runs=143347 deaths=4 (exit 5, the four known cells of results/known_deaths.txt); exit4=270 against the control's 268: the two runs of the residue cell tools/probe/r11u862repro/cases/S0/f50 (issue_50's `$t()`, pass 861's ground, exit 4 on the base too) | no new death |
| surelog | regressions=0 conversions=15 changes=0 | exactly the implementer's 15 |
| uhdm2rtlil | regressions=0 conversions=10 changes=0 | exactly the implementer's 10 |
| svtests | regressions=0 conversions=0 changes=0 (TIMEOUT=1: uvm_tb_build_ss_tb, TIMEOUT in the baseline) | as predicted |

Content scan (scripts/content_scan.sh, strict comparator of the v2.3 matrix)
against the control sweep base857: 75195 pairs with other bytes; content moved
in 171: 142 ONLY_SWEEP (the fresh cases), the 3 probe conversions
(STRICT_NOTEQUAL endcol between the sweeps), the 15 surelog and 10 uhdm2rtlil
conversions, and ONE open row, Verilator/t_var_types.v (default); RAW_STRICT_EQUAL
on r11u123 t07 and sv-tests tnoc (the known pair of every scan).  No other open
row moved; no uhdm2rtlil row moved its bytes while staying not equal.

The open row Verilator/t_var_types.v (default) moves toward golden: dump
distance 1703 (control) -> 1701, object keys 471 -> 471; the two lines are the
vpiSigned of `var byte v_b` (byte_var) and `var signed [2:0] v_bs` (logic_var),
which golden does not write.

## Landing check (master, land-change 1a)

The verified patch applied on the head with pass 861 on it. One file
needed a merge, `src/law/LawState.h` (both passes add a section; both
are kept). The pass's four directories and the three other sources
are the verifier's, byte for byte. The base binary is the build of
the head with pass 861, the landing binary the build with this pass
on top. Every run takes the options the gate gives slang.

The master's four cells (`landing/z01` to `z04`, written after the
verifier delivered: a parameterized leaf whose ANSI ports are declared
again in the body, instantiated with the default and with an
override; merged ports with a net declaration assignment, a `reg`
body and an always block; `var` variables in a package, an interface,
a module and a generate block beside twins without the keyword;
interface instances connected with `.*`, `.clk, .*` and
`.d(d), .*`): not equal on the base in both views, STRICT_EQUAL on the
landing binary in both views.

The 258 landing cells of earlier landings: 257 give the base's bytes
in the definition view and 255 in the elaborated view (Surelog dies
on two there, so they have no golden, as before). `v11u844 z04` gives
no database on either binary.

The pass's own cells (216, both views; one has no golden, Surelog
does not finish on it): the 142 gated cases are STRICT_EQUAL on the
landing binary in both views; of the 73 evidence cells none stands
further from golden than on the base; by object keys 186 cell-views
are nearer, 244 the same, none further, and no unreached object is
new. The 167 cells of pass 861 give the bytes of the base.

Two keys stand above golden's and the base's count, both in a field
no comparator reads, both named here for the pass that takes the
port rows that are left:

- the parent of a typespec, three gated cases (`A/a04`, `C/c18`,
  `C/c32`: an ANSI `output` declared again as a `var` or `logic`
  variable). Golden parents the header's typespec at the port's own
  net and leaves the body declaration's typespec without a parent.
  Ours leaves the header's without one and parents the body's at the
  variable. The objects are the same in number and kind. The same
  exchange shows in `z02` (`wire [3:0] y = ...` on a merged port:
  golden parents the declaration's typespec at the net, ours at its
  ref_typespec).
- `z02` in the elaborated view: the base writes a second copy of the
  net declaration assignment that the design does not reach (golden
  writes such a copy for `assign t = ...` only). On the landing
  binary the left side of that copy is the declaration's net with a
  ref_typespec of its own. The reached objects are golden's.

### The landing gate

One gate for passes 861, 862 and 858, on the landing binary of the
three, all five stages, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=320 only-committed=0
    evidence    runs=143709 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=1298 changes=2 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=18 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=6 changes=0

This pass's part: 15 of the surelog conversions, 10 of uhdm2rtlil's,
the 3 probe conversions (r11u251repro BP/b08_wildcard, r11u313repro
GQ/q01_wildcard_conn and v11u476repro VI/vi14: an end column) and
142 of the fresh probe cases. In both modes: pr859.v of Icarus,
sat/initval.v, simple/mem_arst.v and simple/memory.v of Yosys and of
YosysTestSuite, and of uhdm2rtlil initval,
slang_issues/issue_331, slang_issues/issue_798,
slang_issues/issue_924 and yosys_issues/issue_3819. In the default
mode: t_var_dup2_bad.v of Verilator. Downstream,
slang_issues/issue_924 goes from EQUIVALENT to IDENTICAL. A row
belongs to the pass whose verifier's gate read it as this gate does:
every moved row of the gate has one such pass. Content scan against
the control sweep of the head before the three passes: 1819 databases
moved, the union of the three verifiers' scans (171 of this pass).
