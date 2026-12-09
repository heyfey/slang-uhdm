# Pass 633 verifier (v11u633repro): ACCEPT-WITH-FIX

Verifier of r11u633repro (slot B, base 4bf0ee9b4; the implementer's patch,
written on 516fd4853, applied with `git apply -3`; one LawState.h conflict
resolved by keeping pass 616's and this pass's sections).  Direction
everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.  Every grid cell is
run the way the probe stage runs a case (Surelog `-parse -sv -nobuiltin
-nocache`, ours `--single-unit --nobuiltin`), in both modes (`-elabuhdm` /
`--elabuhdm`).

## Verdict per law

| law | verdict | suite rows it carries |
|---|---|---|
| ifacePortTdSharesIfaceTs633 | ACCEPT-WITH-FIX (three verifier laws below) | all six: iface_port_typedef_alias_chain, iface_port_typedef_func_local_member, func_zero_arg_reads_signal, both modes (each reads CMP_FAIL / STRICT_NOTEQUAL with `R11U633_IFPORTTD_OFF`) |
| ifacePortTdNetNoRebind633 | ACCEPT | iface_port_typedef_alias_chain and iface_port_typedef_func_local_member, both modes (CMP_FAIL with `R11U633_IFPORTTDNET_OFF`); func_zero_arg_reads_signal does not need it |
| refVarNoMemberLeak633 | ACCEPT (a law of its own standing: its clause is the ref_var, not the interface port) | none of the six (all six stay STRICT_EQUAL with `R11U633_REFVARLEAK_OFF`); it holds probe v11u549repro B/b10 (the first gate's regression) and converts LK/lk01, a cell with no interface at all |

func_zero_arg_reads_signal does hold the form: `typedef t.hdr_t hdr_t;`
with a function local `hdr_t header;` (child has an interface port `types
t`); the main law carries it, not the leak law.

## What broke and the fixes (each switched, `fixOn(633, ...)`)

1. **§ ifacePortTdOrderFirstStep633v** (R11V633_ORDER_OFF; TypeEmit.cpp
   emitTypedefs, UhdmExporter.cpp typedefParentModel134).  The walk to the
   chain's end is golden only while the interface definition sorts AFTER
   the module (Surelog compiles definitions in name order; the implementer's
   every chain case had `types` after `child`).  When the interface sorts
   first it is compiled first, its own alias `typedef base_t pkt_t;` holds
   its clone, and golden shares THAT clone: the end keeps its name
   (`base_t` / `hdr_fields_t` stays at the interface), the clone is renamed
   to the module's typedef, its alias link and members take the bare name,
   and it is unparented like the module's own left-side typespec.
   Break cells (pristine STRICT_NOTEQUAL, implementer CMP_FAIL): the
   implementer's a03 with the interface renamed `aa_types` (OR/or01), grid
   G/g10, g10b, g10c, g10d.  Pairs: OR/or05 vs or06 (struct chain), or04 vs
   or04z (vector chain), OR/or01 vs r11u633repro IT/a03, each differing in
   the interface's NAME only.  The order is per module: OR/or07 (`aa_mod`
   before the interface takes the renamed end, `zz_mod` after it the clone;
   ours lists the interface early for `aa_mod`, which does not change the
   answer for `zz_mod`).  An INTERFACE holder (`interface zz_outer(aa_types
   t); typedef t.pkt_t pkt_t;`) after the interface takes the clone too, but
   the clone keeps its declaring interface as instance and parent, and its
   alias link and members take the holder's full name
   (`work@zz_outer.pkt_t`): OR/or09 vs or08 (holder before: the end, as the
   implementer's law), or10 (a module before and a holder after).
2. **§ ifacePortTdGenericAbstain633v** (R11V633_GENERIC_OFF): a GENERIC
   interface port (`module m(interface p)`) names no interface type: golden
   writes `unsupported_typespec (pkt_t)` at the module and leaves the
   interface's struct parented at the interface; the implementer's law
   re-parented the interface struct to the module (an object golden has
   with another parent).  The law abstains (base bytes).  Pair GN/gn02
   (typed port) vs GN/gn01 (generic, residue).
3. **§ ifacePortTdListedOnce633v** (R11V633_ONCE_OFF): one module with
   two typedefs that take the same interface object (`typedef p.pkt_t
   pa_t; typedef q.pkt_t qa_t;`, two ports of one interface) listed the
   object twice in the module's and the instance's typedef lists; golden
   lists it once (5 entries in all against our 7).  Pair TW/tw01 vs tw02
   (the second typedef names another struct of the same interface).

## Clauses

`CLAUSES` (this directory) adds the verifier laws and the extra pairs; the
implementer's table (tools/probe/r11u633repro/CLAUSES) stands, with the
chain-walk clause now holding only for an interface that sorts after the
module (the order clause above).  Measured extras:

- the shared object's NAME is the last module's in definition order, not
  file or instance order (SH/s03, s03n; grid G/g03, g03r, g03i);
- two specializations of a parameterized interface (`pintf #(8)`, `#(16)`)
  share ONE object in golden, ours too (SH/s06);
- the net law, read on golden by form: `wire` vec typedef prints net type 1,
  `tri` 4, a bare declaration none: the law gives all three (grid N/vec_*;
  those cells stay CMP_FAIL on the per-reference vector copies, residue
  R/r05); it never acts on a struct typedef (N/struct_*: bytes equal with
  and without its switch);
- the leak law: it acts exactly on the cells whose written local is a
  ref_var: interface-port typedef locals (LK/lk03..lk05) and the
  own-component alias local LK/lk01 (no interface; base CMP_FAIL, golden 0
  stamps, ours 0); the struct_var twin lk02 keeps both stamps; a package
  function's alias local (grid R/pkgfn_al, golden stamps) and a
  statement-scope typedef local (R/td155_w) are untouched (bytes equal).

## Grid (held out: written before the implementer's cases were read)

Cases: `tests/probe/v11u633repro/cases` (37 cases, all
strictly EQUAL in both modes on the verified binary) and
`tools/probe/v11u633repro/cases` (residues).  Axes: the typedef's target
(struct, union, enum, vector, typedef of a typedef, package type, type
parameter), the port (typed, modport, generic, non-ANSI, positional, array
element, two ports, two interfaces), the holder (module, interface, nested
module), the definition ORDER (interface before / after the module, two
interfaces, modules on both sides), the names (same / renamed / two
modules two names), the uses (variable, net wire / tri / logic, parameter,
cast, function formal and return, struct member, member write in a
function / task, static / automatic, two functions), parameterized
interface (two specializations, parameter from the parent).

92 held-out cells x 2 modes (88 before the interface-holder cells H/h1..h5 were added).  Base strictly EQUAL: 11 (kept, both modes).
Golden differs from the base: 77; the verified binary makes 47 of them
strictly EQUAL (the rest: the interface-port typedef is not involved, or
named residues below).  The implementer's binary on the same cells broke 6
(a03y / g10, g10b, g10c, g10d: STRICT_NOTEQUAL to CMP_FAIL) and moved g14
and g05 away at an object; with the fixes no cell has a new
(kind, name, parent kind) key except the parent records named below.

idnew (objects of the verified binary that neither golden nor the base has),
read per key:
- SH/s17 (`pkt_t'(v)` in a continuous assignment), and the implementer's
  PA/p07: golden 2 cast copies `struct_typespec pkt_t 2:11` parented at
  their ref_typespec, base one at 2:11 under its ref_typespec and one at
  11:30 unparented, ours both at 2:11 unparented (contAssignLhsTsUnparented134
  now keys them with the shared object).  Count equal to golden, location
  now golden's, parent not read by the strict comparator: a parent record,
  not a leftover (both copies are reached).
- R/r03 (`typedef p.pkt_t a_t; typedef a_t b_t;`, the implementer's n04
  family): `a_t 2:11 ^module_inst`: golden unparented, base `a_t 6:11
  ^module_inst`: location toward golden, parent as the base.

Residues (`tools/probe/v11u633repro/cases`, first differing object):
- GN/gn01: the generic port: golden `unsupported_typespec (pkt_t)` at the
  module (base bytes).
- R/r01 (= grid g10): an interface signal declared with the interface's own
  alias binds the chain's end in golden's elaborated instance; ours the
  alias clone, base and verified alike.
- R/r02, R/r05: vector typedef through the port: golden writes two more
  per-reference `logic_typespec (byte_t)` copies (the head-8 family);
  distance 95 -> 62.
- R/r03: the implementer's n04 family (see above).
- R/r04: a vector cast in a function (`vec_t'(q)`): CMP_FAIL before and
  after, distance 190 -> 123.

The implementer's A clauses were also read with the interface renamed to
sort first (a12, a13, a17, a21, a25, n04, n05 as `aa_types`): all at the
base's bytes or as before (n04, n05 nearer); none became a place where
the order fix would apply.

## Switch identity

`R11U633_OFF=1` on the verified binary against the pristine binary, and the
three verifier switches together against the implementer's rebased binary:
byte-identical on 444 databases (222 cells x 2 modes: this grid, the
implementer's 47, this pass's cases, the v11u549repro and r11u549repro
cases).

## Suite rows (verified binary)

The six claimed rows: STRICT_EQUAL (665 / 575, 697 / 607, 831 / 741
objects).  Pristine against verified (the binary before the interface-holder
fix) over the 216 interface tests of both suites (word `interface` in the
sources, fenced list), both modes: every database byte-identical except the
six conversions and four open rows, each read per key (object keys kind /
name / line / parent kind against golden: base -> verified, no key new to
both golden and the base):

| row | default | testflags |
|---|---|---|
| InterfaceTypedefAlias (s) | 36 -> 22 | 84 -> 70 |
| iface_array_elem_member_named_pattern (u) | 39 -> 11 | 39 -> 11 |
| iface_array_port_elem_member_elem_read (u) | 69 -> 56 | 69 -> 56 |
| iface_port_void_method_member_write (u) | 10 -> 8 | 10 -> 8 |

(38 of the 216 rows have no database from either binary in this rerun: a
source layout the rerun script does not resolve or a source slang rejects;
the gate covers them.)  The gate and the content scan follow.

No independent verifier ran on the verifier fixes themselves.

## Gate (verified binary; probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe      regressions=0 conversions=16 changes=0 only-fresh=77 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

Movers as predicted: probe, the implementer's 16 conversions (r11u405repro
TN/tn01, v11u405repro VC/vc02, r11u549repro G/g01 g03 g04 g05 g07,
v11u549repro B/b02 b04 b05 b07 b08 b09 b10 b12 b14) and 77 new cases (40 of
the implementer, 37 of this pass); uhdm2rtlil, the six claimed rows
(iface_port_typedef_alias_chain, iface_port_typedef_func_local_member
CMP_NOTEQUAL -> CMP_EQUAL, func_zero_arg_reads_signal STRICT_NOTEQUAL ->
CMP_EQUAL, both modes).  The sv-tests TIMEOUT row is the baseline's.

## Content scan (against the control sweep of 4bf0ee9b4)

311 rows moved: 77 new cases, 16 probe conversions, 6 uhdm2rtlil
conversions; open rows read per key against golden (keys golden differs
in, base -> verified; none new to both golden and the base):
InterfaceTypedefAlias 36 -> 22 / 84 -> 70, Tnoc (both modes) and the sv-tests
tnoc row 68 keys fewer each, iface_array_elem_member_named_pattern 39 -> 11,
iface_array_port_elem_member_elem_read 69 -> 56,
iface_port_void_method_member_write 10 -> 8 (both modes each).  Path noise
(the `__FILE__` string of the checkout path): the ibex_* and prim_lfsr_perm
uhdm2rtlil rows, ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (both
modes) and 157 sv-tests UVM / constraint rows: all 44 suite rows and 40 of
the sv-tests rows (every fourth) rerun with the PRISTINE binary in this
worktree read STRICT_EQUAL (`--canon-fullname 2`) against the gate's
database: the pass does not touch them.  uhdm2rtlil rows whose bytes moved
while not equal (where a downstream verdict could move):
iface_array_elem_member_named_pattern, iface_array_port_elem_member_elem_read,
iface_port_void_method_member_write.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 632, 634 and
635 with one conflict (the appended sections of
`src/law/LawState.h`; both kept). On the landing binary, 24 cells
under `landing/`, default and elaborated mode, read by verdict, by
`idnew.py golden base patched` and by the list of all objects. The
verifier's grid varied the typedef's target, the port, the holder,
the definition order, the names and the uses in one child under one
top; the held-out cells vary the place and the combination, each in
both definition orders (`l*`: the interface `types` sorts after the
module `child`; `f*`: the interface `aa_types` sorts first):

01 the child instantiated twice, 02 two interface instances, 03 the
child in the parent's generate block, 04 the typedef used inside a
generate block, 05 a three-step alias chain, 06 a chain with a cast
in a continuous assignment, 07 an unpacked array variable, 08 a
packed array variable, 09 a chain with a function return, 10 two
typedefs of two structs, 11 a member write in always_comb, 12 the
interface passed through two levels.

Result, both modes alike: 20 cells convert to STRICT_EQUAL (16 from
STRICT_NOTEQUAL, 4 from CMP_FAIL); 04 and 07 stay open in both
orders and move toward golden (default mode: objects beyond golden
16 to 2 and 18 to 4, golden's objects missing 3 to 2 and 5 to 4).
No cell is right before and wrong after. The object lists of the
landing binary equal those of the verifier's binary on all 24
cells.

One reading by objects, the two 06 cells (the cast in a continuous
assignment): they convert by verdict, and idnew prints one key,
`struct_typespec 'hdr_t'` without a parent, while golden's objects
missing rise (4 to 9 with the interface last, 16 to 23 with it
first). Golden parents the cast's copy at its ref_typespec and the
copy holds its own member typespecs (logic_typespec, range,
constants; with the interface first also a copy of the chain's
end); ours writes the copy without a parent and shares the member
typespecs. This is what the base writes for a cast to a LOCAL
typedef, PA/p11_local_cast_cont (equal in the baseline; on the
base: 9 of golden's objects missing, the one unparented copy
beyond), and what the verifier read on PA/p07 and SH/s17: the
base's rule for a cast copy in a continuous assignment, which this
pass now reaches through the port as well. It is a residue of that
rule, not of this pass's laws, and no comparator of the gate reads
it; it lands and stays named for the pass that reads parents.

Clause pairs rerun on the landing binary, sources diffed: a01 /
a23 (one line: the typedef through the port or declared locally),
n01 / n02 (the same line for a vector), k01 / k02, gn02 / gn01 (one
word: `intf` or `interface`), or05 / or06 (the interface's name
only: `intf` or `zif`), tw01 / tw02 (one name: `pkt_t` or
`pk2_t`): each reads as its clause says.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on five
stages. uhdm2rtlil: iface_port_typedef_alias_chain,
iface_port_typedef_func_local_member and func_zero_arg_reads_signal
convert in both modes; probe: 16 conversions (the cases of passes
405 and 549 the verifier named) and 77 new cases; Surelog suite and
sv-tests: no mover. Downstream: func_zero_arg_reads_signal
EQUIVALENT to IDENTICAL.

Bytes against the control sweep of the head: besides the converted
rows, five open tests moved in both modes and stay open. Read
against golden by the list of all objects (objects beyond golden,
default mode; idnew prints nothing in any of the ten rows):
InterfaceTypedefAlias 26 to 13 (golden's objects missing 10 to 9),
iface_array_elem_member_named_pattern 32 to 4,
iface_array_port_elem_member_elem_read 36 to 23,
iface_port_void_method_member_write 3 to 1 (golden's objects
missing unchanged in the three), Tnoc 428610 to 428534.

Tnoc per key: the pass removes four copies of `tnoc_flit` (three
under a module, two under an interface become the one golden holds
under the module) and the copies of two more structs, 76 objects
beyond golden; no key is new. Golden's objects missing rise by 22
(757699 to 757721): 25 member keys of those structs matched golden
on the base only by their key, as members of copies golden holds
under the type parameter `DATA_TYPE` (203 copies of `tnoc_flit`
there, none of which ours writes, before or after: another cause),
and 3 struct keys now match. The sum of the two counts falls by 54.

Content scan: 33 pairs moved: the six converted rows, the sixteen
probe conversions, the five open tests above in both modes, and
the sv-tests row of Tnoc.
