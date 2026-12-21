# Pass 763 (r11u763): the UVM chain after passes 759 and 760

Base: the pushed head 4027cffc7 plus pass 759 as verified plus pass 760 as
delivered (a local base commit, never pushed; "base" below is that tree's
build). The measure is the comparators' chain on the 156 UVM sv-tests rows
(the table of first divergences after every scratch build) and on
BuildUVMPkg of the Surelog suite in both modes, with the four equal
UVM-style Surelog rows (SimpleUVM both modes, Scoreboard default, SeqDriver
both modes, MiniAmiq both modes) after every build. No Surelog run on a UVM
row or on BuildUVMPkg: every golden comes from the cache.

No independent verifier has run on this pass yet; the master assigns one.

The base's 118 rows at `constant` 3426:48 (an enum constant under a
comparison in an out-of-body method, folded by golden) are pass 762's
cause and are not touched here.

## The table by cause

| # | First divergence | Where | Cause | Law |
|---|---|---|---|---|
| 4 | `unsupported_typespec (uvm_lru_cache::size_t)` 150:66: golden the placeholder, ours the base class's typedef | `function uvm_lru_cache::new(..., uvm_lru_cache::size_t max_size = 256)`: a formal written through the class that INHERITS the typedef | Surelog repairs a class-scoped name only under `<declaring class>::<typedef>` (vsd11's reach); the formal path asked only the typedef's target | § clsScopedTdFormalReach763 |
| 6 | `ref_typespec (uvm_pkg::uvm_dpi_regcomp::regex)`: golden stamps the actual with the DPI formal's typespec, ours bare | `return uvm_re_comp(regex, .deglob(0));` in uvm_svcmd_dpi.svh, which uvm_dpi.svh includes BEFORE uvm_regex.svh imports `uvm_re_comp` | the forward-callee half of § pkgRetCalleeDeclaredFirst8v holds for a subroutine body only; a DPI import declared later is known to the evaluator | § pkgRetLaterDpiCalleeStamped763 |
| 5 | `array_var (uvm_pkg::uvm_lru_cache::keys::key)` 277:18: golden array_var, ours int_var | `foreach (m_hash[key])` over `protected node_type m_hash[KEY_T]` in the out-of-body `uvm_lru_cache::keys` | a property keyed by a TYPE PARAMETER is listed with an array_typespec without an Index_typespec, so getSimpleVarFromTypespec makes an array_var sharing it | § assocTypeParamKeyLoopVarArr763 |
| 7 | `logic_var (apb_agent_pkg::rq)` 1694:32: golden a bare logic_var, ours a typed class_var | an importing user package's copy of uvm_component::new's hoisted local `uvm_resource_types::rsrc_q_t rq` | § clsTdImpVarIsBareLogic751's rule (a class copy) holds for the importing package's clone and for the importing module's hoist too | § impCopyClsTdVarIsBareLogic763 |
| 8 | `class_typespec (uvm_resource)` 53:3: golden three class_typespecs with the type_parameter / param_assign pair, ours one | the importing package's copies (both views) of the hoisted `uvm_resource#(TYPE) __tmp_rsrc__` (`uvm_resource_builtin_int_read` in uvm_component::new) | pass 760's § clsImpCopySpecPair760 covers a class's copy, not an importing package's | not taken: next cause, minimal cell tools/probe/r11u763repro/cases/N/n01 (golden 3 pairs, ours 1, both modes, Surelog log clean) |

Cause 4 is golden's rule, not an error: Surelog prints no `ERR:` and no
`SNT:` for any U cell in either mode (only the `No timescale` warnings and
the elaboration notes), so the placeholder is the specification.

Rows (first divergence of the 156 UVM rows, the row's tsv in scratch):

| First divergence | Base | After 4 | After 5, 6 | Final |
|---|---|---|---|---|
| `constant` 3426:48 (pass 762's) | 118 | 118 | 148 | 148 |
| `unsupported_typespec (uvm_lru_cache::size_t)` 150:66 (cause 4) | 16 | 0 | 0 | 0 |
| `array_var (...keys::key)` 277:18 (cause 5) | 18 | 18 | 0 | 0 |
| `ref_typespec (uvm_pkg::uvm_dpi_regcomp::regex)` (cause 6) | 0 | 16 | 0 | 0 |
| `logic_var (<pkg>::rq)` 1694:32 (cause 7) | 1 | 1 | 5 | 0 |
| `class_typespec (uvm_resource)` 53:3 (cause 8) | 0 | 0 | 0 | 5 |
| `decompile:` (16.2--assert-uvm, 16.2--assume-uvm: the rows' own modules) | 2 | 2 | 2 | 2 |
| `package uvm_pkg` (uvm_param_vif_config_db) | 1 | 1 | 1 | 1 |

"After 5, 6" is the build with laws 4, 5 and 6. The build in between (laws
4 and 5) had its cells run but not the row table (a slip: the table was
taken after the next build only). The 34 rows that left causes 5 and 6
went to the 3426 cause (30) or to cause 7 (4, beside the one row that was
there at base); law 7 moved those five to cause 8. The base's `rq` row was named "the row's own code" by pass 760:
that was wrong, it is cause 7.

No row converts. BuildUVMPkg reads NOT_EQUAL at `constant` 47752:48 (pass
762's cause) before and after, both modes. SimpleUVM (both), Scoreboard
(default), SeqDriver (both), MiniAmiq (both) read STRICT_EQUAL after every
scratch build.

## The laws

### § clsScopedTdFormalReach763 (src/TaskFuncEmit.cpp, `R11U763_FORMALREACH_OFF`)

The formal's catch-all (§ classScopedTdFormalUnsupported34) asked only the
typedef's written target. It now asks reach first, as the local's law does:
a formal written `<A>::<td>` (two segments) where `td` is found in A but
declared in another class (A's base, at any depth) is the placeholder
`unsupported_typespec (<A>::<td>)`, whatever the target. The span is the
234 rule (`A::` without a direction, the whole name with one; u16); the
placeholder carries the home package in an out-of-body method and nothing
in-body (u09). Pairs: U/u01 against u05 (the same formal written
`base::size_t`: the typedef), u03 against u15 (the typedef declared in the
class itself), u03 against u09 (instance). Alike: a function, a task, a
constructor with and without a default (u04 u06 u12), a direction (u16),
the UVM shape with parameterized classes (u07), a typedef of a class (u13),
a grandparent's typedef (u14), a package function's formal written through
the derived class (u11). Abstentions: a local (u08: law 11 already gives
the placeholder), a return type (u10: the base's, which also differs from
golden in the return variable's span: residue).

### § assocTypeParamKeyLoopVarArr763 (src/StmtEmit.cpp, `R11U763_TPKEYPROP_OFF`)

A foreach over a class property declared `<elem> m[<K>]` where K is a type
parameter of the class (one dimension, on the declarator), in a method body
compiled outside the class, makes an array_var bound to the property's own
array_typespec (pass 753's drain, the same object golden shares). Pairs:
F/f02 (`int m_hash[K]`) against f03 (`[int]`: the int_var on the index),
f02 against f04 (in-body: the base's reference). Alike: the UVM shape (f01),
a class handle element (f10), a string default key in a task (f12), `this.`
(f07), an inherited property keyed by the base's parameter (f08), a method
returning a queue typedef (f05). Abstentions: a class of a module (f13, the
base's, equal), a local keyed by a type parameter (f06: golden an array_var
over an array typespec of vpiArrayType 1 spanned without the bracket;
residue), a key written as a typedef (f09, f11: golden binds the typedef at
the index; the base's residue).

### § pkgRetLaterDpiCalleeStamped763 (src/ExprEmit.cpp, `R11U763_LATERDPI_OFF`)

In § pkgRetTopCallArgFormalTs8's window (the top `return` of a package
function), a call to a DPI import declared later in the same package
stamps its actuals as a callee declared earlier does. Pairs: R/r08 against
r10 (a function declared later: bare). Alike: a named actual (r09, the UVM
shape), two references (r11), an operation (r14). Outside the window, as
before: an assignment (r13) and a void call statement (r12) stay bare; a
DPI import declared earlier is the base's (r01 to r07).

### § impCopyClsTdVarIsBareLogic763 (src/ParamEmit.cpp, `R11U763_IMPCLSTDVAR_OFF`)

emitPackageVar, for a copy (the variable's home package is not the package
being listed, or the importing module's hoist): a variable whose declared
type is a typedef declared in a class is a logic_var with no typespec,
spanned at the name, automatic and visibility kept. Pairs: K/k01 (an
importing package with a class) and k02 (without one) against the home
package's own typed entry in the same cells, k10 (a typedef of another
package: typed copy). Alike: a typedef of a plain class (k06) and of an int
(k03), a package variable (k08), a module's import (k05); in k03, k05, k08
the copy is golden's and the cells keep base divergences elsewhere (k03 and
k09: the home's int entry is missing in ours; k05: the module's net and
typedef listing; k08: golden marks the home's class_var automatic).
Abstentions: an unpacked typedef or a declarator dimension (k07: golden
logic_var, ours array_var: residue), a variable written as a specialization
(k04, cause 8's domain).

## Switches and identity

`R11U763_OFF=1` gives base.bin's bytes on all 55 cells of
tools/probe/r11u763repro/cases in both modes (pn=SAME 55 of 55, d and e).
The 287 cells of tests/probe r11u753repro, r11u758repro, v11u758repro,
r11u751repro, r11u754repro, r11u504repro, r10buvm8repro (the four laws'
neighbours, held out) read byte-identical to the base (parse view). The 30
cases of pass 760 and four of pass 759 read STRICT_EQUAL in both modes on
the base and on the final build. The master's held-out cells lc760 q01 q02
and lc759 c01 are byte-identical to the base (c01: `byte_t` logic_typespecs
golden 8, base and final 10 = golden's 8 plus the two at the out-of-body
task formal, as pass 759's verifier predicted).

## Residues

- U/u10: a return written through the derived class: the return
  variable's span (golden the oob definition's type, ours the typedef).
- F/f06: a local keyed by a type parameter (golden array_var over a static
  array typespec); F/f09, F/f11: a key written as a typedef.
- K/k07: an unpacked class typedef's import copy (golden logic_var);
  K/k03 and K/k09: the home package's entry typed by an int class typedef is
  missing in ours; K/k08: golden's home class_var is automatic; K/k11: the
  home entry of a ctor local typed by a bare package typedef of a
  specialization is a logic_var in golden.
- Cause 8 (N/n01), next.

## Surelog bugs

None new. Pass 760's "Surelog bug by LRM 8.23" for cause 4 is withdrawn
as a reason to stop: Surelog prints no message there, so the placeholder
is golden's output and is reproduced.

## Cells

tools/probe/r11u763repro/cases: U (cause 4), R (cause 6), F (cause 5),
K (cause 7), N (cause 8, the next). Equal cases with LAW files:
tests/probe/r11u763repro/cases (35, STRICT_EQUAL in both modes).
Every evidence cell instantiates its class in a module where the law is
about a class; Surelog's logs are free of `ERR:` and `SNT:` in both modes.
