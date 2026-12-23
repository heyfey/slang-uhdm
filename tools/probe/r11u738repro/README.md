# Pass 738 (implementer): ibex_cs_registers, ibex_top, ibex_top_tracing

Base: 333323b29.  Targets, in the brief's order: ibex_cs_registers (u), then
the first three causes of ibex_top (u) and ibex_top_tracing (u).  No
independent verifier has run on this pass yet.

**Result: ibex_cs_registers reads STRICT_EQUAL in both modes** (default 27413
objects, testflags 27323; CMP_NOTEQUAL on the base).  ibex_top and
ibex_top_tracing stay CMP_NOTEQUAL in both modes: their first two causes (and
tracing's third) are taken; the next cause of both is named below and not
taken.

## Table by cause

Direction: golden (Surelog) first, ours second.

| Row | Mode | What differs (first divergence first) | Cause | Taken |
|---|---|---|---|---|
| ibex_cs_registers | both | 1. `gen_cntrs[*].gen_imp.mcounters_variable_i` `.ProvideValUpd(Cnt == 10)`: golden the param_assign value BIN `1'b0` size 1 (the formal's typespec), ours UINT 0 size 64; the reader's cont_assign shares the constant | an overriding actual that is a relational or equality comparison is Surelog's reduceCompOp result: BIN, size 1 | § ovCmpFoldBin738 |
| | both | 2. the same instance's `.counter_inc_i(mhpmcounter_incr[Cnt])`: the index golden UINT:3 size 32 with a reference to an int_typespec, ours size 64 and none | a generate-scope localparam read in a port connection is its declared value constant at the declared type | § genLpConnValueAtDecl738 |
| | both | 3. header defaults `PMPRstCfg = ibex_pkg::PmpCfgRst`, `PMPRstAddr = ibex_pkg::PmpAddrRst`: the copied pattern's file golden ibex_cs_registers.sv, ours ibex_pkg.sv (line and column already equal) | the copy of pass 538 takes the reference's whole location | § pkgArrParamRefCopyFile738 |
| | | after: STRICT_EQUAL both modes | | |
| ibex_top | both | 1. prim_mubi_pkg `mubi4_or_hi` and siblings, `return mubi4_or(a, b, MuBi4True)` in the elaborated package listing: golden the enum-constant argument bare, ours a ref_typespec to mubi4_t | pass 8's return-window stamp lands on the value reduceExpr returns, not on a name with a value | § pkgRetArgValuedNameBare738 |
| | both | 2. prim_mubi_pkg `ASSERT_STATIC_IN_PACKAGE` (`bit unused_bit [((MuBi4True == ~MuBi4False) ? 1 : -1)]`): the kept size expression's enum names golden bound to the enum_consts, ours unbound | the kept package-function dimension binds an enum name like a parameter name | § pkgFnLocalDimEnumBinds738 |
| | both | 3. `ibex_pkg::ibex_mubi_t` (`logic [IbexMuBiWidth-1:0]`) in a module that imports ibex_pkg and is instantiated: the definition listing's port typespec copy, left bound golden folded INT:3, ours the operation | a non-top module importing the package folds the copy's bounds in golden (minimal h13 against h10, the same module as top: equal) | not taken (next pass) |
| ibex_top_tracing | both | 1., 2. as ibex_top | as above | as above |
| | both | 3. ibex_controller (definition listing) nets: golden the `DV_FCOV_SIGNAL` nets (macro expansions) before `rvfi_flush_next`, ours after | a declaration a macro expansion wrote sorts at the macro's use site | § macroDeclNetUseSiteOrder738 |
| | both | 4. cause 3 of ibex_top | as above | not taken |

Distances, object keys golden and ours do not share (idlist; the same in both
modes), base -> final: ibex_cs_registers 1529 -> 1449, ibex_top 11573 ->
11541, ibex_top_tracing 15295 -> 15263 (the equal row keeps keys only in
objects neither comparator reads).

## § ovCmpFoldBin738 (src/ParamEmit.cpp, the override value arms; switch R11U738_OVCMPBIN_OFF)

An overridden parameter whose actual is (through any chain of non-overridden
parameters) `a op b`, op one of `== != < <= > >=`, takes Surelog's
ExprEval::reduceCompOp value (UHDM templates/ExprEval.cpp:1917): BIN, size 1,
decompile `1'b0`/`1'b1`.  Surelog compares the operands as 64-bit integers,
without their width or sign, so its bit is the LRM's only on unsigned
non-negative operands under 2^63: the law writes the bit only there and
abstains when an operand is signed negative, when a subtraction in it can wrap
or a signed node in it is negative or unknown, when it is wider than 63 bits,
holds x or z, or is real, and on `=== !== ==?` (not in reduceCompOp).  Grid
tests/probe/r11u738repro/cases/C: operators (op_*), formal types (ft_*, ftg_*),
readers (rd_*: cont_assign, 4-bit cont_assign, generate if, always_comb, no
reader, two readers, true and false values), generate loops of 1 to 3 with 1
or 2 instances (gl*), generate if (gif_*), two instances (two_*), two parents
(par2_*), operand forms (od_*, of_*: literals, sized and hex literals,
expressions, reversed operands, `$bits`, `$clog2`, a select, a member, a
string, an enum, a package parameter, a ternary, relays bit/untyped), the
ibex shape (ibx, ibx_n0).  Abstentions and residues (tools/probe): op_ceq_t,
op_cne_t, op_weq_t; od_sgn, od_neg, od_subwrap, od_sgncast, od_sgnlit,
od_wide, of_xz, of_real (Surelog's bit is not the LRM's: the internal record of
Surelog's constant comparison fold); ft_int,
ft_sint, fti_bin, of_relayi (the constant equal, another cause beside it:
golden's weak int_typespec has no vpiSigned, the relay's size); of_func (the
constant equal, the formal's reference bound elsewhere: STRICT_NOTEQUAL line).

## § genLpConnValueAtDecl738 (src/ExprEmit.cpp, the gen-scope connection fold arm; switch R11U738_GENLPCONN_OFF)

A generate-scope localparam (not a genvar) read inside a port connection of an
instance in the generate scope is a copy of its declaration's value constant:
the declared size (int, int unsigned and untyped 32, logic [7:0] 8), and for
`int` a reference to an int typespec.  The module-scope twin is pass 431's
nonOvParamFold431.  Grid tests/probe/r11u738repro/cases/D (d01 to d19): a
generate if inside the loop, two bit-selects, a single bit-select, the type
forms, an addition, a concatenation, a generate if block, the genvar and the
module-scope localparam controls.  Residues: D/d13 (the bare name as the whole
actual), D/d16 (the base of `+:`).

## § pkgRetArgValuedNameBare738 (src/ExprEmit.cpp, the pkgRetArgTs8 window; switch R11U738_RETARGVALUED_OFF)

In pass 8's return-expression window, a ref_obj argument naming an enum
constant or a parameter takes no formal-typespec stamp: reduceExpr returns the
name's value (another object) and evalFunc stamps that one, the rule pass 576
states for the pattern window (patArgConstAbstain576v).  Pairs E/e02 (enum
constant) and E/e04 (package parameter) against E/e03 (a formal, stamped).
Residue E/e01 (the function called from a continuous assignment: golden
evaluates the call, another cause).

## § pkgArrParamRefCopyFile738 (src/UhdmExporter.cpp, pass 538's deferred copy; switch R11U738_PKGARRFILE_OFF)

The copy of a package parameter's pattern that a module default `= pk::PR`
receives takes the reference's file with its line and column.  Pair F/f01 (the
package in an included file) against F/f02 (one file).

## § pkgFnLocalDimEnumBinds738 (src/TypeEmit.cpp, the package-function local array size; switch R11U738_PKGDIMENUM_OFF)

In the listing that keeps a package function's local unpacked size expression,
an enum-constant name binds the package's enum_const as a parameter name binds
the parameter's value.  Pair G/g02 against G/g03 (a parameter, bound by the
base); g01 (a module using the package), g04 (both kinds).  Residue G/g05 (a
module function: another cause).

## § macroDeclNetUseSiteOrder738 (src/EmitHelpers.h, collectNetOrder; switch R11U738_MACRONETORDER_OFF)

The definition listing's nets sort by location; a declaration written by a
macro expansion sorts at the expansion's use site (Surelog reads the
preprocessed text).  A raw macro-buffer location sorted after every file
location.  Grid tests/probe/r11u738repro/cases/K: a pasted name with an assign
(k01, k02 with an empty ifdef), a pasted name (k04), an argument name (k05),
a name written in the macro body (k06), two uses interleaved (k07), a nested
macro (k08), a wire (k09), a non-top module (k10); the control k03 (the same
declarations written out).

## Cause 3 of ibex_top, not taken

tools/probe/r11u738repro/cases/H: h13 (package `typedef logic [W-1:0] t_t`,
`leaf import p::*` with ports of t_t, instantiated by `dut import p::*`) and
h15 fail on it; h10 (the same module as top), h14 (no import) and the other
controls are equal on the base.  The definition listing's port typespec copy
of the instantiated importer keeps the operation where golden folds it; ours
folds it for a top module.  Not decoded further.

## Grid coverage

All cells run in both modes on the final binary; equal cells in
tests/probe/r11u738repro (LAW files), residues and the cause-3 cells in
tools/probe/r11u738repro.  With every switch of the pass off, every cell of
the pass in both modes and the rows ibex_cs_registers and ibex_top_tracing
(default) are byte-identical to the base binary.  The probe cases of the
neighbouring passes (431, 534, 538, 576, 602, 650, 690, 722, 725, 726, 734
with their verifiers, r10buvm8, 492, 93, 557: 1189 cases) are byte-identical
on the base and the final binary.

## Gate and content scan

Gate (stages probe, surelog, uhdm2rtlil; final binary): exit 0.  probe
regressions=0 (115 new cases, all EQUAL); surelog regressions=0, no mover;
uhdm2rtlil regressions=0, conversions=2 (ibex_cs_registers default and
testflags), as predicted.  The surelog stage was run; the svtests and
downstream stages were not (no target there; the macro net-order law can
reach sv-tests rows that declare nets through macros, toward equal).

Content scan against the base's control sweep: 115 new probe databases;
moved open rows ibex_top and ibex_top_tracing (both modes; keys not shared
with golden 11573 -> 11541 and 15295 -> 15263, every removed key one golden
lacks), and surelog Tnoc (both modes): 180 int_typespec and 180 ref_typespec
gained from § genLpConnValueAtDecl738, every one a key golden holds (golden's
keys ours lacks 758138 -> 757778, ours beyond golden unchanged).  No pair moved
away from golden.

## Predicted movers (written before the gate)

- uhdm2rtlil ibex_cs_registers default and testflags: CMP_NOTEQUAL ->
  STRICT_EQUAL (converts).
- uhdm2rtlil ibex_top, ibex_top_tracing, both modes: content changes, stay
  CMP_NOTEQUAL.
- Probe stage: the new cases of tests/probe/r11u738repro read equal; no other
  case moves.
- Surelog stage: § macroDeclNetUseSiteOrder738 can move rows whose modules
  declare nets through macros ahead of written declarations, toward equal;
  no row leaves equal.  regressions=0.
