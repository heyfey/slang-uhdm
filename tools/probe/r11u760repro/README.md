# Pass 760 (r11u760): the UVM chain after pass 758, from `class_typespec (uvm_resource)`

Base: the pushed head cfb27f251 plus pass 758 as verified (a local base
commit, never pushed; base binary = that tree's build). Every "base" below
is that binary. The measure is the comparators' chain on the 35 UVM sv-tests
rows whose first divergence was `class_typespec (uvm_resource)` 53:3, with
the table of first divergences of all 156 UVM rows after every scratch
build, and the four equal UVM-style Surelog rows (SimpleUVM both modes,
Scoreboard default, SeqDriver both modes, MiniAmiq both modes) after every
build. No Surelog run on a UVM row; every row's golden comes from the cache.

No independent verifier has run on this pass yet; the master assigns one.

## The table by cause

| # | What differs (first divergence) | Where | View | Cause | Taken |
|---|---|---|---|---|---|
| 1 | `class_typespec (uvm_resource)` 53:3: golden the class name token with a type_parameter and param_assign pair, ours the bare package listing copy | the copy of the hoisted constructor local `__tmp_rsrc__` (`uvm_resource#(TYPE)`) that a class of the compilation unit or a module (`work@packet_out`, `work@env`) takes through the $unit import | parse | Surelog recompiles the copied variable's type in the class's own scope, misses the `<class>::G` probes and builds a fresh specialization | yes: § clsImpCopySpecPair760 |
| 2 | `ref_typespec (uvm_pkg::uvm_cache::m_max_size::size_t)`: golden a copy of the class typedef with an alias, ours the listing | `protected size_t m_max_size;` in uvm_cache (`typedef int unsigned size_t;`) | parse | compileDatastructureTypespec clones a class typedef's SimpleType for every reader | yes: § clsPropOwnTdAliasCopy760 |
| 3 | `ref_typespec (size_t)`: golden an unparented copy with alias, ours the listing | `pure virtual function size_t size();` in uvm_cache | parse | the same clone at the pure virtual prototype's return | yes: § pureRetOwnTdAliasCopy760 (and § inheritedTdRetNoTwin760, which keeps law 412's twin off an inherited typedef so the copy count stays golden's) |
| 4 | `unsupported_typespec (uvm_lru_cache::size_t)` 150:66: golden a placeholder, ours the base class's listing | `function uvm_lru_cache::new(..., uvm_lru_cache::size_t max_size = 256);`, a scoped name of a typedef the class INHERITS | parse | Surelog does not find an inherited typedef through `Derived::` (a Surelog bug, LRM 8.23) | no: named, minimal cell U/u01; the chain stops here |

Rows (first divergence of the 156 UVM rows):

| First divergence | Base (rows) | Final (rows) |
|---|---|---|
| `class_typespec (uvm_resource)` 53:3 | 35 | 0 |
| `ref_typespec (uvm_pkg::uvm_component::CONFIG_DEFAULT)` (pass 759's) | 120 | 120 |
| `package uvm_pkg` | 1 | 1 |
| `unsupported_typespec (uvm_lru_cache::size_t)` 150:66 (cause 4, Surelog bug) | 0 | 16 |
| `array_var (uvm_pkg::uvm_lru_cache::keys::key)` 277:18 (golden array_var loop variable, ours int_var; the base's, reached first by uhdm-cmp's walk in these rows; cause 5, not taken) | 0 | 18 |
| `logic_var (abc_pkg::ABC_layering::rq)` 1694:32 (the row's own code; not taken) | 0 | 1 |

No row converts. All 156 rows read NOT_EQUAL before and after. The chain
of the 35 rows ran through causes 1 to 3: every row passed
`uvm_resource`, then `m_max_size::size_t`, then the pure prototype's
`size_t`. The rows then stop at cause 4 or 5 (which one comes first
depends on the walk), or at their own code. Each of causes 1 to 3 was
taken by its own scratch build, with the table after it: 35 rows moved
off cause 1 (34 to cause 2, one to `rq`), and 34 off cause 2. The 120
CONFIG_DEFAULT rows and the uvm_pkg row did not move in any build. The
four equal UVM-style Surelog rows stayed STRICT_EQUAL after every build,
and BuildUVMPkg stayed at CONFIG_DEFAULT in both modes.

## The laws

| Law | Switch | Site | Cases |
|---|---|---|---|
| § clsImpCopySpecPair760 | `R11U760_CLSIMPSPEC_OFF` | src/ModuleEmit.cpp, classInheritsContainerImports23 | tools/probe/r11u760repro/cases/C (law cells), tests/probe/r11u760repro/cases/C (bare boundaries) |
| § clsPropOwnTdAliasCopy760 | `R11U760_CLSPROPTDCOPY_OFF` | src/UhdmExporter.cpp, the write-phase class property typespecs | tests/probe/r11u760repro/cases/S |
| § pureRetOwnTdAliasCopy760 | `R11U760_PURERETTDCOPY_OFF` | src/TaskFuncEmit.cpp, the pure virtual prototype's return | tests/probe/r11u760repro/cases/P |
| § inheritedTdRetNoTwin760 | `R11U760_INHERITTWIN_OFF` | src/TaskFuncEmit.cpp, inside § tdAtomRetAliasTwin412 | tools/probe/r11u760repro/cases/P (p10, p12) |

`R11U760_OFF=1` gives the base binary's bytes on every cell of the grids in
both modes (80 cells, 160 runs, all byte-identical). No law adds a step
before the save. The
clauses, each a golden pair or a named abstention with its cell, are in
CLAUSES.

### § clsImpCopySpecPair760

Surelog hoists the locals of an out-of-body constructor into the package's
listing (CompilePackage::collectObjects_ does not stop at the constructor),
and every importer copies the package variable. A class copies it through
TestbenchElaboration::bindProperties_ (:878), which compiles the variable's
type again in the class's scope. compileTypespec's probes
(CompileType.cpp:2251-2266: the class definition by name, `<class>::G`,
`<class's parent scope>::G`) hit only for a class of the generic's own
package; for a class of the compilation unit, of a module or of another
package they miss, and compileDatastructureTypespec's ClassDefinition arm
(:963-1060) builds the class_typespec:

- span: the class NAME token (`uvm_resource` 53:3-53:15);
- one type_parameter and one param_assign per ordered argument written for
  a type formal, at the formal for a keyword argument; for a typedef or a
  class NAME, unlocated, over a copy of the typedef named by it with its
  vpiTypedefAlias on the listing; a value argument and an empty `#()` write
  nothing;
- parent: none when a module also copies the variable (makeVar_'s
  ClassDefinition arm finds the Signal already bound), the variable
  otherwise (no module copy: c23; no module at all: c14).

A package item `G #(x) v;` with no keyword type argument is parsed by
Surelog as a net declaration with a delay and stays bare everywhere (c05,
c08; the law returns). A named argument is left to the base (d02).

Residue on the rows: a class of a user package that imports both uvm_pkg
and another user package holds two copies of each hoisted local in golden
and in ours. Golden writes the pair on both copies. Ours writes it on the
first only, and the second (reached through the other package's import)
stays bare and parented at a reference. In uvm_ac_config_db that is 28 of
84 class copies; no object is added.

Residues of this construct (the base's, untouched): the package listings
(golden parented at the variable, the top package's with the pair), the
module instance copy (golden ONE object for both readers, with the pair),
the def-view logic_net (golden the whole `G#(...)` span with the pair), the
own-package class copies (golden bare and unparented, ours parented at a
reference and, for a hoisted local, spanned over the arguments). The
elaborated view of every hoisted-constructor-local cell has no golden:
Surelog dies after "Elaborating UHDM..." (c01, c03, c09-c13, c17-c19, c22,
c24, c25, b01).

### § clsPropOwnTdAliasCopy760

A class typedef holds no typespec of its own in Surelog, so
compileDatastructureTypespec walks the TypeDef to its SimpleType and
clone_trees that type for the reader, hanging a vpiTypedefAlias onto the
listing (CompileType.cpp:907-955). For a class PROPERTY typed by the bare
name of a typedef its own class declares, of a keyword integer type, a
scalar or a packed bit/logic vector, golden writes that copy: the
listing's name and span, parented at the property, its alias reference
named `<property full name>::<typedef>`. Ours bound the listing.
Boundaries: the same typedef in the package (s17), a packed struct (s15:
the Struct arm returns the listing), an inherited typedef (s24), the class
scoped spelling (s29). Abstains: string, real, enum (the base differs at
the listing: s18, s30, s16), a typedef of a typedef (s25, s28), a local of
a class function (s19, golden an unparented copy: not taken).

### § pureRetOwnTdAliasCopy760

The same clone at a pure virtual prototype's return written as the bare
name of its own class's typedef of a keyword integer type or a packed
bit/logic vector: an unparented copy, alias named by the typedef (the
shape § tdAtomRetAliasTwin412 writes for a defined function). Boundaries:
packed struct (p02), package typedef (p07). Abstains: an inherited typedef
(p04, golden a ref_var: the base's int_var), string (p09).

### § inheritedTdRetNoTwin760

§ tdAtomRetAliasTwin412 minted its twin also when the function's class
inherits the typedef; golden binds the listing there (p10 extern virtual
prototype; p12 without a pure prototype; v11u747repro/landing/z02). With
§ pureRetOwnTdAliasCopy760 the twin moved to its golden reader (the pure
prototype) and this narrowing keeps the count. The binding is written in
the guard because the prototype's reference holds the definition's
placeholder by then. In-body virtual functions returning an inherited
typedef are ref_vars in golden (p11, the base's int_var): residue. The
guard reads "a class other than the function's own", so it also reaches
a return written `K::i_t` with K an unrelated class
(tests/probe/v11u206repro/cases/D/d03). That case moved nearer golden in
the gate: strict `line(2)` became `line(1)`.

## Grid coverage

78 cells (X/x01 and x02 are illegal for Surelog and are kept only as bug
records), each run in the parse mode and the elaborated mode. Each cell
was checked to be legal: no `ERR:` or `SNT:` in Surelog's log, no error in
slang's. Every exit status was 0.

- Strictly EQUAL: 38 cells in each mode on the final binary, against 17
  on the base. The 30 under tests/probe/r11u760repro are equal in both
  modes.
- The databases differ from the base on 45 cells in the parse mode and
  on 32 in the elaborated mode. 14 hoisted-local C cells and b01 have no
  elaborated golden.
- Objects that neither golden nor the base has: 0 by reader.
  - The only per-key count above both is the unparented
    `class_typespec 'res'` key of the C cells. Ours there are the class
    copies, which golden also writes unparented (checked reader by reader
    with ctsrefs). The excess is the base's package-listing copies, which
    golden parents.
  - No other key in any cell, either mode, has a count above both golden
    and the base.
- The probe cases of passes 747, 751, 753 and 758 (1114 cells, both
  modes) give the base's bytes, except two cells that move nearer golden:
  - tools/probe/r11u747repro/cases/R/k10: order-free distance 18 against
    the base's 28, parse mode;
  - tools/probe/v11u747repro/landing/z02: base CMP_FAIL, ours
    STRICT_NOTEQUAL; no new object.

## Surelog bugs

1. `Derived::td` where td is a typedef of the base class (LRM 1800-2017
   8.23: the class scope resolution operator reaches inherited members):
   golden binds an `unsupported_typespec (lru::size_t)` instead of the base
   class's typedef. Minimal source: cases/U/u01 (the row's fourth cause).
2. A class declared in a module and referenced from a generate block of
   that module (cases/X/x02), or declared inside the generate block
   (cases/X/x01): `[ERR:CP0317] Undefined type "cache"` (LRM 1800-2017
   A.1.4: a class declaration is a package_or_generate_item_declaration;
   23.9 name lookup reaches the module scope).
3. The elaborated view (`-elabuhdm`) of a package holding a specialized
   constructor local imported into $unit dies after "Elaborating UHDM..."
   with no database (cases/C/c03 and the others named above).

## Prediction for the gate

Written before the gate (one run, `probe surelog svtests`, final binary):

- probe: `regressions=0`. The 30 new cases under tests/probe/r11u760repro
  and pass 758's 87 cases are fresh rows, EQUAL. Nothing else moves; the
  neighbouring passes' cases gave the base's bytes.
- surelog: `regressions=0`. SimpleUVM, Scoreboard, SeqDriver and MiniAmiq
  stay equal, and BuildUVMPkg stays not equal in both modes. A row can
  convert only where a class property or a pure virtual prototype is typed
  by its own class's integer typedef and nothing else differs. None is
  expected by name.
- svtests: `regressions=0`. The 156 UVM rows stay NOT_EQUAL. The same
  possible conversions among non-UVM class rows; none expected by name.

## Gate and content scan

The gate ran `probe surelog svtests` once, on the final binary. It exited
0.

- probe: `regressions=0 conversions=0 changes=1 only-fresh=117`. The
  fresh rows are the 30 cases of this pass and pass 758's 87, all EQUAL.
  The one change is tests/probe/v11u206repro/cases/D/d03, STRICT_NOTEQUAL
  `line(2)` to `line(1)`, nearer golden (§ inheritedTdRetNoTwin760, not
  predicted by name).
- surelog: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

The content scan ran against the control of the head with pass 758
(558c4dd6f). 189 databases differ from the control:

- 30 are this pass's new cases, absent from the control.
- 2 are RAW_STRICT_EQUAL: probe r11u123canon t07 and sv-tests
  generated/tnoc/tnoc. tnoc has the same per-key object multiset as the
  control.
- 157 are NOT_EQUAL:
  - the 156 UVM rows;
  - BuildUVMPkg in both modes;
  - v11u206 d03.
- Read against golden, these move nearer by key distance and add no
  object:
  - testbenches/uvm_monitor_env: 12808 to 12662;
  - generated/uvm-examples/uvm_ac_config_db: 99304 to 98894;
  - BuildUVMPkg default: 4620 to 4618.
- The only per-key count above both golden and the base is the
  unparented `class_typespec 'uvm_resource'` key. That is the class copies
  turning unparented as golden writes them (the reader table above).
