# v11u790repro: verifier of pass 790

Base: the pushed head de3c9e35f0 (passes 769, 771 to 786 and 788 landed).
The implementer wrote pass 790 on an older base; the master moved the patch
onto this base (src/ParamEmit.cpp 57/0, src/UhdmExporter.cpp 36/2, no
conflict). Base binary: the master's landing build of exactly the base's
sources. Patched binary: the build of the moved patch (md5 564c9b8915...).
Verified binary: the build of this tree (md5 b838dc5a48...). Golden: Surelog
v1.96. Direction everywhere: golden first, ours second.

## Verdict

| Law | Verdict | Change |
|---|---|---|
| § dottedPropOwnTsCopy790 | ACCEPT-WITH-FIX | § dottedHandleSubrVar790v (`R11V790_HANDLEVAR_OFF`): the law fires only for a path of two elements whose handle is a variable of the subroutine |
| § clsParentedPkgStructBinds790 | ACCEPT-WITH-FIX | § clsDeclByQualName790v (`R11V790_DECLSCOPE_OFF`): "declared in the class" is read from the struct object's name, not from its span |

Both laws are right where they were measured. Both were wider than golden
on held-out cells, and both breaks are fixed under switches of my own.

## 1. The merge and the three rows (each row's own command line from cmds.txt)

| Row | base (land788) | moved patch | law 1 only (`R11U790_CLSPARENTSTRUCT_OFF`) | law 2 only (`R11U790_DOTPROPTS_OFF`) | verified |
|---|---|---|---|---|---|
| uvm_many_to_one | STRICT_NOTEQUAL type | STRICT_EQUAL | STRICT_NOTEQUAL actual | STRICT_NOTEQUAL type | STRICT_EQUAL |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type | STRICT_EQUAL | STRICT_EQUAL | STRICT_NOTEQUAL type | STRICT_EQUAL |
| uvm_ac_config_db | STRICT_NOTEQUAL actual | STRICT_EQUAL | STRICT_NOTEQUAL actual | STRICT_EQUAL | STRICT_EQUAL |

All runs exit 0 and pass `uhdm-cmp`. With `R11U790_OFF=1` the moved patch's
binary gives the base binary's bytes on all three rows. (A database embeds its
output path: my base runs differ from the control's file by one byte and read
STRICT_EQUAL against it, so identity is judged against my own base run.)

The 12 implementer cases, both views: 5 convert (a02, c01, c04, c05, c09),
7 equal and unchanged; every exit 0; no key above golden's and the base's.

Switch-off identity of the verified binary, 82 cells × 2 views (every case
of both passes, my grids, y01 and y02): every check reads OK and every exit
is 0.
- `R11U790_OFF=1` gives the base's bytes.
- `R11V790_OFF=1` gives the moved patch's bytes.
- Law 1 off (with fix 2 off) gives the moved patch's bytes with law 1 off.
- Law 2 off (with fix 1 off) gives the moved patch's bytes with law 2 off.

Each fix lives inside its law and is inert with the law off.

## 2. Law 1, § dottedPropOwnTsCopy790: the grid

Reader: `lvts` (scratch tool; for every loop variable a foreach owns, the
bound typespec object, its parent and its typedef alias, by object id) on
golden, base and ours, plus idnew over all objects.

| Cell | golden's home object | base | moved patch | verified |
|---|---|---|---|---|
| formal `w.peers` (l00, c01, c09, h02), out-of-body task (l20), package function (l22), derived handle to a base property (l03), two importers (l34), generate scopes in the module (l35), parameterized class (l23) | property's copy | class typedef | = golden | = golden |
| types: assoc over class, over string, queue, dynamic, fixed array (c01, l10, c04, l11, l12) | property's copy | class typedef | = golden | = golden |
| a local handle (c05), a local in a begin block of a task (l43 = h04) | property's copy | class typedef | = golden | = golden |
| two properties of one typedef (l37), a local of the property's name beside it (l38), a dotted and a bare loop in one function (l36) | the loop's own property's copy | class typedef | = golden | = golden |
| package variable handle `g.peers` (l05 = h01) | int fallback, no parent | class typedef | **property's copy: a binding golden does not have here** | class typedef (base) |
| three elements `w.nxt.peers` (l02 = h03, l42, y01's `w.nxt.m_q`) | **the second element's class_typespec under class_var nxt** | class typedef | **property's copy** | class typedef (base) |
| class property handle `nxt.peers` (l40 = h05), static handle `root.peers` (l44 = h06), `this.m_p` (l01, y01), `C::m_p` (l04), `arr[0].peers` (l06) | int fallback / equal on base | = golden | unchanged | unchanged |
| bare name (c02), local or formal array (c06, c07), anonymous type (c03, l16), no `$unit` import (c08, l31, l32), in-body method (l21) | equal on base | = golden | unchanged | unchanged |
| two loop variables `w.peers[i, s]` (l13 = Y/y01, y01's `h.m_2`) | property's copy | unnamed array typespec | unchanged | unchanged: residue |
| package typedef (l14 = Y/y02), typedef of typedef (l15 = Y/y03) | property's copy (an alias) | another object | unchanged | unchanged: residues |
| struct member last (l17, l18), other class's property of the typedef (l07, l08), `$unit` imports the home only (l33) | CMP_FAIL on other causes | | unchanged | unchanged |

Coverage, by object (each cell's home loop-variable bindings against golden's,
ids stripped): golden binds a property's copy in 26 cells (my L grid and the
implementer's C cases), and the verified law reproduces all of them in 23, in
each view. The 3 misses keep the base's bytes and are named residues:
- l13 = Y/y01: two loop variables.
- l14 = Y/y02: a PACKAGE typedef. Golden takes the property's copy of the
  package typedef too; the law reads only a class's typedef, so it is
  narrower than golden.
- l15 = Y/y03: a typedef of the class's typedef.

The break (l02, l05, l42 and y01's `w.nxt.m_q`, both views): wrong to
another wrong. The moved patch's binding is an object golden has, but golden
does not bind it at that place. Golden's rule, by pairs:
- h02 against h01: the same source, the loop over the formal `w` against over
  the package variable `g`.
- h02 against h03: two path elements against three.
- h04 (a local in a begin block) against h05 (a class property handle) and
  h06 (a static property handle).

The handle carries no binding in the home view, so the fix reads its name
against the enclosing subroutine's formals and locals, from the foreach up
through its begin scopes to the function or task.

The `$unit` import as a clause: c01 against c08 and l00 against l31/l32. The
law acts only where law 465 acted. Without the import, golden equals the base
already (law 774's ground).

## 3. Law 2, § clsParentedPkgStructBinds790: the grid

| Cell | golden | base | moved patch | verified |
|---|---|---|---|---|
| package struct, class in the module, pure virtual formal (s10, a02, s01a) | bound | unbound | bound | bound |
| no formal at all (s02), a plain method formal (s03), a property (s04) | bound | unbound | bound | bound |
| packed (s20), union (s21), bit-select (s24), plain member read (s25), two import levels with a minus part-select (s26) | bound | unbound | bound | bound |
| class in a program (s13), typedef'd member type (s23), the 782 shape (i04) | bound | unbound | bound | bound (CMP_FAIL on other causes) |
| nested member `acc[i0].hdr.payload` (s22) | | CMP_FAIL | STRICT_NOTEQUAL fullname | the same |
| class in `$unit` (s11), in another package (s14), no class (s15) | equal on base | | unchanged | unchanged |
| class in an interface (s12), extends the package class in `$unit` (s16) | other causes | | unchanged | unchanged |
| struct written in the class body (s32 = d03, a01) | unbound | = golden | unchanged | unchanged |
| **struct `included into the class body** (s31 = d01) | unbound | = golden (STRICT_EQUAL) | **bound: STRICT_NOTEQUAL actual** | unchanged (STRICT_EQUAL) |
| **the same, reached through another class's formal** (s30) | unbound | | **bound: dump 4 lines further from golden** | unchanged |
| struct declared in class Eng, another class's formal `ref Eng::rec_t` (s01b) | unbound | | unchanged | unchanged |
| header `included into the package (s35 = d02), struct in the package (s36 = d04) | bound | unbound | bound | bound |

The break: s31 left STRICT_EQUAL, and s30 moved away from golden. The span
test reads the struct's location, and a struct `included into a class has
the header's location, outside the class.

First attempt under my switch: "a package is the struct object's instance".
It moved s01b away from golden: a class-declared struct reached as
`Eng::rec_t` carries the class's package as its instance.

Verified rule: the name. A package struct's object keeps its package-qualified
name in every copy, also where a class parents it (`lib::rec_t` under
`work@top::Loc`; `uvm_pkg::uvm_reg_bus_op` under `sfr_monitor_concrete` in
uvm_ac_config_db). A struct a class declares is named plainly (`rec_t`,
whether written in the body, `included, or reached through another class).

Pairs:
- d01 against d02: the same header `included into the class against into
  the package.
- d03 against d04: the minimal pair of the law itself, the struct written in
  the class against in the package, everything else equal. a01 against a02
  also drops the formal.

What parents the package struct's object: in golden and in ours alike, a
class written outside the packages (module, program, interface, `$unit`)
whether or not a pure virtual formal exists (s02 to s04). The formal was not
the cause.

Coverage: of the cells where golden binds the member of a class-parented
package struct, the verified law binds all 17 (s01a, s02, s03, s04, s10, s13,
s20 to s26, s35, s36, a02, i04), in both views. No cell is further from golden
than the base, and none has a key above golden's and the base's (idnew, 76
moved cell-views).

## 4. Neighbours (both views, base against verified, bytes)

2217 cells, no DIFF:
- every dut.sv of r/v 241, 265, 459, 465, 478, 482, 753, 774, 777, 781, 782
  and 788 (1358 cells);
- every probe or tools cell with a foreach over a dotted reference or a member
  part-select after an element (907 by grep).

The 12 non-zero exits are the base's own: 8 cells slang rejects give no
database with either binary, and 4 more give the same bytes and exit code.
(The probe directories of passes 37 and 183 have no `r11u37repro`/`r11u183repro`
directories under these names.)

## 5. Interplay (item 5)

- i01, i02, i03: a formal-based `acc[i0].payload[...]` in a second-level
  importer copy through a provider (pass 788's shape). The verified binary
  gives the base's bytes.
- i01 and i02 stay STRICT_NOTEQUAL actual in the parse view: golden binds the
  member of a package function's FORMAL queue, ours does not, with or without
  a class outside the packages. That is another cause in law 478's ground:
  the residue I/i01.
- i04 (a typedef'd member and a packed member, pass 782's typespec copies):
  moves toward golden (parse dump distance 628 to 620), no new key.

## 6. The master's held-out cells

- y01, by object, in both views:
  - `w.m_p`: golden binds the property's copy (`edges_t` under
    `array_var m_p`, alias to the class's typedef). Base: the class's object.
    Patched: golden.
  - `this.m_p`: Surelog drops `this.`. Golden and ours both bind an
    unparented `int_typespec`; the law is silent.
  - `w.nxt.m_q`: golden binds `class_typespec C` under `class_var nxt`. Base:
    the class's `iq_t`. Moved patch: `m_q`'s copy, the break. Verified: the
    base again.
  - `h.m_2[i, s]`: golden binds `m2_t`'s copy; ours an unnamed array
    typespec before and after (residue Y/y01).
  - The task's `w.m_q`: patched = golden.
  - The in-body method's `w.m_q`: golden has no shared home object; ours
    the same.
  - Home-binding lines off golden: parse 10 (base), 6 (moved patch),
    6 (verified); elaborated 11, 7, 7. The count does not move at
    `w.nxt.m_q`, where the moved patch traded one wrong binding for another
    and the verified binary keeps the base's.
- y02: the law is silent because the struct's shared object is not parented
  at a class. In golden and in ours, the formal's `op_t` object is parented
  at `module_inst work@top`.
  - Golden leaves `acc[i0].data[i1*8+:8]` unbound in the parse view, as ours
    does.
  - Golden binds `v.hi[3:0]` and `v.lo[7-:4]` in 2 copies, ours in none.
    These are part-selects of a FORMAL's packed-struct member with no array
    element in the path: not law 478's ground, another cause.

## 7. Other rows (item 7)

- The four open UVM rows (uvm_slave_agent, uvm_slave_agent_multi_seq_item,
  uvm_wait_for_signal, uvm_param_vif_config_db): the verified database reads
  STRICT_EQUAL against the control's, so the content is unchanged and the
  `--parent 3` count cannot rise.
- Ten equal UVM rows, the base's bytes exactly: uvm_use_models_bidir_get_put,
  uvm_use_models_unidirectional, uvm_priority_grab_lock,
  uvm_use_models_bidir_item_done, uvm_messaging_example,
  uvm_priority_arbitration, uvm_vif_config_db, uvm_overriding,
  uvm_ef_vif_config_db, uvm_id_register.
- SimpleUVM, SeqDriver, MiniAmiq, ApbSlave and Scoreboard are read in the
  gate and the content scan below.
- The implementer's slips: its LAW files hold the one law name each. Its
  temporary trace is not in the final sources: the three `lawTrace(478`
  sites are the old law's.

## 8. Surelog bugs (not filed)

1. Confirmed, new: it is not the recorded
   `...foreach-over-property-member-in-out-of-body-method-unresolved-with-importing-package`.
   That record loops over `handle.member` and reports an empty name. This one
   loops over the bare property, reads a member through the loop variable,
   and needs a `$unit` import of the home package, direct or through an
   importer.
   - Source:
     `package up; class C; typedef bit edges_t[C]; edges_t m_p; extern function void add(); endclass function void C::add(); foreach (m_p[q]) q.m_p[this] = 1; endfunction endpackage import up::*; module top; endmodule`
   - `-parse -elabuhdm` exits 4: `[ERR:UH0725] ...:8:22: Unresolved hierarchical reference "q.m_p[this]".`
   - Controls: no `$unit` import, an in-body method, and a body that does not
     read through `q` exit 0.
   - LRM 1800-2017 7.8.4, 8.22, 12.7.3.
2. Found, new: a struct typedef declared in class Eng, used as
   `Eng::rec_t acc[$]` in another class's out-of-body method.
   - `foreach (acc[i0]) s += acc[i0].payload[15:8];` with a package
     `user` importing the home: `-elabuhdm` exits 4 with `[ERR:UH0725]
     ...:11:28: Unresolved hierarchical reference "acc[i0].payload[15:8]".`
   - Controls: the struct in the package, and no importing package, exit 0.
   - LRM 1800-2017 8.23 (class scope resolution), 7.2.

## Gate prediction (written before the gate; stages probe, surelog, uhdm2rtlil, svtests)

- probe: regressions=0, conversions=0. Only-fresh rows: the 12 cases of
  r11u790repro and the 16 of v11u790repro, all EQUAL.
- surelog: regressions=0, conversions=0, no change.
- uhdm2rtlil: regressions=0, conversions=0. No row's database bytes move (no
  UVM or class code there).
- svtests: regressions=0, conversions=3: uvm_ac_config_db, uvm_many_to_one,
  uvm_use_models_pipelined_get_put.
- Content scan against control/base788: the 28 fresh cases only, plus the
  usual RAW_STRICT_EQUAL noise (t07, tnoc). The three converted rows keep no
  database.

## Gate on the verified binary (md5 b838dc5a48...), exit 0, as predicted

- probe: `regressions=0 conversions=0 changes=0 only-fresh=28 only-committed=0`.
  The 28 fresh cases are the 12 of r11u790repro and the 16 of v11u790repro,
  all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- svtests: `regressions=0 conversions=3 changes=0`. The three conversions are
  uvm_ac_config_db, uvm_many_to_one and uvm_use_models_pipelined_get_put.

## Content scan against control/base788 (strictcmp.bin, --canon-fullname 2)

The scan reads 61860 pairs with different bytes:
- 61830 STRICT_EQUAL.
- 2 RAW_STRICT_EQUAL: the usual r11u123canon t07 and sv-tests tnoc.
- Content moved: 28, all ONLY_SWEEP. They are the 28 fresh cases of
  r11u790repro and v11u790repro.

No row outside the pass's own cases moved: no open row of any stage, and no
uhdm2rtlil row whose bytes could move a downstream verdict. The three
converted sv-tests rows keep no database in the sweep.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head; this pass lands on pass
787 (landed in the same gate, src/ModuleEmit.cpp and
src/law/LawState.h, files this pass does not touch); the verified
patch applies without conflict and src/ParamEmit.cpp and
src/UhdmExporter.cpp are the verifier's byte for byte. On the
landing binary, against the landing binary of pass 787, both
modes, every run of our binary exits 0:

- The 28 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  y01 and y02 of the verifier's item 6), both failing `uhdm-cmp`
  before and after on other causes. z01 (foreach loops over
  `w.m_p`, `this.m_p`, `w.nxt.m_q`, a two-variable loop over a
  local handle's property, a task and an in-body method, copied
  through an importing package under a `$unit` import): the bytes
  change and the two dumps are line for line the same; no key
  count moves. By the verifier's reading of the bound objects on
  this cell the shared home object of `w.m_p` and of the task's
  `w.m_q` now binds the property's own typedef copy as golden's
  does, and `w.nxt.m_q`, which the delivered law had bound to the
  last property's copy, keeps the head's binding. z02 (member
  selects of a package struct through a class in `$unit` and one
  in an interface): the control's bytes; the struct's object is
  parented at the module there, in golden as in ours, and the
  law is silent.
- 110 further held-out cells of passes 745 to 788 and seven pair
  cells of pass 750: the control's bytes in both modes (one cell
  of pass 771 has no golden in the elaborated view: Surelog dies
  there, as before).

### The landing gate

One full gate for passes 787 and 790 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: uvm_many_to_one,
uvm_use_models_pipelined_get_put and uvm_ac_config_db of sv-tests
from STRICT_NOTEQUAL to EQUAL, and its 28 cases fresh and EQUAL;
no row of the probe, Surelog, uhdm2rtlil and downstream stages
changes status (the gate's two other sv-tests conversions are
pass 787's).

Content scan against the head's sweep: beside both passes' cases
and conversions nothing moves by this pass (the open row
uvm_wait_for_signal and one equal probe case are pass 787's: the
binary of pass 787 alone gives their bytes).
