# Pass 728, verifier (v11u728repro)

Base e13c3ad63 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch r11u728 is verified in its own worktree; the cells
are `dut.sv` files run by the campaign's cell runner in the default and the
elaborated (`-elabuhdm` / `--elabuhdm`) mode against Surelog's golden, judged
by verdict, by the object lists (kind, name, line, parent kind; keys above
golden's and the base's count) and by the order-free distance (the multiset of
dump lines, `id:N` normalised).

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § callArgPatParamClone728 | R11U728_ARGPATCLONE_OFF | ACCEPT-WITH-FIX (§ callArgCloneOneFormal728v) |
| § hpSelIdxSelectDecompile728 | R11U728_HPSELIDX_OFF | ACCEPT-WITH-FIX (§ hpSelIdxFoldedInst728v) |
| § caMemberMultiSelWholeFold728 | R11U728_MULTISELFOLD_OFF | ACCEPT-WITH-FIX (§ multiSelLrmValue728v) |
| § pkgPatCopyConcatFold728 | R11U728_COPYCATFOLD_OFF | ACCEPT |
| pkgElabCastMemberSize728 | R11U728_CASTMEMBERSIZE_OFF | REJECT: code and switch taken out, its cases moved under tools/probe/r11u728repro/cases/G |

uhdm2rtlil struct_param_member_bit_select still converts on the verified
binary (default STRICT_EQUAL 932 objects; the cell runner's `-elabuhdm` reading
is STRICT_NOTEQUAL fullname on the implementer's binary and on the verified one
alike; the gate's two modes are default and testflags). The row needs four
laws (each switched off alone loses it): ARGPATCLONE, HPSELIDX, MULTISELFOLD,
COPYCATFOLD; it does not need the cast law.

## The value question (§ caMemberMultiSelWholeFold728)

Golden writes, for a continuous assignment whose right side is two or more
selects of a member of a pattern-valued struct parameter, the WHOLE member's
constant, whatever the indices select (grid V, `Tab = {8'hA5, 8'h3C, 8'hF0,
8'h0F}`, a logic [3:0][7:0] member written as a concatenation):

| cell | read | Lhs | LRM value | golden (value / size / span) |
|---|---|---|---|---|
| v01 | `K.Tab[2][5]` | 1 | 1 | BIN:1 / 1 / the member value 3:31-3:59 |
| v02 | `K.Tab[2][0]` | 1 | 0 | BIN:1 / 1 |
| v03 | `K.Tab[0][1]` | 1 | 1 | BIN:1 / 1 |
| v04 | `K.Tab[0][7:0]` | 8 | 8'h0F | BIN:00001111 / 8 |
| v05 | `K.Tab[1][7:0]` | 8 | 8'hF0 | BIN:00001111 / 8 |
| v06 | `K.Tab[r][s]` | 1 | none (runtime) | BIN:1 / 1 |
| v07 | `K.Tab[r][5]` | 1 | none (runtime) | BIN:1 / 1 |
| v10 | `[2][5]` then `[1][7:4]` | 1, 4 | 1, 4'hF | ONE object BIN:1 / 1 for both cells |
| v12 | `[2][5]` then `[0][7]` | 1, 1 | 1, 0 | one object BIN:1 / 1 |
| v13 | `K.Tab[2][5]` | 64 | 1 | BIN:A53CF00F's 32 bits / 32 |
| v14 | `K.Tab[0][2:1]` | 2 | 2'b11 | BIN:11 / 2 |
| v20 | `K.Tab[2][5]`, member `32'hA53CF00F` | 1 | 1 | HEX:A53CF00F / 1 (decompile 32'hA53CF00F) |
| v21 | `K.Tab[0][0]`, member `32'h00000001` | 1 | 1 | HEX:00000001 / 1 |
| v22 | `K.Tab[0][1]`, member `32'h00000001` | 1 | 0 | HEX:00000001 / 1 |
| v23 | `K.Tab[3][3:0]`, hex member | 32 | 32'h5 | HEX:A53CF00F / 32 |
| v30 | `K.Tab[2][5]`, a bit member | 1 | 1 | BIN, the 32 bits / 32 |
| v31 | `K.Tab[0][0]`, bit member `{0,0,0,8'h01}` | 1 | 1 | BIN 0...01 / 32 |
| v32 | `K.Tab[0][0]`, bit member `p::C` | 1 | 1 | BIN 1010...1111 / 32 |

One object per member and instance, typed by the member's typespec, parented at
the last cell. The master's h03: instance `a` line 8 `K.Tab[2][5]` BIN:1/1 and
line 13 `K.Tab[1][7:4]` the same object (LRM 4'hF); instance `b` (override
`Tab: 32'h01020304`) HEX:01020304 with vpiSize 4 for both (LRM 0 and 4'h0);
runtime `{7'd0, K.Tab[r][s[2:0]]}` folds whole to BIN:00000001.

§ multiSelLrmValue728v (R11V728_LRMVALUE_OFF, ModuleEmit.cpp at the law's
predicate): before the law writes, every whole-right-side multi-select read of
the same member in the instance is collected in source order; golden's one
object is simulated through the law's own arms (truncation of a logic member,
the HEX size); the law fires only when that object, read at its own size, is
the LRM value (slang's constant evaluation of the right side as the assignment
converts it) of EVERY such read, and HEX digits fit the size. Fires on v01,
v03, v04, v08, v09, v11, v14, v15, v16, v21, v31, v41, v42, v43, v46; abstains
(the base's bytes for the member in that instance) on v02, v05, v06, v07, v10,
v12, v13, v20, v22, v23, v30, v32, v44. The row's `Cfg.Tab[2][5]` is decided by
value (BIN:1, LRM 1): it still converts.

## The master's items

1. h03 (golden / base / patched, order-free distance; golden's objects
   missing; objects beyond golden): implementer 4426 -> 4308 / 5301 -> 5125
   with two ref_typespec above golden and the base; verified 4426 -> 4406
   (666 -> 664; 76 -> 66) / 5301 -> 5265 (660 -> 658; 343 -> 333), no key
   above golden's and the base's in either mode. Every K.Tab multi-select
   read of h03 is non-LRM in some reader of its instance (line 13), so the
   fold abstains there; the hier_path renames abstain for module `ms`
   (pattern-valued K).
2. h01: the clone does not fire because every struct of h01 is 64 bits or
   fewer: the base's pkgElabCallFoldWide526 folds a package call of a
   struct of 64 bits or fewer to a UINT size-32 constant, so the law never
   sees the call (one-line neighbours of b01: Y y01 = b01 with an 8-bit member
   `a`: no fire; X y2..y5 renamed package, parameter, function, narrower `b`:
   fire). Golden keeps the call there when the builder writes a member of its
   result (y01) and folds it otherwise (y02: BIN, 44 bits). Keeping the call
   at 64 bits or fewer was built and measured: y01 converted, but y03 (an
   instance overriding the parameter by `p::C`) then kept the call without
   its clone (a `ref_obj 'C' ^func_call` above golden's and the base's count,
   distance 1075 -> 1076): withdrawn; the gap is a named abstention (Y y01,
   y03). Per call and argument (structs over 64 bits): one clone per call
   (C c02, two calls of one argument: equal), one copy per instance (c05,
   three instances; c07, a generate-for of three; c08, two modules: equal);
   a call of two formals (c03) wrote a flat clone for the second actual where
   golden writes tagged_patterns (three constants above both): fixed by §
   callArgCloneOneFormal728v (R11V728_ARGCOUNT_OFF), the law abstains on a
   call of more than one formal (c03 now the base's bytes).
3. h04: neither package-pattern law has its construct in h04. §
   pkgPatCopyConcatFold728 needs a module parameter defaulting to a package
   struct-pattern parameter (h04 has an unpacked-array default only, the
   implementer's abstention h01); the cast law needs a cast wider than 64 bits
   over a concatenation wider than 64 bits (the castCat4 arm); h04's casts are
   16 and 6 bits. Held-out grid K for the copy law (qualified, import, a
   parameter operand `{HI, 8'h3C, ...}`, a nested concatenation, five
   instances with overrides, a generate-for, two modules, a body localparam,
   a generate localparam, an interface): k01, k04, k05, k07, k08, k09, k11
   convert; k02, k03 equal on both; k06, k10 open on both, no key above.
   The cast law, held-out reader grid R (package `C` with
   `x: 256'({A, B})`, one line each): golden sizes the cast for a continuous
   assignment `p::C` (g02), a member read `p::C.x` (r06), a module function
   returning `p::C` (r02), a generate-if (r04), an interface (r08), a child
   module (r10); golden does NOT size it for `always_comb o = p::C` (r01), a
   body `localparam L = p::C` (r05) or an imported `C` read (r07). The law
   sized all three: r01 went from STRICT_EQUAL to CMP_FAIL (a break), r05 and
   r07 wrote a vpiSize 256 golden lacks. Its "module body reads it" clause is
   wider than golden on three one-line neighbours after two gates had already
   cut it twice; the boundary is not pinned: REJECTED. The row does not need
   it (CASTMEMBERSIZE off: still STRICT_EQUAL); pkg_param_cast_width loses
   its one-field move.
4. h02: golden names the instance-`a` (call-valued) hier_paths by the new rule
   and holds none in instance `b` (pattern-valued: folded). The elaborator
   clones the definition's hier_path, name and all, into each instance, so a
   renamed definition puts golden's name in instance `b` (15 keys above). §
   hpSelIdxFoldedInst728v (R11V728_HPINSTFOLD_OFF): the law abstains for a
   module when any instance's value of the root parameter is a pattern
   (followed through parameter names): h02 is now the base's bytes in both
   modes (1620 / 1420), no key above. Forms, held-out on a struct port (grid
   H, every one a one-line pair against h22's plain-name index): range h21,
   element h23, part select h24, binary over ranges h25 and with a literal
   operand h32, three indices h27, unpacked array element h30, first index
   h33, always_comb h34: all STRICT_EQUAL both modes; a binary over a bit
   select h26, a unary h28 and a two-level select h31 abstain (base's text);
   a concatenation index h29 is § concatIdxDecompile29's (equal on both).
   Call-valued root h11 converts; pattern-valued h12 is open (no key above).
5. I i03 / i04 (default and elaborated): the hier_path keys are gone (§
   hpSelIdxFoldedInst728v). The one key left, `constant '' 3:27
   ^operation`, is golden's: golden holds the call clone's constant (3:27
   under the clone operation of the package listing) and the module copy's
   operand, which golden's generate-scope fold re-parents at the
   cont_assign; ours holds the clone (golden's object, same parent chain
   package > param_assign D > func_call > operation) and the base's module
   copy operand unmoved (the fold abstains in generate scopes). No object
   golden lacks. J j03: `ref_typespec '' 0:0 ^constant` 4 / 4 / 5: the added
   one is under constant 3:60 under the clone operation 6:24 of the package
   listing (golden has exactly that object); golden's other three are
   elsewhere than the base's four: a key collision, no new object.
6. Copies: fold law one constant per instance (v41 five instances, one
   overriding by `p::E`; v42 a generate-for of three; v43 two modules, one
   importing; v46 two overrides by package parameters): all STRICT_EQUAL;
   v40 (overrides by pattern actuals) abstains (golden locates the constant
   at the actual's element). Clone law: item 2. Copy law: grid K.
7. pkg_param_cast_width and FuncStructVal: with the cast law rejected the
   pass leaves both rows' bytes alone (gate and content scan below).
8. Neighbours (passes 167, 232, 242, 557, 579, 643, 694, 707, 708, 710, 712,
   714, 715, 717, 719, 721; tests/ and tools/, r11u, v11u, r11v167): 2374
   cells, both modes, pristine against verified: 2367 byte-identical per
   mode; movers: r11u708 H h02, v11u708 U u10, u11 and landing m02 (all
   nearer: 566 -> 528, 5830 -> 5774, 1664 -> 1636, 5830 -> 5774 default;
   no key above, no golden object lost); r11u708 F f10, D d03 are rejected
   by slang on both binaries (exit 3; out of scope); r11v167 ts t05 exits 4
   on both, identical.
9. The implementer's B pairs rerun (both binaries, both modes): the clone,
   copy and multi-select pairs are kept where both cases still exist; the
   hier_path pairs on pattern-valued parameters (D d01..d08, d10) and the
   multi-select pairs whose values are not the LRM's (f02, f10..f14, i01,
   i02, i05, i06) no longer fire and moved to tools/probe/r11u728repro/cases
   (residues); the hier_path clauses are re-proven on one-line port pairs
   (grid H) and the fold's on grid V. CLAUSES (both directories) carry the
   result.
10. Switch-off identity (195 cells, both modes: every case of the pass, the
   master's cells, my grids, the suite row): `R11U728_OFF=1` gives the
   pristine binary's bytes on 390 / 390; `R11V728_OFF=1` gives the
   implementer's binary's bytes with `R11U728_CASTMEMBERSIZE_OFF=1` (the
   rejected law) on 372 / 372 (the earlier 186-cell set). Suite rows holding
   the constructs (grep through fence.py over both suites' sources): 27 files
   with a two-index member select, 30 with a package call of a parameter, 81
   with a cast of a concatenation: by the gate and the content scan.

## Grid axes and what all cells share

Varied: the selected bits against the member's low bits, constant against
runtime indices, the Lhs width (1, 2, 8, 32, 64), logic / bit / HEX-written
members, one and two reads per instance and their order, instances (1, 2, 3,
5), overrides (package parameter, pattern actual), generate-for, two modules,
import against qualified, ports against parameters, call-valued against
pattern-valued parameters, index forms (range, element, part select,
binaries, unary, concatenation, unpacked element, two-level), the reader of a
package parameter (assign, always_comb, function, generate, interface,
child module, localparam, import), struct width (44 against 80 bits), one
against two formals. Shared by every cell: one source file, packed structs,
continuous assignments (always_comb only in h34, r01), sized literals.

## Fixes (switch, pair or residue)

- § multiSelLrmValue728v, R11V728_LRMVALUE_OFF (ModuleEmit.cpp).
- § hpSelIdxFoldedInst728v, R11V728_HPINSTFOLD_OFF (ExprEmit.cpp; pair H
  h11 / h12).
- § callArgCloneOneFormal728v, R11V728_ARGCOUNT_OFF (ExprEmit.cpp; residue C
  c03).
- pkgElabCastMemberSize728 removed (ExprEmit.cpp block, ParamEmit.cpp's two
  `curPkgParam728` lines, LawState.h's `curPkgParam728` /
  `pkgParamBodyRead728`).

## Surelog against the LRM (internal record, nothing filed)

    package p;
      typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
      localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
    endpackage
    module m #(parameter p::cfg_t K = p::C) (output logic o);
      assign o = K.Tab[2][0];
    endmodule

Surelog v1.96 writes the elaborated cont_assign's right side as `constant`
BIN:1, vpiSize 1, decompile `1`, at the member value's span (3:31-3:59),
typed by the member's logic_typespec. LRM 1800-2017 7.4.5 / 11.5.1: `K.Tab[2]`
is 8'h3C and its bit 0 is 0. A runtime index (`K.Tab[r][s]`) folds to the same
constant (11.5.1: not a constant expression). The value is the whole member's
low bit (decodeHierPath pushes no index for a var_select element).

## Residues (first differing object)

- V v02 v05 v06 v07 v10 v12 v13 v20 v22 v23 v30 v32 v44: the elaborated
  cont_assign's right side (golden's non-LRM constant; ours the base's
  hier_path).
- V v40: instance b/c, golden's constant at the override's element.
- V v45: a body localparam copy of the parameter.
- H h12: the definition's hier_path name (golden renames; the law abstains
  for a module with a pattern-valued instance); h26, h28, h31: the name.
- C c03 (two formals), c04, c06, c09, c11 (the module copies' trees), K k06,
  k10: not this pass's first difference except where named.
- Y y01..y08: the package call of a struct of 64 bits or fewer.
- R r00..r10: the rejected cast law's reader grid (r03 is rejected by
  Surelog: ERR:EL0514).
- The implementer's moved cases: tools/probe/r11u728repro/cases D d01..d03,
  d06..d08, d10; F f02, f10..f14; G (all); I i01, i02, i05, i06.

## Gate prediction (written before the gate)

- probe: regressions=0, conversions=0, the new cases of both directories
  only-fresh.
- surelog: regressions=0, no mover (FuncStructVal and pkg_param_cast_width
  keep their bytes now that the cast law is out).
- uhdm2rtlil: regressions=0, conversions=2 (struct_param_member_bit_select,
  default and testflags).
- svtests: regressions=0, no mover.

## Gate and content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0:

- probe: EQUAL=52185 NOT_EQUAL=612 SLANG_FAIL=1 STRICT_NOTEQUAL=2210;
  `regressions=0 conversions=0 changes=0 only-fresh=60 only-committed=0`
  (the 60 are this pass's cases under tests/probe, all EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`:
  struct_param_member_bit_select default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL.
- svtests: EQUAL=1791 DIFFERENT=168; `regressions=0 conversions=0 changes=0`.

As predicted. Content scan against the base's control sweep: content moved
in 62 rows: the 60 new probe cases and struct_param_member_bit_select in
both modes; every other row reads STRICT_EQUAL to the control (two
RAW_STRICT_EQUAL: a probe case of pass 123 and an sv-tests row, the same as
the control). FuncStructVal and pkg_param_cast_width did not move.

No independent verifier other than this one ran on the fixes of this pass.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 723 to 727
(one conflict, in src/law/LawState.h: both sides appended a block; both
kept). The landing binary against the head's binary, default mode and
elaborated mode, on the four held-out cells (`landing/`) and the first
B pair of every law (ten cells): every run exits 0, both tools accept
every cell in both modes, no cell is further from golden, no key stands
above golden's and the base's count, no golden object the base holds is
lost.

| cell | default: distance base to landing | elaborated |
|---|---|---|
| landing/h01_call_argument_clones | 4577 to 4577 (the base's bytes) | 3795 to 3795 (the base's bytes) |
| landing/h02_hier_path_index_forms | 1620 to 1620 (the base's bytes) | 1420 to 1420 (the base's bytes) |
| landing/h03_multi_select_reads | 4426 to 4406 | 5301 to 5265 |
| landing/h04_package_pattern_concats_and_casts | 1787 to 1787 (the base's bytes) | 1834 to 1834 (the base's bytes) |

h01 holds structs of 64 bits or fewer (residue Y: an older fold takes
the call), h02 a pattern-valued instance beside the call-valued one
(hpSelIdxFoldedInst728v abstains for the module), h04 neither construct
of the package-pattern law. Of the ten pair cells six convert in the
default mode and four in the elaborated mode (two more read
STRICT_NOTEQUAL fullname there, from CMP_FAIL), one is equal before and
after, the others are nearer or the base's bytes.

The pass's own 181 cells (tests/ and tools/, both pass directories) on
the landing binary against the verified binary of the old base, both
modes: 174 give the verified binary's bytes; seven are nearer golden on
the head (r11u728repro E e01, e02, e03, e05, e07, e08 and v11u728repro
R r07: the passes landed since the base moved them; E e02 reads
STRICT_EQUAL there), none further, no key above, none lost.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Conversions: uhdm2rtlil
struct_param_member_bit_select in the default mode and with the test's
flags (CMP_NOTEQUAL to CMP_EQUAL); its downstream row goes from
DIVERGENT to IDENTICAL. The 60 new probe cases read EQUAL. Content scan
against the control sweep of the head: content moved in the converted
row (both modes) and nowhere else; the 60 new cases are the only rows
the control does not hold.
