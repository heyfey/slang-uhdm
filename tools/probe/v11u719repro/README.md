# v11u719repro: verifier of pass 719

Base f56c573e8 (`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`,
Surelog and UHDM v1.96). The implementer's patch was applied uncommitted in
the same worktree. Rebuilt from its sources (six comments edited after its
freeze) the binary has the implementer's md5 exactly (4736214c...), so its
numbers were reproduced on its own bytes.

## Verdict per law

| Law | Verdict | What changed |
|---|---|---|
| § unitAliasTdAtBaseClone719 | ACCEPT-WITH-FIX | a nettype over a nettype binds the immediate nettype (§ unitNettypeOfNettype719v); a port of a nettype net binds the copy in both views and every instance (§ unitNettypePortTd719v); an anonymous struct member inside the copy is named by the alias (§ unitAliasNestedMemberName719v); a net with unpacked dimensions keeps the base's binding (§ unitNettypeArrayAbstain719v) |
| § clsAggTfArgLastWriter719 | ACCEPT | clause table rewritten with one-property pairs; the abstention on a scoped (`C::T`) formal anywhere is named |
| § scopedVecTdPortPaVar719 | ACCEPT-WITH-FIX | the leaf must be WRITTEN as a ranged integer vector (§ scopedVecLeafRanged719v): an alias leaf (P/p05) was further from golden than the base |
| § scopedVecTdPortTsShared719 | ACCEPT | unchanged; the master's u04 surplus is its named residue (e15, e18, e19) |

ClassAliasScopeType and foreach_typeparam_packed_array_elems: see the gate
section (both modes).

## The master's items

1. **u01** (both modes; golden / base / patched). The two keys:
   `struct_typespec 'pa_t' 2:11 ^-` is not a new object: the base writes the
   same object, also without a parent, at the alias's own span 13:9; the law
   moves its span to golden's 2:11. Every single-top packed `$unit` struct
   listing is unparented in the base (r11u719 D/d15: the base's `T` and
   `alias_t` both `^-`, golden's both `^design`); the packed residue
   (d04, d13, d17) is where this stands. `struct_typespec 'us_t' 5:9 ^design`
   is golden's `us_t` (6:36 there): the base wrote NO `us_t` at all (the
   nettypes `n1_t`, then `n3_t`, renamed its listing); the copy keeps the
   declaration span because the base moves no `$unit` struct to a subroutine
   formal anywhere (control U/u05b: golden 3:35, base 1:9, unmoved by the
   pass). The alias of an alias (`a2_t`) binds `a1_t`, as golden; the
   nettype over a nettype (`n3_t`) is golden's after the verifier fix. Order-free
   distance 406 to 74 (implementer's 76), golden's objects missing 57 to 9,
   objects beyond golden 14 to 3, identical in both modes. The nine still
   missing: three assignment-pattern operations, three unparented
   ref_typespecs (other causes), the parents of `pa_t` and of golden's
   unparented `pk::ps_t` (packed residue), `us_t`'s span (formal move).
2. **u04**: the two range constants above golden (36 / 8 / 38) belong to
   the two `logic_typespec 'p::data_t' ^-` clones of law 18 that bind the
   ELEMENT of the definition-view ports `di` and `dq` of `leaf`
   (`p::data_t [W-1:0]`, a parameter-dependent dimension in a non-top
   definition). The base writes four such clones (all four ports of `leaf`);
   the pass removes the two with constant dimensions and keeps these two:
   the implementer's residue e15 / e18 / e19, nothing else (the per-variable
   copies: golden 34 `data_t`, patched 34; the strict `type` difference is
   the first of these two, #29). Per-variable means one copy per variable
   and view, as golden: `t0, t1` get one each.
3. **u03**: per port, both modes, the object kinds and element bindings of
   d1, y1, d2, y2, io1 (logic vector leaf; `inout wire` included) equal
   golden; b1 / yb (bit leaf), s1 / ys (struct), e1 / ye (enum), w1 / yw
   (bare after import), plain / yplain (scalar port), local_v, the function
   `swap` (return a packed_array_var where golden writes a logic_var) and the
   interface ports di / dq (golden packed_array_var, ours logic_net) are
   byte-for-byte the base's. Order-free 841 to 406 (default), 804 to 359
   (elaborated); no key lost, none above.
4. **u02**: the class typedef `T` stays at 2:11 where golden writes 18:30
   (the task's `output T t`, the last own-class formal): the class `Other`'s
   formal `Base#(4)::T` is a scoped writer, which poisons every typedef
   named `T` (the pass-146 writer machinery) and the law abstains (base
   bytes). Without `Other` (K/k19) the law writes 18:30 as golden. `U`
   moves to 25:25 (golden) and `D` to 34:28 (golden). The remaining
   STRICT_NOTEQUAL (line) is `T`'s span. "Last" is source order, not name
   order (K/k24 against k03), a task output, a constructor, a `ref` and an
   unpacked-array formal count (k04, k05, k17, k08), a return type does not
   (k02), a derived class's formal does not (k06, k12, k18), a nested
   class's does not (k23); a specialization `C#(4)::T` or a module
   function's `C::T` does not in golden (k20, k22) but another class's
   `C::T` does (k07): all three abstain (base bytes), named.
5. **The three old probe conversions**: every case of r11u153verify and
   r11u237repro (tests and tools, 244 cases, both modes): only
   ct/m01_packed_member_arg, CU/u04 and CU/u08 move, each from
   STRICT_NOTEQUAL line to STRICT_EQUAL (the class struct formal of the
   law); none further.
6. **Law 18**: portVecTdElemClone18 has no pass directory; its cases are
   those of r10earl_repro and r11u180repro (173 cases, both modes): no
   mover.
7. **The B pairs**: of the implementer's 23 pairs, 15 vary more than one
   property (source diff 4 to 13 lines) and several do not show a golden
   boundary (b15 / b16: the class in a module and in a package both move).
   r11u719repro/CLAUSES now holds one-property pairs (most of them the
   verifier's held-out cells, one line apart); e01/e04, e05/e01 and e08/e04
   are kept.
8. **Switch-off identity**: see the section below.
9. **The gate and the scan**: see below.

## Fixes (switches; pairs in CLAUSES)

- **§ scopedVecLeafRanged719v** (`R11V719_VECLEAF_OFF`, ModuleEmit.cpp,
  the port arm). The implementer's predicate read "package vector typedef"
  but the code took any package typedef leaf. An alias leaf
  (`typedef byte8 b8alias`, P/p05) gave a packed_array_var with a copy named
  `b8alias` where golden writes a logic_var with the dimensions dropped bound
  to the listing: the order-free and object distances were further than the
  base (idnew 13). A scalar leaf (`typedef logic one`, P/p03) left a key
  above golden and base (`q::one ^package` 2 against 1 / 1). Both come from
  the body-declaration path the law reuses (P2/q05b, q03b: the base writes
  the same defects for the body variable). Now the leaf must be written
  `logic|reg|bit [..]`; p05 and p03 keep law 4 only and are nearer than the
  base (58 to 26, 136 to 78 dump lines, no key above).
- **§ unitNettypeOfNettype719v** (`R11V719_NTNT_OFF`, UhdmExporter.cpp).
  `nettype n1_t n2_t`: golden's alias reference binds `n1_t`'s copy; the
  law bound the data type at the end (`us_t`). U/u15 converts (the pair
  u15 / u31 shows the boundary).
- **§ unitNettypePortTd719v** (`R11V719_NTPORT_OFF`, ModuleEmit.cpp:
  emitPorts, the elaborated instance port and the deferred drain). A port
  `input n1_t i` bound the struct listing in both views (the base had
  renamed that listing to the nettype, so its name was golden's by
  accident). U/u16 and U/u34 (generate-for of two, three nettypes) convert.
- **§ unitAliasNestedMemberName719v** (`R11V719_NESTREN_OFF`,
  UhdmExporter.cpp). An anonymous struct member type is cloned with the copy;
  golden names its references `a1_t.s.x`, the law left `us_t.s.x`
  (U/u19 converts).
- **§ unitNettypeArrayAbstain719v** (`R11V719_NTARRAY_OFF`, ModuleEmit.cpp).
  A net of the nettype with unpacked dimensions: the law replaced its array
  typespec by the copy, which then was re-parented at the element's
  struct_var (a parent golden does not write, U/u36). The law now keeps the
  base's binding there (u36 stays CMP_FAIL, nearer than the base).

## Held-out grids (tests/probe/v11u719repro/cases, residues under cases here)

Axes: alias depth (1 to 3), union, package base (plain, imported bare,
parameter-dependent bound), named and anonymous member types, the alias in a
port, a module function, a struct member, a class property, an interface,
a generate-for and generate-if, two tops, two aliases of one base; nettypes
over a struct, an alias, a nettype, a nettype of a nettype of a nettype,
child ports in two instances and in a generate-for, inout, unpacked array
nets; class typedefs written by a constructor, a task output, a `ref`, an
unpacked array formal, two formals, a default argument, a derived class, a
nested class, another class (`C::T`, `C#(4)::T`), a module function, an
interface class home, a vector typedef; scoped ports with signed, scalar,
multi-dimensional, alias and parameter-dependent leaves, two declarators,
`var`, `wire`, non-ANSI, a default value, descending and ascending ranges,
a program, `inout`, a generate-if and generate-for child, a parameterized
top and child, a body local beside, an interface port, a function.

| Grid | cells | equal both modes (patched) | of them not equal on the base |
|---|---|---|---|
| U (law 1 and fixes) | 36 | 30 | 27 |
| K (law 2) | 30 | 25 | 22 |
| P (laws 3, 4, fix) | 29 | 17 | 16 |
| implementer's tests | 58 | 58 | 43 |

Every cell was run in both modes with the exit status of our binary
checked (switch-off run below: no non-zero exit anywhere). Residues (all
nearer than the base or byte-equal to it): U/u05 (formal move), u35 (union
nettype re-parented at a port net, base's), u36 (abstention), u30 and u37
(controls); K/k07, k19, k20, k22, k11 (scoped writers, out-of-body);
P/p03, p05 (fix abstention), p06 (parameter-dependent leaf: the body path's
own `type`, P2/q06b on the base), p09 (`input wire`, e11), p11 (default
value), p21 (e18), p23 (interface port), p24 (function form: two surplus
copies are the base's function path).

## Switch-off identity

600 cases (the implementer's 83, the verifier's 97, the master's four
cells, the 417 cases of items 5 and 6), both modes, 1200 cells, 15
configurations each: `R11U719_OFF=1` gives the base's bytes on all 1200;
the four implementer switches set together give the base's bytes on all
1200; `R11V719_OFF=1` gives the implementer's binary's bytes on all 1200.
Cells each switch alone changes against the verified binary: UNITALIASTD
114, CLSAGGARG 98, SCOPEDVECPORT 72, SCOPEDVECPORTTS 78, VECLEAF 4, NTNT 8,
NTPORT 6, NESTREN 2, NTARRAY 2. The verified binary differs from the
implementer's on 18 cells only (u01, P/p03, p05, U/u15, u16, u19, u34,
u35, u36; both modes), none of the implementer's or the old passes' cases.
No run exited non-zero where the base wrote a database (12 cells are slang
rejections for every binary). Suite rows holding the constructs (files:
Surelog 3 nettype, 6 class with struct typedef, 5 scoped vector port, 13
file-level alias; uhdm2rtlil 2, 1, 76, 34; sv-tests 2, 0, 0, 21) are
judged by the gate and the content scan.

## Gate

Predicted movers (written before the run): Surelog ClassAliasScopeType and
uhdm2rtlil foreach_typeparam_packed_array_elems convert in both modes;
probe conversions r11u153verify ct/m01_packed_member_arg, r11u237repro
CU/u04 and CU/u08; the new cases of both pass directories only-fresh
(58 + 72); no sv-tests verdict moves (its files hold two nettype files and
21 file-level aliases, no class struct typedef with a method formal and no
scoped vector port); content may move in those sv-tests rows and in the
uhdm2rtlil rows with a scoped vector port.

Result on the verified binary (stages probe, surelog, uhdm2rtlil,
svtests; exit status 0):

    probe:      regressions=0 conversions=3 changes=0 only-fresh=130 only-committed=0
    surelog:    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The movers are exactly the predicted ones: r11u153verify
ct/m01_packed_member_arg, r11u237repro CU/u04 and CU/u08 (STRICT_NOTEQUAL
line to EQUAL), ClassAliasScopeType and foreach_typeparam_packed_array_elems
(CMP_NOTEQUAL to CMP_EQUAL, default and testflags); only-fresh = the 58 + 72
new cases.

Content scan against the control sweep of f56c573e8 (139 rows moved):
the 130 new cases (ONLY_SWEEP), the 3 probe conversions, the 4 suite
conversion pairs, and:

| Row | Scan | Reading |
|---|---|---|
| sv-tests hdlconvertor_std2017_p94 | NOT_EQUAL | the LRM nettype example (two nettypes over class-specialization typedefs, `$unit` nets): run as a cell, order-free distance 179 to 9 (default) and 187 to 9 (elaborated), golden's objects missing 29 to 2, beyond golden 4 to 1, no new key; the copies, their alias references and both nets now read as golden's; the remaining difference is the class typedef `MyBaseType`'s alias reference and span (untouched by the pass); stays DIFFERENT |
| sv-tests hdlconvertor_std2012_p58 | NOT_EQUAL | the same source reformatted: the same numbers |
| sv-tests tnoc | RAW_STRICT_EQUAL | listed in six of the master's last seven landing scans; not this pass |
| probe r11u123canon arms/t07_nested_struct_dag16 | RAW_STRICT_EQUAL | known (the implementer's scan); base and verified binary write identical bytes here (twice each), no pass-719 trace fires |

No uhdm2rtlil row moved in bytes while staying not equal: a downstream
verdict can move only on foreach_typeparam_packed_array_elems (converted).

Slips: none in the delivered tree. A first build failed on a compile error
of the verifier's own edit (fixed before any measurement); an
elaborated-port edit was first put in the interface-instance emitter by
mistake, measured as not reached, and reverted before the verified build.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 714 to 718 and
720 (`src/law/LawState.h` merged by hand: every pass's block is
present), against that head's binary. Four held-out cells
(`landing/u01` to `u04`) and the 16 cases of the eight clause
pairs, both modes; every run exits 0, every cell is legal for
both tools in both modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| u01 an alias of an alias, nettypes over a struct, an alias and a nettype | 406 to 74 (57 to 9; 14 to 3) | 406 to 74 (57 to 9; 14 to 3) |
| u02 a class's typedefs and many methods | 50 to 30 (4 to 2; 6 to 4) | 203 to 171 (27 to 23; 9 to 5) |
| u03 scoped vector ports over several element kinds and homes | 841 to 406 (140 to 72; 47 to 25) | 804 to 359 (131 to 63; 44 to 22) |
| u04 such ports in a child instantiated twice under a middle module | 2096 to 62 (338 to 0; 112 to 10) | 2588 to 90 (386 to 0; 112 to 10) |

Named counts. u01: the struct typespec `pa_t` at 2:11 without a
parent and the struct typespec `us_t` at 5:9 under the design
read 1 where golden and the base have 0 under that key: the first
is the base's own parentless listing of the packed `$unit` struct
(the base writes it at 13:9; the packed-alias residue), the
second is golden's `us_t`, which golden locates at the function
formal at 6:36 (the residue of the `$unit` struct that golden
moves to a subroutine formal); neither is a new object (item 1 of
the verification). u04: the range constants of the typedef at
2:18 and 2:20 read 38 where golden has 36 and the base 8: the two
above are the clones the base writes for the element of the
definition view's parameter-dependent ports; the base writes four
and the pass removes two (item 2, residues e15, e18, e19).

B pairs: the first case of every pair converts (STRICT_EQUAL in
both modes); the second keeps the base's verdict, converts with
it (§ unitNettypeOfNettype719v, § unitNettypePortTd719v: both
sides are nettype cells the law equals) or, for
§ scopedVecLeafRanged719v, is the abstention's side: nearer than
the base and not equal. No cell further from golden.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog ClassAliasScopeType and uhdm2rtlil
foreach_typeparam_packed_array_elems convert (default and
testflags); three old probe cases convert (r11u153verify
ct/m01_packed_member_arg, r11u237repro CU/u04 and CU/u08: the line
of a class's struct typedef); 130 new probe cases, all EQUAL; the
downstream stage and sv-tests: no mover. Content scan against the
sweep of the previous head: the two rows, the three probe cases,
the new cases, and two databases of open sv-tests rows
(hdlconvertor_std2017_p94 and hdlconvertor_std2012_p58, the LRM's
nettype example) that move toward golden and stay not equal on
the alias of a class typedef, which the pass does not touch. The
sv-tests tnoc database reads strictly equal to the previous
head's (its dump holds the sweep's work directory).
