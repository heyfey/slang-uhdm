# r11u595repro: Surelog v1.94 compiles `interface class` as a class (implementer pass 595)

Base 9871d80e5 (the pin move to Surelog / UHDM v1.94 and uhdm2rtlil v0.71.2,
plus the landings of passes 588, 589, 590, 591 and 593). Matrix slang v12.2,
Surelog / UHDM v1.94. Direction in every diff: LHS / `-` / golden = Surelog
v1.94; RHS / `+` = ours. No independent verifier has run on this pass yet.

## Census head and the change behind it

Head: golden's first difference is a `vpiImplements` field under the design
or a module_inst that ours lacks, an object under the design that ours lacks
(a class_defn of an interface class, a package or module that holds one), or
a `vpiName` under the design (the design's allClasses vector, uhdm-cmp prints
the container): 33 probe cases of passes 137, 247, 301, 308, 408, 414, 417,
433, 462, 501, 514 that were EQUAL or STRICT_NOTEQUAL on v1.92, and 29
sv-tests rows (the 8.26 interface-class tests, generic/iface, generic/class
class_test_25..29, hdlconvertor's class pages).

It is one change of Surelog and one of UHDM:

- Surelog bfefcc6116 "sv-tests: interface classes, ..." (v1.92..v1.94):
  interface classes become real classes. ResolveSymbols.cpp
  createFastLookup, CompilePackage.cpp / CompileModule.cpp / CompileProgram.cpp
  collectObjects_ collect `paInterface_class_declaration` beside
  `paClass_declaration`; CompileClass.cpp compiles its typedefs, parameters
  and its methods (`case paInterface_class_method`), marks the class_defn
  virtual (compile_class_parameters_), and files every name of the
  `implements` list (of an interface class's `extends` list) as an
  implements placeholder, an interface class's names also as base classes
  (compile_interface_class_type_). TestbenchElaboration.cpp
  bindBaseClasses_ / bindImplements_ bind them.
- UHDM 55a86e5 "class_defn implements": class_defn gains `implements`
  (vpiImplements 5018), a vector of `extends`.

v1.92 wrote nothing of an interface class (§ ifaceClassNotListed408 and the
laws around it reproduced that). The laws of this pass take those cells over
under their own switches; with `R11U595_OFF=1` the binary writes the base's
bytes (84 files compared, 0 differ: the pass cases, the residues and the 33
targets).

## Laws (switch `R11U595_<NAME>_OFF`; `R11U595_OFF` drops the pass)

| law | switch | site | rule |
|---|---|---|---|
| § ifaceClassListed595 | IFACELISTED | UhdmExporter.cpp emitClassDefn; the three listing sites of § ifaceClassNotListed408 (design, package: UhdmExporter.cpp; module: ModuleEmit.cpp) | an interface class's class_defn is listed wherever a class's is ($unit, package, module, interface body via § caIfaceClassIsDesignRoot98, program); it is vpiVirtual and carries its file and END but no start line/column (golden 0:0-2:9) |
| § ifaceMethodProto595 | IFACEMETHOD | TaskFuncEmit.cpp, the pure-prototype shell | an interface class method spans its function/task prototype (keyword to `)`), no vpiVirtual, no vpiDPIPure (the `virtual class` twin: 4:3-4:15 with both flags) |
| § classImplementsList595 | IMPLEMENTS | UhdmExporter.cpp emitClassDefn (registration, LawState.h pendingImpl595) and drainPendingExtends | vpiImplements: one extends per name of the class's own implements list (an interface class's extends list), written order, parented at the class, spanned at the name's FIRST identifier; class_typespec of the same span named as written (identifiers joined by `::`, no parameter assignment), bound to the interface class |
| § ifaceClassExtendsBase595 | IFACEEXTENDS | UhdmExporter.cpp drainPendingExtends | an interface class's extends list also gives a vpiExtends per name (each extended class lists it in vpiDerivedClasses, in the design-wide order of § derivedClassFullNameOrder422); the class keeps the one LAST in written-name order (Surelog's base-class std::map) |
| § ifaceClsRetVarAtType595 | IFACERETLOC | TaskFuncEmit.cpp, the return half of § ifaceClsScopedArgUnsup414 | the return variable of a function returning `ic::T` spans the written `ic::T` (it copied the typedef typespec's span, which became the interface class's typedef object once the class is listed) |
| § ifaceProtoFormalWriter595 | IFACEWRITER | UhdmExporter.cpp, § unitTdPureProtoFormalWriter301's writer scan | takes over 301's interface-class exclusion: an interface class's pure prototype formal is a writer of a $unit struct/union typedef's span like a virtual class's |
| § foreachIfaceClassIsClass595 | IFACEFOREACH | StmtEmit.cpp, § foreachIfaceClassAbstain417v | takes over 417v's abstention: a foreach array named like an interface class binds the class (class_var over class_typespec), as for any class |
| § ifaceScopedTdResolves595 | IFACESCOPEDTD | TaskFuncEmit.cpp, both halves of § ifaceClsScopedArgUnsup414 (helper ifaceTdResolves595) | 414's unsupported_typespec for a written `ic::T` stands down when the interface class is declared in a PACKAGE (v1.94 registers it there and the name binds the typedef's own object: golden S/s02_pkg, probe v11u414repro VI/vi08); a $unit interface class still does not resolve (S/s01_unit). A MODULE home resolves in golden too (S/s03_mod, s06_mod_noimpl, sv-tests 8.26.3--type_access_implements) but abstains here: the module class's typedef object is not in typedefTs when the method is emitted |
| § ifaceBodyGenericClassListed595 | IFACEGENERIC | UhdmExporter.cpp, § caIfaceClassIsDesignRoot98's interface-body walk | a parameterized class of an interface body is listed at the design root from its default specialization, as the plain one is (a pre-existing gap the interface class q05 shape needs; golden q01 lists `class A #(type T=int)` of an interface too) |

Older laws taken over (never edited in place; each keeps its code under its
own switch, guarded by ours):

- § ifaceClassNotListed408 (three sites): `lawOn(408) && !lawOn(595,
  IFACELISTED)`. Pair showing the old behaviour gone: tests/probe/r11u408repro
  cases IC/ic01 (v1.94 golden lists `work@base_ic`) and this pass's L/l01_unit.
- § unitTdPureProtoFormalWriter301's interface-class exclusion ("An
  INTERFACE class's prototypes stay non-writers"): v08_iface_class golden
  v1.94 puts s_t at 4:32-4:35; W/w01 against W/w02.
- § foreachIfaceClassAbstain417v: v11u417repro VC/vc02 golden v1.94 binds
  class_var / class_typespec (b); F/f01 against F/f02.

## Clauses (also tools/probe/r11u595repro/CLAUSES)

| law | kind | clause | evidence |
|---|---|---|---|
| ifaceClassListed595 | B | `interface class` vs `virtual class`: listed in both, start location only on the virtual class | L/l01_unit, L/l06_virtual_twin |
| ifaceClassListed595 | B | vpiVirtual on the interface class, none on the plain class | L/l01_unit, L/l07_plain_twin |
| ifaceMethodProto595 | B | the prototype's class is an interface class | M/m01_iface, M/m02_virtual_twin |
| classImplementsList595 | B | the header writes an implements list | I/i01_one, I/i16_no_implements_twin |
| classImplementsList595 | B | written order | I/i02_two (K, J), I/i03_two_reversed (J, K) |
| classImplementsList595 | B | span at the first identifier, name joined by `::` | I/i05_scoped_long (`pkg::Iface` 6:20-6:23), I/i17_imported_long (`Iface` 6:20-6:25) |
| classImplementsList595 | B | parameter assignment dropped | I/i07_param (`I#(logic [N-1:0])` -> `I`), I/i18_param_default (`I`) |
| classImplementsList595 | B | only the class's own clause | I/i08_base_only, I/i09_extends_and_implements |
| ifaceClassExtendsBase595 | B | an extends list gives vpiExtends and vpiDerivedClasses | E/e01_one, E/e08_no_extends_twin |
| ifaceClassExtendsBase595 | B | last in written-name order, not written order | E/e02_KJ, E/e03_JK (both keep K) |
| ifaceClassExtendsBase595 | B | not the declaration order of the extended classes | E/e03_JK, E/e04_JK_Jfirst (both keep K) |
| ifaceClsRetVarAtType595 | A | the scoped prefix is an INTERFACE class (414's gate): golden does the same for a virtual class (class_var over the written `ic::i_t`, unsupported_typespec), ours binds the typedef there | tools/probe/r11u595repro/cases/R/r02_virtual_ret |
| ifaceProtoFormalWriter595 | B | an interface class pure prototype formal writes the $unit typedef span | W/w01_iface_proto_writer, W/w02_iface_no_proto |
| foreachIfaceClassIsClass595 | B | an interface class named like the array | F/f01_iface_named_array, F/f02_no_class_twin |
| ifaceClassListed595 | B | no vpiEndLabel on an interface class's `endclass : I` (a virtual class keeps it) | L/l08_endlabel_iface, L/l09_endlabel_virtual |
| ifaceScopedTdResolves595 | B | the interface class's home is a package (binds the typedef) vs $unit (414's unsupported) | S/s02_pkg, S/s01_unit |
| ifaceScopedTdResolves595 | A | a module home: golden binds the typedef, ours keeps 414's unsupported | tools/probe/r11u595repro/cases/S/s03_mod, s06_mod_noimpl |
| ifaceScopedTdResolves595 | A | only an interface class (414's gate): golden binds unsupported for a $unit VIRTUAL class's `vc::T` too, ours resolves it | tools/probe/r11u595repro/cases/S/s04_unit_vc |
| ifaceBodyGenericClassListed595 | B | in an interface body (design root) vs a module (the module's list) | Q/q01_param_class_in_iface, Q/q02_param_class_in_module |

Grid coverage (cells where golden shows the behaviour, cells the law
reproduces): listing 9/9 scopes, twins and end labels (L, Q/q03); methods 3/3 (M);
implements 18/18 (I: one, two, reversed, scoped short and long, imported,
parameterized with and without assignment, base only, extends and
implements, virtual class partial, module, package, two instances, program);
extends 8/8 (E: one, K,J / J,K / J-first, parameterized, scoped, two derived
classes interleaved with an implementing class); return 1/2 (R, r02 the
abstention); writer 1/1; foreach 1/1; generic in interface 1/1 (Q/q01, and
q03 the interface class); scoped interface-class typedef 4/6 (S: $unit
formal and return, unit function, package; the two module homes abstain).
All 50 pass cases under tests/probe/r11u595repro read STRICT_EQUAL on the pass
binary; their dump diffs that remain (E/e07, F, I/i07, I/i12, I/i13, I/i18)
are in the weaklyReferenced tail only (the order of unreachable
class_typespecs), which no comparator reads.

Not measured, left as is: a nested class's implements (Surelog fails on
`class Outer; interface class I; ... class C implements I;` — no golden),
an `implements` name the slang side cannot bind (slang rejects it).

## Targets

Probe (33): 30 read STRICT_EQUAL on the pass binary. The three that do not
are the next cluster (below): r11u414repro IT/it02, v11u414repro VA/va24,
v11u414repro VI/vi07.

sv-tests (29), predicted from single runs on the pass binary: 25 convert
(8.26.2 implements / implements_extends / implements_multiple, 8.26.5 x2,
8.26.6.1, 8.26.6.3, 8.26.7, generic/class class_test_25..29,
generic/iface iface_class_test_0/1/2/9/10, hdlconvertor std2012 p158,
p160_1, std2017 p194, p196, p199, p200_2, p202). Four do not:

- chapter-8/8.26.3--type_access_implements: a MODULE interface class's
  `ihello::int_t` (the abstention of § ifaceScopedTdResolves595, S/s03_mod).
- chapter-8/8.26.3--type_access_extends: a pure prototype's formal typed by
  an inherited class typedef (`int_t v1`), the next cluster below.
- hdlconvertor_std2017_p737: not this head. A module whose type parameter
  has no default (`type T2`) is a top in golden (design work@M); ours writes
  an `unnamed` design and binds `T = C` to a logic_typespec. Next cluster
  elsewhere (uninstantiated top with a defaultless type parameter).
- hdlconvertor_std2017_p482: not this head. Golden lists the property_decls
  of a clocking block (`clocking ... property p1; ... endproperty`) under
  the module; ours does not. Next cluster elsewhere.

## Next cluster: formals of a PURE PROTOTYPE typed by a class typedef

Not started (a separate rule of the pure-prototype formal path, shared with
`virtual class`, so not a v1.94 change of interface classes alone). Golden
v1.94, residues under tools/probe/r11u595repro/cases/P:

- `pure virtual function void f(T a);` with `typedef int T;` in the class
  (P/f01_int_vc, P/f01_int_ic; logic [3:0]: P/f02_logic_ic): golden binds a
  twin of the typedef's typespec AT THE USE SITE (int_typespec (T) 3:32-3:33,
  vpiTypedefAlias to the declaration); ours binds the declaration's object
  (2:11-2:14). This is § clsTdArgAliasTwin414 for an ordinary method's formal,
  which the pure-prototype path does not run; golden also does it for a
  logic typedef with a range, which 414's kind list excludes.
- `pure virtual function void f(c::T a);` (P/f03_scoped_vc, P/f03_scoped_ic)
  and `ic::T` from another class (P/f06_icscoped_in_vc): golden binds an
  unsupported_typespec named as written spanning `c::` (414's rule), ours the
  resolved typedef.

Targets waiting on it: IT/it02 (`v_t a`), VA/va24 (`T a`), VI/vi07
(`ic::T a`).

## Gate (stages probe and svtests on the pass binary; surelog,
uhdm2rtlil and downstream not run)

    probe:   regressions=0 conversions=46 changes=0 only-fresh=50 only-committed=0
    svtests: regressions=0 conversions=25 changes=0

Probe conversions (46): the 30 targets above and 16 older cases that hold
an interface class and were not equal on v1.92 either (r11u143verify
p137_purevirt/pv02_iface_class_task, r11u231repro PV/v10, r11u408repro
IC/ic04 ic05, v11u176repro CM/c09_interface_class, v11u188repro K/kp07,
v11u216repro T/t10, v11u223repro A/a06_ifaceclass, v11u271repro
VT/vt05_iface_class, v11u279repro VC/vc16_extends_and_implements,
v11u408repro VI/vi06 vi08 vi09, v11u414repro VI/vi08 (§
ifaceScopedTdResolves595, a package interface class), v11u417repro VC/vc27,
v11u514repro VQ/q04_pkg_iface_class). sv-tests conversions (25): exactly
the 25 predicted above; the four others keep their status. No UVM row
moves (UVM 1800.2 declares no interface class).

Predicted for the stages not run: no Surelog-suite or uhdm2rtlil row has
this head; a row moves only if it declares an `interface class`, an
`implements` list or a parameterized class inside an interface body.
