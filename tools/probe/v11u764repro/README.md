# Pass 764, verifier (v11u764repro): ACCEPT-WITH-FIX

Base f7941e39d (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch, moved onto the base by the master, is applied
uncommitted (the moved build is rebased.bin); the verifier's fixes are three
switched laws (`R11V764_*`, `R11V764_OFF`). Every cell was run in both modes
(default, `-elabuhdm` / `--elabuhdm`) on the base binary and the verified
binary against golden and read by object identity (all objects by kind, name,
line, parent kind; golden / base / ours; `idnew.py`), not by verdict alone.
Surelog was never run on ibex, Earlgrey_0_1, Tnoc, BlackBePipeInt or a UVM
row; the rows were read against their cached goldens.

## Verdict per law

| law | verdict | what was measured |
|---|---|---|
| § tdParamRefUnsignedShares764 | ACCEPT-WITH-FIX | grid W/S: a multi-dimensional source the golden does not fold (type cast, unary operator, assignment pattern) took a parentless constant neither golden nor the base has: fixed by § tdRefMdimUnfoldedAbstains764v; the sign clause holds for a default and is wrong for an override: widened by § tdRefOverrideSignedShares764v |
| § ovRefWideBinTdAlias764 | ACCEPT | grid W: the encoding is the source's (concatenation and BIN literal BIN, HEX literal HEX); hops 1, 2, 3 alike; the 64-bit gate is ours, golden writes BIN at 64 too (the base already does); an override written at the instantiation keeps HEX (a base residue, the keyword type alike) |
| § genProcAsgPkgFoldTs764 | ACCEPT | grids F, G: always, always_ff, always_comb, always_latch of a generate-for, -if, -case convert; initial and nested generate abstain as golden does or as named |
| § genPkgReadValueForm764 | ACCEPT-WITH-FIX | the master's HOLE: the third copy is the generate block's DEFINITION listing, and only for the QUALIFIED read; golden writes the value form for a qualified read everywhere in procedural code and operands (module body included), the imported read only in the elaborated generate scope: § qualPkgReadValueForm764v |
| § genReadScopedOutPortStaysNet764 | ACCEPT | grid O (23 cells): every one-property boundary (var, imported spelling, enum, vector, alias, nested struct) is golden's; generate-for, -if, -case, always_comb, read and write, two dimensions convert in kind |
| § qualPkgReadValueForm764v (fix) | new | 21 cells convert to STRICT_EQUAL in both modes, none moves away |
| § tdRefMdimUnfoldedAbstains764v (fix) | new | 6 cells go back to the base's bytes (w07, w21, w22, w24, w36, w37) |
| § tdRefOverrideSignedShares764v (fix) | new | 4 cells convert (s14, s18, s20, s24); m01's SKey and the signed wide relays (s12, s16, s22, w16) move to golden's typedef, other base differences keep them open |

## 1. The merge and the rows (master's item 1)

- The tree's build at the start was rebased.bin (md5 ed71041f0463). The
  implementer's 57 cases under tests/probe/r11u764repro read STRICT_EQUAL in
  both modes on rebased.bin and on the verified binary.
- Switch-off identity, rebased.bin, 135 cells (the implementer's 57 equal
  cases and 78 residue cells) x 2 modes: `R11U764_OFF=1` gives base.bin's
  bytes on 270 of 270. Each switch alone differs from the patched bytes on
  6 (TDREFUNSIGNED), 7 (OVREFBINALIAS), 15 (GENREADFORM), 16 (GENPROCASG)
  and 6 (GENOUTNET) cells per mode; every run exits 0.
- Switch-off identity, verified binary, 310 cells (135 above, the
  verifier's 174 cells of grids F, G, H, O, S, W and the master's m01, m02)
  x 2 modes, each binary run on the cell at its final path:
  `R11U764_OFF=1` = base.bin 310 of 310; all eight switches set = base.bin
  310 of 310; `R11V764_OFF=1` = rebased.bin 310 of 310; exit 0 everywhere.
  Each verifier switch alone: QUALREADFORM differs from the verified bytes
  on 20 cells, MDIMUNFOLD on 6, OVSIGNEDSHARE on 9 (s12, s14, s16, s18, s20,
  s22, s24, w16, m01).
- The probe cases of the neighbouring passes (r11u760, v11u760, r11u761,
  v11u761: 192 cases) on the verified binary: 192 of 192 STRICT_EQUAL and
  byte-identical to base.bin, both modes.
- Rows ibex_top and ibex_top_tracing, both modes, each binary run from the
  row's own directory in this worktree: verified = rebased.bin's bytes (4 of
  4; the fixes do not reach the rows), `R11U764_OFF=1` = base.bin's bytes
  (4 of 4), `R11V764_OFF=1` = rebased.bin's bytes (4 of 4). The verdicts
  against the cached goldens are read on the gate's databases (the
  worktree's corpus path differs from the golden's in `__FILE__` strings):
  section 8.

## 2. The wide-parameter laws (master's item 2)

m01 (package `perm_t` 2-D 160 bits, `key_t` 128 bits, `skey_t` signed 96
bits; `wrap` relays to `leaf`; u0 at the defaults, u1 overrides Perm by a
concatenation and Key by a literal). Per parameter and instance, golden /
base / verified (encoding, parent, ref_typespec name -> actual):

| object | golden | base | verified |
|---|---|---|---|
| u0.u_leaf.Perm | BIN, no parent, nameless -> perm_t | (ref kept) | as golden |
| u0.u_leaf.Key (literal) | HEX:0123..., parent, named -> key_t | HEX:123..., int_typespec | HEX:123..., -> key_t (the leading-zero digits are a base residue) |
| u0.u_leaf.SKey (signed, concatenation) | BIN, parent, named -> skey_t | HEX, -> int_typespec | BIN, -> skey_t (rebased.bin: BIN, int_typespec) |
| u1.Perm (override concatenation) | BIN, no parent, -> perm_t | HEX, no parent, -> perm_t | HEX (base residue, w13/w38) |
| u1.u_leaf.Perm | BIN, no parent, -> perm_t | HEX, parent, int | HEX, no parent, -> perm_t |
| u1.u_leaf.Key (override literal) | HEX:ff, named -> key_t | int_typespec | -> key_t |
| u1.u_leaf.SKey | BIN, -> skey_t | HEX, int | BIN, -> skey_t |

Order-free dump distance (golden against ours), m01: base 2192 / 2204
(default / elab), rebased.bin 2158 / 2170, verified 2154 / 2166; objects
beyond golden 38 -> 32 (rebased) -> 30 (verified) default, 28 -> 22 -> 20
elab; nothing lost, no key above golden's and the base's count.

The implementer's three claims, on one-property pairs (grid W, all on the
2-hop chain top -> m1 -> c unless named):
- "BIN for a concatenation, HEX for a plain literal": golden keeps the
  SOURCE's encoding: concatenation (w05), replication (w06), BIN literal
  (w09) and an `A | B` operation (w08) are BIN at every relayed formal, a HEX
  literal stays HEX (w10, w14, w15). Proven; the law reproduces each.
- "a width beyond 64 bits gates the copy": not golden's boundary. At 64
  bits golden writes BIN too (w02 against w01; w43 against w42), and the
  base already writes BIN there; the gate is where our landed encoding
  starts to differ. Recorded as an A line, not a boundary.
- "the number of hops makes no difference": proven (w11 one hop, w05 two,
  w12 three: BIN at every formal; the verified binary the same).
- The override written at the top (w13, w38 keyword, w39, w40, w42 >64
  bits) keeps HEX in ours where golden writes BIN at the instantiated
  formal: a base residue the law inherits (the keyword type w38 alike,
  byte-identical to the base).
- The signed boundary of § tdParamRefUnsignedShares764: on the DEFAULT
  shape (`localparam t_t P = R`) golden keeps the fresh int_typespec for a
  signed typedef at 8, 64, 65 and 96 bits and in the top module (pairs
  s01/s02, s07/s08, s09/s10, s03/s04, z03/s27); on an OVERRIDE (`.P(Q)`)
  golden shares the typedef whatever the sign (s24 against s23, s14, s18,
  s20 on the relay shape): the clause was too narrow there,
  § tdRefOverrideSignedShares764v widens it.
- The break: on a multi-dimensional typedef whose source is a type cast
  (w07, w24), a unary operator (w21 `~A`, w36 `-A`, w37 `{159'h0, &A}`) or an
  assignment pattern (w22), golden writes no constant at the relayed formal
  (it keeps the reference); the base writes a constant with a parent, and
  rebased.bin turned it into a parentless constant with a nameless
  reference, a key neither golden nor the base has (`constant '' 11:22 ^-`,
  idnew 1-2 per cell). § tdRefMdimUnfoldedAbstains764v keeps the landed
  arm there (the base's bytes); a one-dimensional cast (w27, w29, w31) and a
  sign or size cast (w35, w25) fold in golden and keep the law.

## 3. The generate-scope reads (master's item 3)

The HOLE: golden's m02 dump holds each read of the `always_ff` three times;
the third copy is the generate-for in the module's DEFINITION listing
(`gen_for` > `named_begin` > `always`, emitted with `defGenProcessEmit`).
It is not a place where golden's rule differs: golden's rule is about the
SPELLING. Grids F (27 cells: 9 literal forms; module body, generate-for, -if,
-case, nested for; always_ff, always, always_comb, initial, continuous
assignment; qualified `pk::X` against imported `X`) and G, H (37 cells: the
operand of an operation, an if condition, a case item, an index, a for
bound, a ternary, `$clog2`/`$bits`, a function and a task body, final,
always_latch, an assertion, a program, a class method, a local
initializer, a parameter initializer):

- a QUALIFIED read of a DEC or OCT package parameter reads the value form
  everywhere in procedural code and in a continuous assignment's operand,
  module body included (f_body_ff_q golden INT:1 `1`, base DEC:1 `2'd1`),
  in the definition listing and in an `initial` (f_for_init_q);
- an IMPORTED read keeps the written form in the module body (f_body_ff_i
  equal on the base) and reads the value form only in the elaborated
  generate scope (the implementer's law), an `initial` keeps its reference.

§ qualPkgReadValueForm764v (`R11V764_QUALREADFORM_OFF`, ExprEmit.cpp beside
the implementer's site) writes the value form for the qualified read where
the implementer's law does not reach. m02 default: dump distance 123 (base)
-> 16 (rebased) -> 4 (verified); the four lines left are the base's
(`'0` size -1 against 10, and the `pk::HEXV` constant at 24:16 without the
cont_assign parent: the base's, the HEX read is not this pass's). The value
table (sized `2'd1` INT:1, unsized `'d5` INT:5, signed `4'sd5` INT:5,
`4'o11` UINT:9, `'o17` UINT:15, HEX and BIN kept, `int 12` and `int -3`
already the base's) holds in every place of F and G; in elab mode the same.

Coverage (cells where golden writes the value form, verified reproduces /
total, counting the cells whose base dump carries a written DEC or OCT that
golden does not, both modes alike): F 18/25, G 13/15, H 10/14. The misses
are named A lines: an interface process (h03), a port connection (h10), a
net initializer (h05), the continuous assignment's whole right side (h15
and f_body/case/for/if_ca_q: § pkgQualCaReadValueForm475's OCT residue and
the generate-scope copy of it), an imported read in an initial or a nested
generate (f_for_init_i, f_nest_*_i), a function of a generate scope
(g_gen_func_i). Outside the count, golden also writes the value form in a
variable initializer (h04) and a package function (h01), where the base's
other differences hide it; not reached. A parameter initializer keeps the written DEC in golden (h18
equal, the law abstains: pair h19/h18).

## 4. The output port (master's item 4)

m02's `cfg_o` (`output pk::ram_cfg_t [N-1:0]`, assigned in both branches of
a generate-if): golden packed_array_net + struct_net, base
packed_array_var, verified packed_array_net + struct_net (o20 the same).
Grid O, kind of `o` golden / base / verified:

| cell | golden | base | verified |
|---|---|---|---|
| o01 output, generate-if | net | var | net |
| o02 `output var` | var | var | var |
| o03 `output wire` | net | net | net |
| o04 imported spelling | var | var | var |
| o05 enum element | var | var | var |
| o06 vector typedef element | var | var | var |
| o07 unpacked dimension | array_net | array_net | array_net |
| o08 read and written in generate scopes | net | var | net |
| o09 child module's port, two instances | net | net | net |
| o10/o12 input, inout read in a generate block | equal | equal | equal |
| o13 generate-for element writes | net | var | net (EQUAL) |
| o14 always_comb in the generate block | net | var | net (EQUAL) |
| o16 non-ANSI | net at the port list 9:15 | var 11:24 | net 11:24 (kind golden's, span the base's rule) |
| o17 interface member through a modport | net | var | var (not a port; base residue) |
| o18 two packed dimensions | net | var | net |
| o19 generate-case | net | var | net |
| o21 alias of the packed array | var | var | var |
| o23 nested struct element | var | var | var |

## 5. The next ibex cause (master's item 5)

U/u33_two_ops, default mode: golden-only `constant '' 18:49 ^param_assign`
and `int_typespec 5:14 ^ref_typespec`, ours `constant '' 18:49 ^operation`
(the folded `NumAddrScrRounds` hangs at the operation, golden's at the
param_assign). Elab mode: STRICT_EQUAL on both binaries. Confirmed; not
fixed.

## 6. Parent records (master's item 6)

On every cell `uhdm-cmp` reads equal on the base, the verified binary is
equal too and no cell's `--parent 3` count rises (the cells that change and
stay equal are the controls; none). The two rows, on the gate's databases
against their cached goldens: ibex_top_tracing on the verified binary
passes stage 1 in both modes; `--parent 3` reads parent=4251 of 4306
differing objects (the default strict mode: 125, all file/line/span copies,
section 8). On the base the row fails stage 1, so it has no parent count;
ibex_top fails stage 1 on both binaries. Object identity (idlist keys,
golden / base / verified), both modes alike: ibex_top objects beyond golden
1407 -> 1392, golden objects missing 10035 -> 10014; ibex_top_tracing 2191
-> 2179 and 12813 -> 12787; no key above golden's and the base's count
(idnew 0), no new unreachable object. Both rows move toward golden on every
measure.

## 7. Equal rows on the same ground (master's item 7)

Gate (section 8): Earlgrey_0_1 and BlackBePipeInt (surelog stage) and
genvar_param_slice_by_struct_array_member (uhdm2rtlil stage) read CMP_EQUAL
with strict `equal` in both modes, and the content scan finds their bytes
unmoved against the control.

## 8. Gate and content scan

Prediction (written before the gate): regressions=0 in every stage. probe:
the 57 implementer's and 92 verifier's cases fresh and EQUAL; conversions
possible among open probe rows that read a qualified DEC or OCT package
parameter in procedural code (§ qualPkgReadValueForm764v), each attributed
by its trace. surelog, uhdm2rtlil, svtests: no conversion except
ibex_top_tracing's change CMP_NOTEQUAL -> STRICT_NOTEQUAL in both modes;
content moves in open rows with qualified reads, read against golden.

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (md5 461cf7063b21), exit 0, golden cache 7673 of 7675 runs
served from the cache.

| stage | regressions= line |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=149 only-committed=0 (57 + 92 fresh cases, all EQUAL / equal) |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=2 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 |

The two changes are ibex_top_tracing, default and testflags, CMP_NOTEQUAL ->
STRICT_NOTEQUAL differ:file(125), as predicted. The 125 strict differences:
113 copies of the struct_typespec ibex_pkg::pmp_cfg_t and 9 of the
enum_typespec ibex_pkg::priv_lvl_e whose file (and span) are the importer's
where golden's are ibex_pkg.sv's or ibex_pmp.sv's, 2 ref_typespec, 1
operation in ibex_top.sv. ibex_top stays CMP_NOTEQUAL in both modes; its
first divergence moved from the module's variable and net lists (base: 4
variables golden lists as nets, the output ports
§ genReadScopedOutPortStaysNet764 fixes) to `logic_var ic_tag_req` at
226:32 listed where golden has none at that place.

Content scan (`scripts/content_scan.sh` against the control sweep of
f7941e39d, strict comparator `--canon-fullname 2`): 59933 pairs with
different bytes, 59778 STRICT_EQUAL, content moved 153 = 149 ONLY_SWEEP
(the fresh probe cases) + 4 NOT_EQUAL (ibex_top and ibex_top_tracing, both
modes, read against golden above: toward golden) and 2 RAW_STRICT_EQUAL
(the probe case r11u123canon t07_nested_struct_dag16 and the sv-tests row
tnoc: run again with the trace on, no § of pass 764 fires, and the bytes
with every pass-764 switch off are the same as with them on; the byte
difference against the control is run to run). Mover prediction met: no
row outside the two ibex rows moved.

## Paths

- Verified patch: patches/r11u764.verified.patch (the master's patches
  directory); verified binary: scratch/A/v764/verified.bin.
- Grids: tools/probe/v11u764repro/cases (residues F, G, H, O, S, W) and
  tests/probe/v11u764repro/cases (92 equal cases with LAW files).

## Landing check (master, land-change 1a)

The verified patch stands on the head it is landed on (the head
gained passes 763 and 765 since the verifier's base, both writing
in `src/ParamEmit.cpp`; the three sources merged without a conflict
and their change equals the verifier's tree line for line). On the
landing binary, against the landing binary of the head, both modes,
every run of our binary exits 0 and no Surelog log of a cell holds
an error:

- The 149 equal cases of this pass (implementer's 57, verifier's
  92): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master. `landing/z01` (a package with
  a 160-bit two-dimensional, a 128-bit and a signed 96-bit typedef
  and parameters of them; a leaf and a wrapper relaying the three;
  one instance overridden at the top) and `landing/z02` (package
  parameters written decimal, octal and hex, read qualified in an
  `always_ff` of a generate-for and in continuous assignments of a
  generate-if; a struct-array output assigned there) stay not equal
  and move nearer golden in both modes (order-free distance 1582 to
  1548 and 65 to 4 dump lines in the parse view, 1594 to 1560 and
  109 to 46 elaborated), with no key above golden's and the
  control's count and no golden object lost. z02 is the cell that
  showed the hole the verifier's qualified-read law closes.
- A held-out cell of pass 761 (wide package defaults and
  conditional dimension bounds) moves nearer in both modes (1277 to
  1268). 48 further held-out cells of passes 745 to 765 and seven
  pair cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. Changes: ibex_top_tracing of the uhdm2rtlil suite,
default and testflags, CMP_NOTEQUAL to STRICT_NOTEQUAL
`differ:file(125)` (`uhdm-cmp` reads it equal); the two baseline
lines record the new status, so that a fall back to a structural
difference fails the gate. ibex_top stays CMP_NOTEQUAL. The
downstream verdicts of both rows stay IDENTICAL. The 149 new probe
cases read EQUAL. Content scan against the control sweep of the
head: ibex_top and ibex_top_tracing in both modes (not equal before
and after, nearer golden by the verifier's object counts) and the
new cases. Three equal probe cases of passes 232, 266 and 734 hold
other bytes with identical dumps and the same parent count against
golden (object ids moved by one); 163 sv-tests rows differ from the
control's files in one byte, a digit of the sweep's work directory
in a stored path. No equal row's content moved.
