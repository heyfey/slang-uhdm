# r11u818 — near-golden probe residues of passes 445, 238 and 455

Pass 818 (implementer). Base fc807a3129 (pass 813), binary of the base: the
slot's pristine build. Matrix slang v12.3, Surelog and UHDM v2.3.
Direction everywhere: `<` / LHS / golden = Surelog, `>` / RHS = ours.

## Step 0 (written before any edit)

Every target was run on the base binary in both modes (`-parse` against
ours' default, `-elabuhdm` against `--elabuhdm`), and on the release pair
(Surelog v1.96 against the release exporter, slang v12.2) to see what the pin
move did. On all 24 targets golden v1.96 and golden v2.3 dump identically
and the release exporter differs from v1.96 golden in the same lines as the
base from v2.3 golden: **neither slang v12.3 nor Surelog v2.3 moved any of
them**; they were open on the released matrix too (as cases under
`tools/probe`, outside the gate, until cf6602bd5b moved them in).

### Group A (14 cases: r11u445 SK sk01-sk04, sk07; v11u445 VK vk01, vk03, vk04, vk06-vk10, vk12)

- `-parse`: NOT_EQUAL (uhdm-cmp fails). First difference: the read of the
  foreach loop variable in the body (`s = s + i`) — ours binds it
  (`vpiActual int_var pk::f::i`, an `io_decl` for a formal, a `logic_var`
  for a typedef'd local) in BOTH package listings (allPackages and
  topPackages); golden leaves it unbound in both. The two
  `unsupported_typespec` placeholders are written by both sides; only their
  position in the unreached tail differs (not a judged difference).
- `-elabuhdm`: STRICT_EQUAL on all 14 (golden's elaborator binds the read to
  the loop variable `ref_var` itself, as ours already does).
- Shape: a foreach in a subroutine declared in a package whose loop variable
  has the name of a formal, a subroutine local or a block local enclosing
  the foreach (so Surelog's loop variable stays the `ref_var` over the
  placeholder), and a read of that name in the body.
- Nearest law: § pkgSubLoopVarReadBindsDecl445 (ExprEmit) binds that read to
  the declaration; it reproduced a Surelog of pass 445's time. Its boundary:
  every package subroutine, every iterator kind (foreach loop variable and
  array-method `with` iterator alike).
- Surelog's source (UhdmWriter.cpp lateBinding, the foreach_stmt arm,
  ~3617-3632): a loop variable of the name that is still a `ref_var` sets
  `foreachLoopVar` and the walk stops (`if (foreachLoopVar &&
  !ref->Actual_group()) break;`), so the read stays bare; the elaborator
  binds it later.

### Group B (4 cases: v11u238 B b05_module, b07_module_shadow, b10_iface, b14_task_module)

- `-parse` and `-elabuhdm`: NOT_EQUAL (uhdm-cmp fails on the typespec's
  location). First difference: the iterated reference `ref_var vals` of
  `foreach (vals[i])` in a module (or interface) subroutine whose local
  `int vals[$]` has the name of a member of the enclosing module
  (interface): golden binds the MEMBER's typespec (the module's
  `int vals[4]`'s `array_typespec`, which has no location); ours binds the
  local's own `array_typespec` (located at the local, `6:9-6:15`).
- Shape: subroutine local array named like an instance-body member,
  iterated by a foreach in that subroutine.
- Nearest law: § instBodyMemberWinsFlatLocal238v (StmtEmit) already detects
  the shadow and hands the reference to the deferred drain
  (pendingForeachArrayTs, UhdmExporter), but the drain looks up the
  LOCAL's symbol (`arrayVarArrayTs`), which, now that the local is an
  `array_var`, is the local's typespec. Surelog (CompileStmt.cpp paFOREACH)
  compiles the array name with compileVariable against the enclosing
  DesignComponent, whose own signal of the name gives the typespec.
- Residue cells beside them, same cause, other member kinds:
  tools/probe/v11u238repro B/b09_net (module net: golden binds the net's
  `logic_typespec 4:3`), B/b13_modparam (module parameter: golden binds an
  `int_typespec (vals)` 3:28 carrying the parameter's value, an object ours
  has nowhere).

### Group C (4 cases: r11u455 OC oc01, oc10; v11u455 VB vb01, VP vp01)

- `-parse` and `-elabuhdm`: NOT_EQUAL. First difference: in the TOP
  (elaborated) listing of package q, class C's out-of-body method
  `function int C::g(); return f(v); endfunction`: golden's
  `return_stmt.vpiCondition` is the ARGUMENT `ref_obj v` (whose parent is
  still the func_call `f`, now listed only in the unreached tail); ours is
  the `func_call f(v)`. vp01: `f(v + N)` becomes the operation `v + N`.
- Shape: f resolves (by Surelog) to the imported free `p::f`
  (`$display(a); return a;`) while the class has (or inherits) a method
  named f; the in-class method h with the same body is not folded, nor is
  oc02 (no method named f in the class: EQUAL).
- Nearest law: § oobInheritedCallBindsOwnPkgClone455 (links the call to
  q's clone of p::f); no law folds a call with a non-constant argument.
- Step 0's first reading was "a Surelog bug, not a target". Revised after
  the decode (Group C below): the fold is the share of passes 300, 457 and
  784, which ours already writes when slang's callee is the free function
  (oc02 EQUAL); what differs is only which callee the share reads, and
  Surelog's callee there is LAW C's (§ inheritedNameBindsPkgFn72,
  § oobInheritedCallBindsOwnPkgClone455), a landed law of ours. The binding
  contradicts the LRM; see "Surelog bugs".

## Laws

Three laws, one per cause, each with its own switch; `R11U818_OFF` drops all
three. Every firing traces through `lawTrace(818, ...)` (`R11U818_TRACE`).
No new header, no getenv; one LawState.h section (pass 818).

### § pkgForeachLoopVarReadUnbound818 (R11U818_PKGFEREAD_OFF; ExprEmit, helper foreachLoopVarMember818)

Rule (golden, both package listings): a read of a foreach loop variable whose
name a formal, a subroutine local or a block local declares is left bare.
Surelog UhdmWriter.cpp lateBinding, foreach_stmt arm (~3617-3632): a
same-named loop variable that is still a `ref_var` sets `foreachLoopVar` and
the walk stops unbound. The base wrote that already in modules and $unit
(A/a04, A/a12 golden bare, base bare); only § pkgSubLoopVarReadBindsDecl445
bound it, in package subroutines, as a Surelog of pass 445's time did. The
law decides before that law, under its own switch, for foreach loop
variables only (slang lists them as members of the foreach's block); an
array method's `with` iterator keeps § 445's binding (golden binds it:
A/a02). Clauses and pairs: CLAUSES. The elaborated mode (`-elabuhdm`) is
byte-identical on every cell (golden binds the loop variable there, ours
already did).

### § instMemberTsForeachLocal818 (R11U818_INSTMEMBERTS_OFF; StmtEmit, the foreach iterated-array branch, and the pendingForeachArrayTs drain in UhdmExporter; state instMemberArr818 in LawState.h)

Rule (golden, both views, both modes): in a subroutine of a module,
interface or program, the iterated reference of `foreach (vals[i])` over a
local `vals` whose name a variable or net of the enclosing instance body
also declares binds the MEMBER's typespec: an unpacked array variable's own
array_typespec (read in the drain: an interface emits the member after its
subroutines), a packed variable's or net's declaration typespec. Surelog
CompileStmt.cpp paFOREACH compiles the array name with compileVariable
against the enclosing DesignComponent. § instBodyMemberWinsFlatLocal238v
(pass 238's verifier) already detected the shadow and left the deferred
bind, which read the local's symbol; this law gives the drain the member.
Abstains: an unpacked array net (c19: golden keeps the local's), a member
with no array_typespec of its own (c18, a packed-struct array, an array_net
in Surelog and ours), a parameter (b13), a member not yet emitted that is
not an unpacked array (c21), a port and a typedef'd array (c20, c22), a
subroutine in a generate block (c26: golden keeps the local's), a class
method.

### § oobLawCCalleeShares818 (R11U818_LAWCSHARE_OFF; ExprEmit, the share of § pkgRetCallFoldSharesCalleeRet300 / § oobClsRetCallSharesCalleeRet457)

Rule (golden, class copy of the elaborated package listing, both modes): in
an out-of-body method, an unqualified call that slang resolves to a method
of the class (own: oc10, d08; inherited: oc01, vb01, d10) and whose name the
package reaches as a free subroutine (pkgFreeSubForName72, LAW C's lookup)
is shared exactly as a call slang resolves to the free subroutine (oc02,
EQUAL on the base): Surelog's getTaskFunc found the free function, EvalFunc
runs on it, and the return holds the actual `v` itself. The share's code is
unchanged: it reads the free subroutine in place of slang's callee (a scope
around the old block binds the name `sub` to it), when both take the same
number of arguments; every gate of the share stays (an operation actual,
vp01, abstains as for the free function; callee-later, d11; two property
actuals, d06).

## Grids (tools/probe/r11u818repro/cases, tests/probe/r11u818repro/cases)

Cell runner: Surelog `-parse -nobuiltin -nocache` (and `-elabuhdm`) against
ours (`--nobuiltin`, and `--elabuhdm`); every Surelog log free of `ERR:` and
`SNT:` except B/c10_class_in_module (EL0514 Undefined variable: kept as a
non-evidence cell, named in no clause), every exit status 0, slang rejects
none. Object keys by idlist23 (golden, base, patched; keys of the patched
database above both golden's and the base's count: `new`; golden keys the
base held and the patch lost: `lost`).

| Group | cells | base -> final, parse | elab |
|---|---|---|---|
| A (14 targets) | SK sk01-04, sk07; VK vk01, 03, 04, 06-10, 12 | NOT_EQUAL -> STRICT_EQUAL, 14 of 14 | STRICT_EQUAL, byte-identical |
| A grid | a02-a15 | 8 NOT_EQUAL -> STRICT_EQUAL (a03, a06, a07, a08, a10, a11, a14, a15); a09 NOT_EQUAL -> STRICT_NOTEQUAL type (the nested relist residue, v11u445's); 5 controls equal, byte-identical | byte-identical |
| B (4 targets) | b05, b07, b10, b14 | NOT_EQUAL -> STRICT_EQUAL, 4 of 4 | NOT_EQUAL -> STRICT_EQUAL |
| B grid | c01-c28, v11u238 b09_net | 18 NOT_EQUAL -> STRICT_EQUAL (b09, c01-c06, c08, c09, c11-c13, c16, c17, c23-c25, c28); c07 (program) closer 64 -> 62; c15, c18, c19, c26, c27 equal controls byte-identical; c20, c21, c22, b13 residues byte-identical | the same |
| C (4 targets) | oc01, oc10, vb01, vp01 | oc01, oc10, vb01 NOT_EQUAL -> STRICT_EQUAL; vp01 byte-identical (residue) | the same |
| C grid | d01-d11 | d08, d10 NOT_EQUAL -> STRICT_EQUAL; d02, d04-d07, d09 equal controls byte-identical; d01, d03, d11 residues byte-identical | the same |

Object keys over every cell of the three grids and the 455 family, both
modes: new = 0, lost = 0 (the A law removes a binding, which is no object:
its measure is the dump and the comparators).

Switches (scratch census over 254 case dirs, both modes): `R11U818_OFF`
gives the base's bytes and exit status on 508 of 508; each switch alone
removes exactly its own law's movers (`R11U818_PKGFEREAD_OFF`: the B and C
movers remain; `R11U818_INSTMEMBERTS_OFF`: the A and C movers remain;
`R11U818_LAWCSHARE_OFF`: the bytes of the binary without law C, 508 of 508).

## Held-out neighbours (byte census, base against final, both modes)

- Every tools/probe case holding `foreach` (687): movers are this pass's own
  cells and v11u238 B/b09_net (to STRICT_EQUAL) only; the one more DIFF line
  (v11u259 VL/vl17_two_files) is a two-file case run alone, rejected by both
  binaries; run with its `args` it is byte-identical.
- Every tests/probe case holding `foreach` (1960): movers are the 18 group A
  and B targets and v11u445 VN/vn13, VS/vs12 (NOT_EQUAL -> STRICT_NOTEQUAL
  type: the foreach read; the remaining difference is the nested relist, a
  residue of pass 445's verifier).
- Every tools/probe and tests/probe case with an out-of-body method
  definition (5041): movers are oc01, oc10, vb01, d08, d10 (to STRICT_EQUAL)
  and r11u455 OC/oc07, r11u460 OB/ob01, v11u460 VO/vo19 (NOT_EQUAL on both,
  closer: dump 143 -> 112, elab key distance 28 -> 22, new 0, lost 0); six
  more DIFF lines are cases slang rejects (no database on either binary).

## Residues (minimal sources in cases/)

1. A/a09_nested_same, v11u445 VN/vn13, VS/vs12 (STRICT_NOTEQUAL type): a
   nested foreach of the same name in a package function; golden's package
   definition listing mints a fresh placeholder ref_var for the inner loop
   variable where ours relists the outer one (pass 445's verifier, residue 4).
2. B/c07_program: the program listing (pass 444's hoist face); the foreach
   reference is now golden's.
3. B/c20_member_port (a port: golden the port's array_typespec), c21 (an
   interface's packed member, emitted after the subroutine), c22 (a
   typedef'd array member: golden the typedef's `array_typespec (a_t)`),
   v11u238 B/b13_modparam (a parameter: golden a valued
   `int_typespec (vals)` ours has nowhere).
4. C/d01_noimport: golden shares p::f although q does not import p (no
   lookup of ours reaches it; Surelog bug below). C/d03_arity: the free
   function has a defaulted extra formal; golden shares it, the law abstains
   on the arity. v11u455 VP/vp01: the actual `v + N` is an operation; the
   share of pass 300 abstains on an operation actual (`arg-kind`) for a free
   callee too; golden shares `v + N`.
5. C/d11_free_after: a free function declared after the method in the same
   package; golden keeps the call, ours differs at another face on both
   binaries.

## Surelog bugs (LRM-decidable; record kept outside the tree)

An unqualified call in an out-of-body class method binds and evaluates a
free package function rather than the class's own or inherited method, and
does so for a package the enclosing package never imports (d01). Minimal
source: d01 / r11u455 OC/oc10. Golden (class copy in q's top listing): the
return holds `ref_obj (q::C::g::v)` whose parent is the dropped
`func_call (f)` bound to `function (p::f)`. IEEE 1800-2017 8.6 and 23.9 (the
class scope, which holds `f`, is searched first), 26.3 (p's items are not
visible in q without an import), 13.4.3 (`f(v)` with a non-constant argument
is no constant function call, and the fold drops the body's `$display`).
The campaign reproduces the binding as LAW C (passes 72, 455); this pass's
law C follows it into the share.

