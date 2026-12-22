# v11u788repro: verifier of pass 788

Base: the local commit 3205d93f02 (the pushed head 749b03724b plus passes
783 and 786 as verified). The implementer wrote pass 788 on an older base
(ef1cee9da2 plus pass 783 as delivered); the master moved the patch onto
this base (src/TypeEmit.cpp 80/0, no conflict). Base binary: the master's
landing build of exactly the base's sources. Patched binary: the build of
the moved patch (md5 2ba6bb1dc120...). Golden: Surelog v1.96.

## Verdict

| Law | Verdict | Change |
|---|---|---|
| § hierBaseKeepsOwnFormal788 | ACCEPT | none |
| § hierCallArgProviderDef788 | ACCEPT | none |

No break was found: in 64 held-out cells (both views) the patched binary
writes no object neither golden nor the base has, and no binding moves away
from golden. Every cell where golden shows a law's behaviour and nothing
earlier fails is converted.

## 1. The merge and the movers (both views)

| Cell | parse view, base -> patched | elaborated view, base -> patched |
|---|---|---|
| r11u476repro CC/cc10 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | STRICT_NOTEQUAL depth -> STRICT_EQUAL |
| r11u476repro CC/cc11 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | depth -> fullname (only 1 object differs) |
| v11u476repro VP/vp07 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | depth #131 both (another cause first) |
| v11u476repro VP/vp17 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | STRICT_NOTEQUAL depth -> STRICT_EQUAL |
| v11u476repro VP/vp24 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | fullname+depth -> fullname (1 object) |
| r11u241repro CF/e09 | depth #241 (walk diverged) -> line #280 (4 objects, walk aligned) | depth #312 both |
| the 17 cases of r11u788repro | 9 convert, 8 equal and unchanged | the same |

By object keys (idlist, all objects) no cell has a key above both golden's and
the base's count (new=0 on all 48 runs). By binding (every reached reference:
its own place and enclosing copy, the bound object's kind, name, place and
enclosing copy; tools from the implementer's scratch, `refid`): e09 moves 5
binding keys toward golden and none away in each view (q::rf's `v` now binds
q's own `v`; `v.a`'s member binds q's typespec_member as golden); cc11, vp07
and vp24 in the elaborated view move 2 to 5 keys toward golden, none away.

Switch-off identity: `R11U788_HIERBASEOWN_OFF=1` and `R11U788_OFF=1` give the
base's bytes on 122 cells x 2 views (the 18 P cells, the 79 cases of pass 476
and its verifier, pass 241's directories): 244 of 244 SAME each.
`R11U788_HIERARGDEF_OFF=1` against the patched binary: 236 SAME, 8 DIFF (p12,
p13, p14, p19, both views: the cells where law 2 fires).

## 2. Law 1, held out (cells A, D, E; both views)

Golden binds the base of a dotted read in a copy reached through a provider
to the copy's OWN formal and moves a base that is a body local to the
provider's local. Pairs: a00 (input formal) / a10 (local, same name and type):
golden binds b's own `s` in a00, the provider's local in a10; the same in a
static function (a12 / a13). Direction (input, output, inout, ref, const ref,
default: a00..a05), type (queue `.size()`, dynamic array, enum `.name()`,
struct member, class member: a06..a09, p08), place (nested begin a11,
condition and loop bound a25, left side a26, argument of a call a27,
`k.nm.len()` a28, two bases in one expression a29, foreach over a member d03),
reach (four levels a18, export a19, diamond a21, interface importer a23,
module in a generate loop a30, a module calling the copy a31, direct import
after the provider d05), class methods (in-body a15: no copy, unchanged;
out-of-body a16, d04, e02 three levels: converted; parameterized class a17:
another cause at stage one, the law does not fire).

Coverage: of the held-out cells where golden shows the behaviour and stage
one passes, the law reproduces it in all: 28 of 28 (A: 23, D: 3, E: 2)
converted in both views; the boundaries a10, a11, a13, a14, a15, a22, a32,
d08, e01 are equal and unchanged. Cells left:
a17 (export of a class typedef, stage one at package a; law silent), a20
(explicit import: ours writes no copy in b, another cause), a24 (a program
instantiated under a module: ours writes no program; the law moves b's binding
toward golden).

## 3. Law 2, held out (cells B, D)

What golden binds (by binding keys, parse view):
- HOME package (b00, and up::h in every cell): `s` in `str.substr(s, e - 1)`
  binds its own io_decl `s`. Correct; ours writes the same on the base.
- One import level (b01: a's copy): `s` binds a's io_decl `str` (the BASE's
  name). Ours writes the same on the base (an earlier law), unchanged.
- Through a provider (b02: b's copy over a): `s` binds the PROVIDER copy's
  (a's) io_decl `str`; at four levels (y02: c over b) c's `s` binds b's `str`.
- Every plain reference written as an argument of a method call in the path
  does this, in any position (b04 second position, d01 both, d02 a loop
  variable twice), of any kind (b08 a package variable, b17 a local, b15 the
  base itself, b05 compare, b06 a user method `k.m(s)` -> `k`, b13 the inner
  path's base `t` keeps b's own by law 1). An operation (`s + 1`, b18) is
  not a reference. A base that is a local (b10) or a package variable (b11)
  rebinds nothing (golden and ours equal, unchanged).
All converted in both views except b07 (`q.find(x) with (x == s)`: the
arguments move to golden's binding, 10 keys toward, 0 away; stage one fails
on golden's net `x` under the module, another cause) and d09 (an associative
formal: stage one fails on the typedef's array_typespec, another cause; 4
keys toward, 0 away).

Surelog bug (for the master's record, not filed): IEEE 1800-2017 23.9 and
13.4 (a name in a subroutine body resolves to the nearest declaration: the
formal `s`, the package variable `pv`): in an importing package's copy of a
package function golden binds the method-call argument to the path base's
formal. Minimal source b01_one_level (`package up; function automatic string
h(string str, int s, int e); return str.substr(s, e - 1); ... package a;
import up::*; ... module top; import a::*;`): golden
`a::h::str.substr::s` -> `io_decl: (str), line:4:38`; the home `up::h`'s
`s` -> `io_decl: (s)`. The law follows golden.

## 4-5. Neighbours and interplay

Base against patched bytes over 2627 cells x 2 views (passes 476, 241, 457,
465, 774, 777, 781, 782, 783, 786, 455, 460, 287, 539, 573, 497, 608, 238,
253, 9, 17; tests/probe and tools/probe; the four fenced tests excluded):
5230 SAME; 20 DIFF with exit 0: the 6 movers above and tools/probe cells
v11u476repro VP/vp25, v11u774repro landing/z02, v11u777repro landing/z01,
v11u781repro B/vb10_import_chain (STRICT_NOTEQUAL depth -> STRICT_EQUAL in the
parse view), all toward golden by binding keys (2, 2, 10, 1 keys, none away;
z01 is the `path.substr(i, i)` and `seen` shape, z02 `foreach (from.m_kids[i])`);
4 DIFF with exit 3 on both binaries (slang rejects the source).
Pass 476's two broken shapes: `p_.get_randstate()` (p17, a10, a13: unchanged
and equal) and `tbl.exists(id)` over a package array (d07: unchanged) and a
local queue `q.delete(i)` (d08: unchanged and equal).
Pass 782's typespec copies under the rebound references (p02, p08, p12, y01,
y02): STRICT_EQUAL in both views, new keys 0. Pass 786's handed-back actual
with a dotted read in an out-of-body method copy (e01 equal and unchanged; e02,
e03 converted).

`--parent 3`: on the 46 cells where uhdm-cmp reads the base equal and the
base's walk does not diverge, no new parent difference; on the 122 where the
base's walk diverged early the patched walk reaches further and counts parent
differences of kinds the base already has (import_typespec under the module,
class_typespec K), none of this pass's objects.

## 6. The master's y01, y02

| Cell | parse | elaborated |
|---|---|---|
| y01 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | STRICT_EQUAL -> STRICT_EQUAL, bytes differ |
| y02 | STRICT_NOTEQUAL depth -> STRICT_EQUAL | STRICT_NOTEQUAL fullname -> STRICT_EQUAL |

y01 elaborated: the 7 references `s` (h), `k` x2 (h), `u`, `o` x2 (K::e),
`s` (tk) of b's copies bind a's io_decls on the base and b's own on the
patched binary, golden's binding (14 keys toward, 0 away); the strict
comparator reads both equal because the bound io_decl has the same kind,
name and place in a and b.

## 7. The row

uvm_param_vif_config_db: base and patched both `rc=0 CMP_FAIL NOT_EQUAL
stage1` (lhsPath package(uvm_pkg), rhsPath package(sfr_test_pkg)); the
stage-one output is byte-identical. Binding keys over all reached references
(707553 objects ours, 739372 golden): 1500 keys move toward golden, 0 away.
The laws fire 26+26+8+8+8+6+6+4+4+... times (phase, value, map, rg, mem, ...).
The stage-one difference left: the class property `uvm_packer::m_bits`'s
bit_typespec `uvm_pack_bitstream_t` has vpiInstance sfr_test_pkg where golden
has uvm_pkg. The landed law that writes it: clsPropLawSAliasName243
(src/UhdmExporter.cpp, `cp->Instance(x->Instance())`: the property's own copy
takes the instance of the shared LAW S copy, which lawSCopyHomeInstance36
gave the importing package). Reduced: tools/probe/v11u788repro/cases/R/r01
(`package up; typedef bit signed [7:0] bs_t; class P; bs_t m_bits; endclass`,
`package t; import up::*;`, the module importing up and t): golden m_bits's
typespec instance `up`, ours `t` (base and patched alike); the comparators read
r01 equal (they do not reach it there), the row's Compare does. For the next
pass.
tnoc (sv-tests): no trace of either law, base and patched bytes identical.

## 8. Gate

Prediction (written before the gate): probe: the base's 19 conversions plus
this pass's 5 (r11u476repro CC/cc10, cc11; v11u476repro VP/vp07, vp17, vp24),
one change r11u241repro CF/e09 (differ:depth -> differ:line), fresh rows: the
base's 346 plus the 17 of r11u788repro and the 58 of v11u788repro, all EQUAL;
surelog, uhdm2rtlil: no mover; svtests: conversions=5 (the base's: pass 783's
rows), uvm_param_vif_config_db stays NOT_EQUAL; regressions=0 everywhere.

Result (probe surelog uhdm2rtlil svtests, the verified binary, exit 0):
- probe: `regressions=0 conversions=24 changes=1 only-fresh=421`: the 19 of
  the base, cc10, cc11, vp07, vp17, vp24; CHANGE e09 differ:depth(1) ->
  differ:line(4); 421 fresh rows all EQUAL (346 + 17 + 58). As predicted.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0` (no uhdm2rtlil row's
  bytes moved: the scan lists none).
- svtests: `regressions=0 conversions=5 changes=0`: uvm_ef_vif_config_db,
  uvm_id_register, uvm_use_models_bidir_get_put,
  uvm_use_models_bidir_item_done, uvm_use_models_unidirectional (the base's).

Content scan against control/base786 (the tree's own uhdm-strictcmp, the
script's default): 61835 pairs differ in bytes, 61751 STRICT_EQUAL; content
moved 82: 75 ONLY_SWEEP (the 17 + 58 new cases of this pass), the 5 probe
converters and e09 (above), uvm_param_vif_config_db (STRICT_NOTEQUAL depth:
1500 binding keys toward golden, 0 away, section 7), and RAW_STRICT_EQUAL
r11u123canon t07_nested_struct_dag16 and sv-tests tnoc (the known noise;
tnoc: no trace of either law and base and patched bytes identical, section 7).
No equal row moved; no other open row moved.

## Landing check (master, land-change 1a)

The verifier's base was the pushed head's sources (passes 783 and
786 as verified, landed since without a change); the verified
patch applies on the pushed head without conflict and
src/TypeEmit.cpp is the verifier's byte for byte. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0:

- The 75 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  verifier's y01 and y02): z01 (an in-body and an out-of-body
  class method, a function with a local and a task, copied
  through a chain into a module that also imports the home and
  into an interface) goes from STRICT_NOTEQUAL to STRICT_EQUAL in
  the parse view and stays STRICT_EQUAL in the elaborated view,
  where the copies' references now bind their own formals as
  golden's do (two io_decls of one name and position, which the
  strict comparator reads alike); z02 (method-call arguments
  under a condition, copied through four import levels) goes from
  STRICT_NOTEQUAL to STRICT_EQUAL in both modes. No key above
  golden's and the head's count, none of golden's objects lost.
- Two held-out cells of passes 774 and 777 (a foreach over
  properties and built-in method arguments, each with two
  importers) change bytes and still fail `uhdm-cmp`: by the
  bound objects of their references 2 and 10 binding keys move to
  golden's and none away, in both modes.
- By bound objects on the two new cells: 14 and 56 binding keys
  move to golden's in the parse view, 14 and 42 in the elaborated
  view, none away.
- 104 further held-out cells of passes 745 to 786 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

The full gate on the landing binary: exit 0, no regression in any
stage. The movers, as the verifier's gate predicted: five probe
cases from STRICT_NOTEQUAL to EQUAL (r11u476repro CC/cc10, cc11;
v11u476repro VP/vp07, vp17, vp24), one open probe case whose
first divergence changes (r11u241repro CF/e09: `depth` to `line`,
the walk aligned further; by bound objects five keys toward
golden and none away) and this pass's 75 cases fresh and EQUAL;
no row of the Surelog, uhdm2rtlil, downstream and sv-tests stages
changes status. Content scan against the head's sweep: beside
those, content moved in one row, the open UVM row
uvm_param_vif_config_db (its reference bindings: 1500 binding
keys to golden's, none away, the verifier's count); nowhere else.
