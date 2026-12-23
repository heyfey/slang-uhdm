# Pass 713, verifier (v11u713repro)

Implementer: tools/probe/r11u713repro (three laws on the `$unit` listing of
a typedef of a named typedef with packed dimensions, `typedef ele_t [1:0]
sh_t;`).  Base 1a0c01de6 (Surelog and UHDM v1.96).  Direction in every
column: golden / base / patched.

## Verdict per law

| Law | Verdict |
|---|---|
| § unitNamedDimsSpanElab713 (R11U713_NDSPAN_OFF) | ACCEPT-WITH-FIX: four fixes of this pass's verifier (below), each under its own switch |
| § unitNamedDimsElemBindsListing713 (R11U713_NDELEM_OFF) | ACCEPT (abstentions are gaps: golden binds the listing in a `wire`, a port and a generate block too) |
| § unitNamedDimsUnpackedNoNetType713 (R11U713_NDNETTYPE_OFF) | ACCEPT |

The target row typedef_packed_alias_elem_dyn_row_select writes the
implementer's bytes on the verified binary in both modes (md5 equal to the
implementer's final binary's output), so it still converts.

## What broke, and the fixes (src/UhdmExporter.cpp, inside the span law)

All four were cells where the span law wrote a listing span neither golden
nor the base writes.

1. § unitNamedDimsSpanUnitUse713v (`R11V713_UNITUSE_OFF`).  The master's
   cell w02: golden places the listing at the `$unit` function's FORMAL
   (4:37-4:42), the base at the child's port (7:20), the law at the top's
   port (13:19, a new key).  Pairs (cases W): a `$unit` use decides golden's
   span before any module signal, also a function never called (a02 module
   use only 8:19, a03 the uncalled function's formal 3:37), its return type
   (a04 3:20), a local (a07 4:3), a function after the modules (a06 12:37),
   a task formal (b11), a `$unit` class's method formal (b08 4:26; a class
   PROPERTY does not, b03 stays at the module use), a `$unit` parameter or
   localparam (b05 3:11, b09 3:12; a `$unit` VARIABLE does not, b06), a
   `$unit` struct member (a05 3:25, b07 after the modules 12:25) and a plain
   alias typedef (b04 3:9); a typedef of the same named-dims form over it
   does not (b10).  Which of several `$unit` uses wins is not modelled
   (a00/w02: the formal 4:37 over the return 4:20 and the earlier struct
   member 3:25): the law abstains whenever a `$unit` subroutine, class
   method, parameter or typedef (other than the named-dims form) names the
   typedef; the base's span stays (a residue, not further than the base).
   A package that names a `$unit` type is illegal for slang (b01, b02 not
   kept).
2. § unitNamedDimsEndModulesOnly713v (`R11V713_ENDMODONLY_OFF`).  The end
   writer read interfaces and programs in name order: v08/v15 (an
   interface `zbus` sorting after `top`) wrote 8:3-4:13 where golden
   writes 8:3-8:14; v19/v21 (a program) likewise.  Golden: only a MODULE's
   unpacked declarator moves the end (v15 against v16, v21 against v22:
   the keyword alone); when the FIRST use is an interface's or a program's
   declarator with unpacked dimensions its own end stands unless a module
   declarator moves it (N n05 4:3-4:13, v27, v28 with two dimensions ends
   at the first, v29 a program; v30 a dimension-less one keeps 4:3-4:7;
   v17 a later module's declarator wins).
3. § unitNamedDimsDynUse713v (`R11V713_DYNUSE_OFF`).  A gap closed: a
   queue, dynamic or associative array of the typedef is a use like a
   fixed-size one (v18 queue first 4:3-4:14, against v20 `logic [7:0] dq
   [$]`; v11 queue 5:14, v12 dynamic 5:13, v23 associative 5:16 end; v25 a
   later fixed-size one wins).  The base and the implementer's law wrote
   the type token only.
4. § unitNamedDimsSpanLogicOnly713v (`R11V713_LOGICONLY_OFF`).  Over a
   `bit` element typedef (N n16, n17, n22, n23) golden's listing is a
   packed_array_typespec from the typedef's own start to the moved end
   (2:9-4:13); the law wrote a bit_typespec at the use's start (4:3-4:13),
   a new key (idnew=1).  The law fires on a logic_typespec listing only
   (n04 against n16, the base keyword alone); the bit listing is a residue
   of an older cause (its kind).

Switch-off identity of the fixes: each `R11V713_*_OFF` alone gives the
implementer's final binary's bytes in exactly its own cells (UNITUSE 28
cell-modes, ENDMODONLY 8, DYNUSE 8, LOGICONLY 8) and changes no other.

## The master's items (default mode; the elaborated mode reads alike)

1. w02: golden 4:37-4:42 (the `$unit` function formal) / base 7:20-7:25 /
   implementer 13:19-13:24 (idnew 1) / verified 7:20-7:25 (the base's
   bytes, pn=SAME, idnew 0).  The struct member alone (a05) and the
   function alone (a01, a03) each decide golden's span; with both the
   formal wins (a00).
2. w03 `tri_t`: golden 11:5-9:20 (start the generate block's `loc [2]`,
   end `rng [0:N-1]` in `cell_m`) / base 5:3-5:8 / verified 5:3-5:8 (the
   generate abstention).  Distance 746 -> 399.  Not equal: the generate
   abstention of the span law and of the element law (5 `tri_t` clones
   under logic_var where golden binds the listing), and the elaborated
   bit_select constants (an older cause).  w04: `Line` 17:3-17:17,
   `Block` 18:3-18:16 golden = verified (base 9:46-9:50, 7:9-7:19): the
   chain's second level holds.  Distance 372 -> 171.  Not equal: the
   multi-clone graph of `Block` over `Line` (golden `Path` copies under
   ref_typespec, ours parentless), the package `pk::full_t` element copy
   (N n03 ground), duplicated elaborated cont_assigns (older causes).
3. w01 STRICT_EQUAL both modes, also with the parent-comparing strict
   comparator.  `pair_t` 28:3-28:18: start the top's `late [2]` (the top's
   own signals before the instance `m0` that stands first in the source),
   end its own declarator (no later module by name holds one: aaa 14 <
   top 28 by name).  `word_t` 29:3-6:18: start the top's `tail [2]`, end
   `zzz`'s `keep [3]` (name order aaa, mmm, top, zzz: the last module by
   name).  Held-out shapes (cases V): first use two levels down (v01
   4:3-4:13 equal), a child shared by two parents (v02 equal, depth-first
   reaches `cc` through `aa` before `bb`'s own signal), a definition
   instantiated only in an untaken generate branch holds the last
   declarator by name (v03 10:3-4:14 equal: it moves the end), a use only
   in a generate block (v04 golden 5:5-5:9, the base's bytes kept), a
   parameterised dimension (v05 equal), an `input sh_t pin [2]` ANSI port
   with unpacked dimensions in the last module by name does not move the
   end (v06, golden 13:3-13:14 = verified), two typedefs on one line (v24
   equal), two declarators in one declaration (v07 equal).
4. § unitNamedDimsElemBindsListing713: golden binds ONE `pair_t` and ONE
   `word_t` object from every element in w01 (idlist: one logic_typespec
   each, parent none in both modes); the base wrote three clones each under
   logic_var; the verified file holds the one object, no clone left, no
   unreached or parentless addition (lcobjects: unr_new 0, idnew 0).  The
   abstentions: golden binds the listing in a `wire` (r11u n05), a port
   (n10, c20) and a generate block (n07, n11; V-N n06, n12): gaps, named
   residues; the interface declarator (n05 of this grid) binds the listing
   in both.
5. § unitNamedDimsUnpackedNoNetType713 (cases N, 36 cells = logic / bit /
   reg element x plain / `var` x packed / `[2]` x module / interface /
   generate, both modes): module `[2]` plain: golden none / base 36 (48 for
   reg) / verified none (n04, n28); `var` forms already none; interface:
   golden none, base and verified 36/48 (the h02 residue, also the packed
   interface cells n02, n08, n26, n32 on the base); generate blocks print
   no definition net; bit: none everywhere.  The law adds no value anywhere.
6. B pairs of the implementer and pass 695: all 39 implementer cases
   STRICT_EQUAL in both modes on the verified binary; the implementer's
   residues read as before or nearer; r11u695 tests (18) and v11u695 tests
   (24) unchanged (pn=SAME, equal); r11u695 tools: u02, u03, u05 convert
   (STRICT_EQUAL both modes), the 20 others byte-identical to the base;
   v11u695 tools (30, the cases behind that verifier's abstentions) all
   byte-identical to the base in both modes (sp_v05_interface is illegal
   for Surelog in the elaborated mode, as before).
7. Switch-off identity over 250 cells x 2 modes (the pass's, the master's,
   pass 695's and this grid): `R11U713_OFF` and the three implementer
   switches together give the base's bytes in 500 of 500; `R11V713_OFF`
   gives the implementer's bytes in 500 of 500; exit status 0 for all 15
   binary runs of every cell-mode.  Suite rows whose sources hold a `$unit`
   typedef of a named type with packed dimensions (paths through the fence
   first): 4 files, 3 rows (HierBitSlice is SLANG_REJECT; arrays03 is
   byte-identical under every switch; typedef_packed_alias_elem_dyn_row_select:
   all off = base, `R11V713_OFF` = verified = implementer, each implementer
   switch alone a distinct database), sv-tests 0.

## Grid (held-out, cases W, V, N; master's M)

Axes: where the `$unit` use stands (function formal, return, local, task,
class method, class property, parameter, localparam, variable, struct
member, alias typedef, named-dims typedef, package: illegal); definition
kind of the declarator (module, interface, program, uninstantiated
module); array kind (fixed, queue, dynamic, associative, packed-on-packed);
depth (top, child, grandchild, shared child); generate; dimensions (one,
two, parameterised); element base (logic, bit, reg); `var`; one or two
typedefs; declarators per declaration.  What every cell shares: one file,
one top (two tops is the implementer's abstention c48), ANSI headers, the
typedefs at the top of the file (b07 and a06 put a use after the modules).

Coverage over every cell of the pass, the master's and pass 695 (both
modes): 258 listings where golden's span differs from the base's; the
verified binary writes golden's in 164; a span that is neither golden's
nor the base's: 0.  lcobjects over 514
cell-modes: no FLAG, idnew 0, no cell further from golden than the base by
the order-free distance.  Equal cases: tests/probe/v11u713repro/cases (31
cells, STRICT_EQUAL both modes); residues: tools/probe/v11u713repro/cases
(55 cells).

## Residues (ranked by what they hold)

- `$unit`-use precedence (W a00, a01, a03..a07, b04, b05, b07..b09, b11, M
  w02): golden's span is the `$unit` use; the law abstains.
- generate blocks (V v04, M w03; N n06, n12): span and element clone.
- interface definition net type 36/48 (N n02, n05, n08, n11, n26, n29,
  n32, n35; r11u h02).
- `bit` element typedef listing kind (N n13..n24).
- a `wire` and a port keep the element clone (r11u N n05, n10, U c20).
- queue element variable kind (V v11, v18, v25: logic_var against our
  packed_array_var), unrelated to the listing.

## Predicted movers (written before the gate)

probe: only-fresh = the implementer's 39 and this verifier's 31 cases, all
EQUAL; no conversion, no regression.  surelog: none (HierBitSlice is
SLANG_REJECT).  uhdm2rtlil: typedef_packed_alias_elem_dyn_row_select
converts in default and testflags, nothing else.  svtests: none (no
sv-tests source holds a `$unit` typedef of a named type with packed
dimensions).  Content scan: those 70 probe cases and the two databases of
the converted row; nothing else.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests): exit 0

- probe: `regressions=0 conversions=0 changes=0 only-fresh=70 only-committed=0` (the 39 + 31 new cases, all EQUAL)
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`: typedef_packed_alias_elem_dyn_row_select default and testflags, CMP_NOTEQUAL -> CMP_EQUAL (strict: equal)
- svtests: `regressions=0 conversions=0 changes=0` (the one TIMEOUT row and Surelog's Google timeout are the baseline's and the control's own)

Movers as predicted.  Content scan against the base's control sweep: 70
ONLY_SWEEP (the new cases), the converted row's two databases, one
RAW_STRICT_EQUAL probe pair (r11u123canon t07: the base and the verified
binary write the same bytes; a control-binary difference, as the
implementer found), and 156 sv-tests UVM rows NOT_EQUAL: the harness reads
UVM from the worktree's own Surelog checkout, so `__FILE__` embeds the
worktree's path; a spread sample of 10 run with the BASE binary on the
row's own command line reads STRICT_EQUAL (`--canon-fullname 2`) against
the gate's database in all 10.  No open row's content moved; no
uhdm2rtlil row's bytes moved while its verdict stayed not equal.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 711 (the
sources applied without a conflict), built in the main tree,
against the binary of that head. Four held-out cells (`landing/`)
and the fourteen cases of the seven clause pairs, default and
`-elabuhdm`: every run exits 0, no cell is further from golden
than the base by order-free distance, none holds fewer of golden's
objects or more objects beyond golden, no key stands above
golden's count, no new object is unreached or without a parent.
Distance of the dumps to golden (base to patched; objects beyond
golden), default mode (the elaborated mode reads alike):

| cell | distance | verdict |
|---|---|---|
| w01 two typedefs of the kind, four definitions whose name order differs from the instance order, declarators after an instance in the top | 530 to 72 (80 to 12) | CMP_FAIL to STRICT_EQUAL |
| w02 the typedef used by a `$unit` struct and a `$unit` function before any module, ANSI ports only | 222 to 222 (30) | CMP_FAIL, the base's bytes |
| w03 an interface, two unpacked dimensions, a parameterised range, a declarator in a generate-for, two instances | 746 to 399 (114 to 59) | CMP_FAIL |
| w04 three typedefs in a chain, a package typedef of the same form, the top sorting after its child | 372 to 171 (63 to 33) | CMP_FAIL |

w02 is the cell on which the implementer's binary wrote the
listing at a span neither golden nor the base has; the law
abstains there now (§ unitNamedDimsSpanUnitUse713v). The clause
pairs read as the laws state.

### The landing gate

Full gate on the landing binary (one gate for this pass and pass
712, which was verified at the same time; the binary holds both):
exit 0, regressions=0 on all five stages. Movers of this pass:
uhdm2rtlil typedef_packed_alias_elem_dyn_row_select converts
(default and testflags); 70 new probe cases, all EQUAL; Surelog,
the downstream stage and sv-tests: no mover. Content scan against
the sweep of the previous head: the row's two databases and the
new cases of this pass; the other rows it lists are pass 712's.
