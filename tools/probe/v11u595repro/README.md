# v11u595repro: verifier of pass 595 (interface classes, Surelog v1.94)

Base 9871d80e5, implementer's patch r11u595 (README tools/probe/r11u595repro).
Direction everywhere: LHS / `-` / golden = Surelog v1.94; RHS / `+` = ours.
The judge is golden v1.94; every held-out cell was read by what the patched
binary ADDS against golden's objects at that place, not by its verdict.

## Verdict per law

| law | verdict |
|---|---|
| § ifaceClassListed595 | ACCEPT |
| § ifaceMethodProto595 | ACCEPT |
| § classImplementsList595 | ACCEPT |
| § ifaceClassExtendsBase595 | ACCEPT |
| § ifaceClsRetVarAtType595 | ACCEPT |
| § ifaceProtoFormalWriter595 | ACCEPT |
| § foreachIfaceClassIsClass595 | ACCEPT |
| § ifaceScopedTdResolves595 | ACCEPT-WITH-FIX (§ ifaceScopedTdTarget595v) |
| § ifaceBodyGenericClassListed595 | ACCEPT |

## Reproduction

The patched binary built from base + patch is byte-identical to the
implementer's frozen binary (md5 c9162dcc4da8c83c8e4843f0cad328c6). Its
cases (50) and residues (10) and the 33 targets read as its README says.
Two of the 16 older converted cases read against golden by hand:
v11u188repro K/kp07 and v11u279repro VC/vc16_extends_and_implements, both
STRICT_EQUAL. The older laws taken over (§ ifaceClassNotListed408 at three
sites, § unitTdPureProtoFormalWriter301's interface-class exclusion,
§ foreachIfaceClassAbstain417v, § ifaceClsScopedArgUnsup414) are guarded,
not edited: each keeps its code and its switch, `&& !lawOn(595, ...)` added.

## The break and the fix

§ ifaceScopedTdResolves595 lets 414's unsupported_typespec stand down for
every typedef of a PACKAGE interface class. Golden does not resolve every
one: a typedef whose target is written as another typedef's name
(`typedef base_t T;`, base_t the package's, the class's own, int or a
logic vector) keeps `unsupported_typespec (ic::T)` at the formal and the
return (S/k02_tdtd, k03_tdtd_inclass, k06_tdtd_logic, h04_pkg_tdtd).
The pristine binary wrote golden's unsupported_typespec there; the
patched binary replaced it with the typedef's object: four
pristine-right, patched-wrong places. An enum target (k04: golden binds
the enum typedef, ours bound an unnamed enum_typespec copy) and a
`type(base_t)` target (k08: golden binds an int_typespec named `sp::T` at
base_t's span, ours the class typedef's object) added objects golden lacks
as well.

Fix § ifaceScopedTdTarget595v (src/TaskFuncEmit.cpp, inside
ifaceTdResolves595, switch R11V595_TDTARGET_OFF): the package home
resolves only when the typedef's target syntax is not a NamedType, a
TypeReference or an EnumType; otherwise 414's bytes stay. Boundary pair
S/k01_int (`typedef int T`, resolves, STRICT_EQUAL) against S/k02_tdtd
(`typedef base_t T`, unsupported); the enum and type() targets are named
abstentions (k04, k08). After the fix k02/k03/k06/h04 differ from golden
only in the class's own `typedef base_t T` object (golden spans it at
base_t's declaration with a vpiTypedefAlias), which a virtual class shows
on the pristine binary too (U/u01 against U/u02): a class-typedef gap, not
this pass's. The fix moves exactly those six files of the 199 compared
(identity below) and none of the implementer's cases or targets.

## Held-out grid (built from the construct's axes, not from the targets)

Final binary; `=` STRICT_EQUAL, `r` residue (first difference named).
Cases under tests/probe/v11u595repro/cases (75, all STRICT_EQUAL) and
tools/probe/v11u595repro/cases (33 residues and twins).

| law | axes held out | cells golden shows it | law right | equal |
|---|---|---|---|---|
| ifaceClassListed595 | generate block, unreferenced in package, only a variable type, only a scoped type (a11), parameterized with and without a specialization, forward typedef, attribute (a07), one-line, from a macro, end label in package and module, two in a module, beside a checker, indented after the module, typedef + parameter body (m09), as a type-parameter default (n03) | 17 | 17 | 15 |
| ifaceMethodProto595 | task with directions, no formals and a vector return, defaults, string return and formal, typedef'd return under parameters (b05), class-handle return (b06), task without parens, ref queue formal | 8 | 8 | 6 |
| classImplementsList595 | three names out of order, `G#(int)`, `pg::Gen#(4)`, diamond, base declared after (c05), interface class that extends, the same interface twice via a base, parameterized implementer, lower case names, module home with a parameterized interface class (c10), package and $unit parameterized (m03, m04), generate block in a module of two instances, virtual-class partial chain, cross package, handle assignment, two implementers | 18 | 18 | 16 |
| ifaceClassExtendsBase595 | three and four bases, names whose name / declaration / written orders differ, upper vs lower case (d02 / d09), scoped vs plain, parameterized base, a chain, extends + implements, package and program homes, two derived of one base | 12 | 12 | 12 |
| ifaceClsRetVarAtType595 | logic vector, module function, package home, typedef of a typedef (e04), every S cell with a return; x01 / x02: golden spans a package's `p::T` return at the written type too, which the pristine binary already writes | 17 | 17 | 14 |
| ifaceProtoFormalWriter595 | union, a struct RETURN, two prototypes (function and task) | 3 | 3 | 3 |
| foreachIfaceClassIsClass595 | package class through an import, two dimensions; g03 the virtual twin (pristine-equal, unmoved) | 2 | 2 | 2 |
| ifaceScopedTdResolves595 | wildcard and explicit import, `sp::ic::T` from outside (h03), typedef of a typedef (h04, k02, k03, k06), local variable and cast (h05), `ic#(int)::T` (h06), interface home, logic vector, task formals, enum (k04), struct (k05), type() (k08) | resolves: 9 / unsupported: 4 | resolves 7 of 9 (k04, h06 abstain); unsupported 4 of 4 after the fix (0 of 4 before) | 8 |
| ifaceBodyGenericClassListed595 | one and two specializations, uninstantiated interface, generate block in the interface, two instances, a member reading the interface parameter (j09, m18) or not (m13), a member typed by T without a specialization | 10 | 10 | 6 |

The generic-class law is a general rule, not q05's shape: golden lists a
parameterized class of an interface body at the design root in every cell
(uninstantiated, generated, one or two instances, with and without
specializations); a non-parameterized one (j01) and the module, program
and package homes (q02, j02, j03) read equal on both binaries.

`law right` counts the cells where every object the law adds is golden's
(a listed class_defn, a vpiImplements entry, a base, a binding, a span).

## Residues (first differing object; none is a place the pass made wrong)

1. Shared with a virtual / plain class on the pristine binary (the class
   compiler's gaps, not interface-class rules): a07 attribute (T/m05),
   a11 `ps::Sc::B` binds the typedef where golden writes unsupported
   (T/m06), b05 a class typedef's range over a class parameter (T/m08),
   b06 an unnamed class_typespec of a class-handle return (T/m07), c05 a
   base class declared after its derived class (T/m15), e04 / k02 / k03 /
   k06 / h04 a class `typedef base_t T` object (U/u01, U/u02), u03 an enum
   typedef of a class (U/u04), j09 / m18 a member range folded over an
   enclosing parameter (T/m16, T/m17).
2. c10 / T/m02: a parameterized interface class in a MODULE leaks its type
   parameter as a module vpiParameter `work@top.T`; the pristine binary
   writes the same object (it predates the pass).
3. j04 / T/m12: a specialization declared in an interface body: golden's
   class_typespec `A` carries type_parameter `A.T` and its param_assign.
4. h03: `sp::ic::T` from a $unit class: golden unsupported_typespec
   `sp::T`, ours the typedef (pristine too; the law does not fire).
5. h05: `ic::T` as a local variable type and a cast in a package class:
   golden binds the typedef, ours unsupported (pristine too).
6. h06: `ic#(int)::T`: golden resolves, ours 414's unsupported (abstention).
7. k04 enum, k08 type(): the fix's abstentions.

Not run: n01 (interface class declared after its implementer) and n08 (a
forward `typedef interface class` in a package before its implementer):
slang rejects both.

## Switch identity

201 sources (the 33 targets, the implementer's 50 cases and 10 residues,
the verifier's 75 cases and 33 residues): with `R11U595_OFF=1
R11V595_OFF=1` the database equals the pristine binary's byte for byte on
all 201. Each switch alone moves only cells of its construct:
IFACELISTED 166, IMPLEMENTS 93, IFACEMETHOD 48, IFACEEXTENDS 22,
IFACERETLOC 20, IFACEGENERIC 13 (Q cells and q05 only), IFACESCOPEDTD 9
(package-home cells only), IFACEWRITER 5 (v08, vp04, w01, f01, f03),
IFACEFOREACH 4 (vc02, f01, g01, g02), R11V595_TDTARGET_OFF 6 (h04, k02,
k03, k04, k06, k08: exactly the six files where the verified binary
differs from the implementer's). 24 files move under no switch.

## Gate

Verified binary (frozen, built from the final tree), every stage but the
downstream one (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`), exit 0:

    probe       regressions=0 conversions=46 changes=0 only-fresh=125 only-committed=0
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0
    svtests     regressions=0 conversions=25 changes=0

The 71 movers are the implementer's, line for line (its 46 probe
conversions and 25 sv-tests conversions); the fix converts no row and
reverts none. Suite rows whose bytes could move: every Surelog-suite and
uhdm2rtlil source that declares an `interface class`, a class with an
`implements` list, or a parameterized class beside an `endinterface`
(InterfaceClassRules, ClassScope, the Google tree) is a SLANG_REJECT or
TIMEOUT row or no row of either corpus, so no compiled suite database
can change (and none changed verdict).

## Landing check (master, land-change 1a)

The patch was rebased on pass 594 (every pass appends a section at the end
of src/law/LawState.h; all are kept).

Pairs rerun on golden v1.94, reading the listed classes, the
`vpiImplements` entries, the `extends` typespecs and the count of
unsupported_typespec objects in golden, in the base binary (the head) and
in the landing binary:

| pair | golden | base | landing |
|---|---|---|---|
| L/l01_unit / L/l06_virtual_twin | the interface class is listed as the virtual class is | not listed / listed | golden's, both; the twin keeps its bytes |
| I/i02_two / I/i03_two_reversed | two entries in the written order (K at 5:20 then J; J then K) | none | golden's, both |
| E/e02_KJ / E/e03_JK | both bases as extends, in the written order | no class | golden's, both |
| E/d02_case / E/d09_case_twin | `Cee, bee` / `Cee, Bee`: the kept base follows the byte order of the names | no class | golden's, both (STRICT_EQUAL) |
| S/s02_pkg / S/s01_unit | `ic::T` resolved in a package (0 unsupported_typespec), kept unsupported in `$unit` (4) | 4 / 4 | golden's, both |
| S/k01_int / S/k02_tdtd (residue) | resolved for `typedef int T` (0), kept unsupported for a typedef of a typedef (4) | 4 / 4 | golden's, both |

Held-out cells (cases/landing, 24): three names implemented in an order
that is neither the declaration's nor the names'; `extends` a class and
`implements`; a class whose base alone implements; a virtual class that
implements partially; a parameterized interface class with and without an
argument; an extends chain of three interface classes; a diamond; `$unit`,
module, class, interface and program homes; the interface class in another
package by a scoped name and by an import; a handle assignment and a call
through it; a typedef, a parameter and a localparam in an interface class;
five prototype forms; an interface class nobody references; end labels; a
forward `typedef interface class`; three bases written in two orders; a
parameterized class that implements with its own parameter; variables,
a queue, an array and a function of the interface class type; scoped
typedef reads in a property, a return type and a formal; a plain and a
parameterized class in a parameterized interface body.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 20 |
| not equal on both, closer (i13, i23: a typedef of an interface class read as `A::T`; i24: classes in a parameterized interface instantiated twice) | 3 |
| Surelog rejects the source (i18, an interface class nested in a class) | 1 |

In the 20 cells the dump of the landing binary is golden's line for line
(19 cells) or differs by one `vpiParent` line behind objects both
comparators read equal (i22). In i13 and i23 every line added is one
golden has. In i24 the classes are listed at the design root as golden
lists them; one `int_typespec` (the default of the class's type parameter)
stands once more than in golden in the section behind the design, where the
base already holds one copy of the plain class's objects less than golden
(two against three): an older difference of that section, not an object
of this law.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 46 conversions and 125 new cases, all EQUAL; sv-tests 25 rows EQUAL
(chapter 8.26: implements, implements_extends, implements_multiple,
cast_between_interface_classes, implemented_class_handle,
name_conflict_resolved, diamond_relationship, partial_implementation;
hdlconvertor std2012 p158, p160_1 and std2017 p194, p196, p199, p200_2,
p202; generic class_test_25 to 29; iface_class_test_0, 1, 2, 9, 10). No
Surelog-suite, uhdm2rtlil or downstream verdict moves.

No database of the Surelog suite or of uhdm2rtlil moved bytes against the
control. One downstream copy did (ibex_top_tracing): its dump is identical
to the control's line for line and the uhdm2rtlil stage's database of the
same test is byte-identical in both sweeps, so it is the serialization
order of one run, not this pass.
