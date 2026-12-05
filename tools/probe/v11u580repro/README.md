# v11u580repro — verification of pass 580 (r11u580repro)

Verifier of pass 580.  Base: the pushed branch head (the implementer's base
had the same exporter source).  The implementer's patch applied as it was,
built, reproduced, attacked with a held-out grid, fixed, gated.

Direction everywhere: LHS, `-` = golden (Surelog v1.92); RHS, `+` = ours.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § defPortLowConnRepNet580 | R11U580_DEFLCREP_OFF | **ACCEPT-WITH-FIX**: the reader-local fallback is replaced by a fix at the key (below); same name, same switch |
| § genIfUnitParamBindTop580 | R11U580_GENIFUNIT_OFF | **ACCEPT** |
| § unitPortDimBind580 | R11U580_UNITPORTDIM_OFF | **ACCEPT-WITH-FIX**: wider than golden on a class method's argument; fix R11V580_UNITDIMCLASS_OFF |

## Reproduced

- The implementer's frozen binary and the binary built here from its patch
  are byte-identical (same md5).
- Its 41 cases (tests/probe/r11u580repro): EQUAL on the patched and on the
  verified binary; its residues (tools/probe/r11u580repro/cases) not equal,
  except that gx02 (generic interface port) is now right in the definition
  view (the fix below covers it; its elaborated view still differs).
- Target rows (harness, both modes): unit_param_unpacked_port_dim
  CMP_NOTEQUAL -> CMP_EQUAL; net_whole_assign_genscope_inst CMP_NOTEQUAL ->
  STRICT_NOTEQUAL `line(2)`; fill_const_instance_port and
  unit_scope_param_slice stay CMP_NOTEQUAL.  As reported.

## § defPortLowConnRepNet580: the two questions

**(1) Is a fallback in one reader the root-cause fix?**  No.  The stated
cause is the keying: `DefInfo::nets` is keyed by the symbols of the
representative body (`collectDefs`), and `emitModuleDefPorts` runs from the
body the instance walk reaches first.  Every reader of that map inside
`emitModuleDefPorts` misses the same way, not only `emitPorts`.  The readers
(src/ModuleEmit.cpp, `emitModuleDefPorts`): the port LowConns (`emitPorts`,
the implementer's two arms and the generic-interface arm), the HighConn of a
def-view `ref_module` stub (`info.nets.find(&nv.symbol)`, and `emitExpr(...,
info.nets)` for an expression), the HighConns of an instance array
(`emitModuleArray(..., info.nets)`), the HighConns of an interface instance
and the interface-port passthrough lookup.  Golden binds the definition's
net in every one of them (cells VL/va07 `.a(w)`, va08, va09 instance array,
va16 interface instance; pristine and the implementer's binary leave the
actual null; with the HighConn missing, the weakly-referenced tail order of
the elaborated nets differs too).  The implementer's fallback fixed only the
ports (and missed the generic-interface arm, its own gap gx02).

Fix at the key (same law name, same switch R11U580_DEFLCREP_OFF): for the
length of the port phase, each DIRECT member of the walked body that is not
a key of `info.nets` is keyed to the representative body's object of the
same declaration syntax, name and kind (a key whose syntax, name and kind
match two different objects is left alone); the aliases are erased on
return, so no later reader (the write-phase scans of `info.nets`) sees them.
The reader-local fallback (`defPortNetBySyntax580` and its two call sites)
is removed.  Result: the implementer's 13 LC cells stay EQUAL; va07, va08,
va09, va16 and gx02's definition view become right.

**(2) Can it pick the wrong net?**  Not on any cell measured; the strict
comparison checks the bound object's name, file and span.  Cells: a
generate-block net of the port's name (va05), a function local of the
port's name (va12), `output q; reg q;` (va03), an implicit-type non-ANSI
port (va10), a modport interface port (va04), a generic interface port
(gx02), arrays of instances (va13), two specialisations with different port
widths (va06), a definition reached through `bind` (va11), two parents
(va01, right on both binaries), a port read by a process (va14), `var` and
`inout wire` ports (va17).  All STRICT_EQUAL.  By construction only direct
members of the body are aliased: their declarators are unique in the body,
so a generate-loop net (one declarator, several symbols) cannot be chosen.

## Clause tables (the predicate as it is in the code)

### § defPortLowConnRepNet580

| clause | class | evidence |
|---|---|---|
| the walked body is not the representative one (only then are there missing keys) | B | lc01 / lc03 (implementer): the same design with the two instantiations in the other order; and va01 (two parents): right on both binaries |
| direct member of the body, not already a key | B (identity) | va05 (generate-block net of the same name), va12 (function local of the same name): golden's net is the module's |
| same declaration syntax, name and kind | identifies golden's object | every VL cell, strict-compared |
| ambiguous key left alone | not reached on any cell (a direct member's declarator is unique); kept as a guard | — |
| applies to every reader of the port phase | B | va07/va08/va09/va16 (HighConns), gx02 (generic interface port) |
| explicit concatenation port `.a({a1, a2})` | A, another rule | va15 and va18 (direct instance only): wrong on every binary, first difference a net of the concatenation, not this binding |

Held-out coverage: of the 16 cells where golden binds and pristine did not
(va02-va17), the law reproduces 15 (va15 is the concatenation rule above).
Cells where the law acts and golden does not: 0.

### § genIfUnitParamBindTop580

Code: the top-level if-generate head binds iff `memRegion == nullptr`; a
nested if (else-if link, if inside a block, loop, case arm, or the inner if
of `if (a) if (b)`) never binds.

| clause | class | evidence |
|---|---|---|
| outside a `generate` region | B | gu01/gu04, gu03/gu07 (implementer); vg03 (region, first item) and vg04 (region, second item) do not bind, vg01/vg02 bind |
| head, not a nested condition | B | gu01/gu08, gu15 (implementer); vg14 `if (K>1) if (K>0)`: golden binds the outer, not the inner (pristine bound both); vg17 else-if chain without a final else; vg18 an if inside a block |
| the else clause is not a clause | B | gu01/gu03; vg01 (no else) and vg02 (else, no begin) both bind |
| the reference names a design parameter | outside the law, unchanged | vg06 `p::K`, vg23 `import p::K`, vg05 `import p::*`, vg07 module parameter: no design binding on either side; vg24 a module parameter shadowing the `$unit` one: golden still binds the `$unit` one (already right) |

Axes that bind the same way (held-out): `$unit` localparam (vg08), two
`$unit` parameters (vg11), a function call of it (vg09), a typedef'd `$unit`
parameter (vg21), an interface (vg12), a module instantiated twice (vg13),
unlabelled blocks (vg19), two uninstantiated tops (vg22).  A program's
if-generate (vg20) and a select `K[0]` (vg10) bind nothing in golden and
nothing in ours.  Case selector and loop bound (vg15, vg16) bind in golden
and already did (outside the law).

Held-out coverage: golden binds 17 conditions over vg01-vg24 (the case and
loop ones excluded); the verified binary binds the same refs in all 17
(same count and position per case).  Cells where the law acts and golden
does not: 0 (it removes the bindings golden lacks in vg04, vg14, vg18).

The replaced rule: "bind iff no else clause", written without a law name in
commit 1d2f52c53 (block-3, Scr1 pass 3) from two corpus tests, ConstCapital
(a bare `if` binds) and Scr1SvTests (an if-else does not).  On the verified
binary both stay CMP_EQUAL: Scr1SvTests' if-else sits in a `generate`
region (scr1_pipe_csr.sv), which is the clause the new rule keys on.  The
implementer's GU cells that the old rule had right (gu04, gu08, gu10, gu11,
gu13, gu16-gu18) are byte-identical on both binaries.

### § unitPortDimBind580

Code: a def-view dimension ref that has no actual yet, not an interface
array net (§ ifaceDefArrNetDimSym436), whose parent is a port
`array_typespec` or a subroutine `io_decl`, binds the first design
parameter of its name; verifier clause: not inside a class.

| clause | class | evidence |
|---|---|---|
| a design parameter of the name exists | B | ud01/ud05, ud03/ud06 (implementer); vd04 (a package parameter of the name imported: golden binds the package's, ours already had an actual) |
| first by name, not by scope | B (quirk) | ud07, vd16 (module parameter in the header shadows in slang, golden binds the `$unit` one); vd06 (module parameter after a non-ANSI port); vd32_two_files: two files each with `$unit N`, golden binds BOTH refs to the first file's N, ours too |
| parent `array_typespec` (port) or `io_decl` (argument) | B | vd18 / vd30 (local unpacked net or variable: golden folds, nothing to bind) against vd01 (port) |
| not an argument of a class method (FIX) | B | vd13 (module function argument `int v [N]`: golden binds) / vd11 (the same argument of a class method: golden's class definition leaves it dangling); vd22 (class task); the implementer's binary bound both |
| `!ro->Actual_group()` | B | vd04 |
| size expression `[N*2]` | A (gap) | vd15: golden binds the ref inside the operation, we fold |
| function local variable `int t [N]` | A (gap) | vd29: golden binds, outside the clause |

Held-out coverage: of the 18 definition-view cells where golden binds and
pristine did not, the verified law reproduces 16 (gaps vd15, vd29).  Cells
where the law acts and golden does not: 2 on the implementer's binary
(vd11, vd22), 0 after the fix.  The implementer's named gaps ud12, ud13:
golden binds there (confirmed: both still differ).

## Attack grid (scratch cells over both binaries, then the verified binary)

72 cells (18 VL, 24 VG, 30 VD; a 31st VD cell, a package function
argument sized by a `$unit` parameter, is rejected by slang and out of
scope; the two-file cell vd32 is judged by hand, above).  Pristine ->
verified:

| | count |
|---|---|
| wrong -> right | 35 |
| right -> right | 18 |
| wrong -> wrong | 19 (residues below, and vg21 which moves to STRICT_NOTEQUAL `fullname`, a typedef'd `$unit` parameter's ref_typespec name; the law's own object is golden's in each but vd15, vd29) |
| right -> wrong | 0 (on the implementer's binary also 0 by verdict, but there it bound what golden leaves dangling in 2 cells, vd11 and vd22, whose other differences hid it) |

## Residues (tools/probe/v11u580repro/cases)

| case | first differing object (LHS golden / RHS ours) |
|---|---|
| VL/va15_explicit_concat, va18_concat_direct_only | the def module's nets of an explicit concatenation port: order and `vpiNetType` differ; another rule, wrong with one direct instance |
| VG/vg05_pkg_wild | elab gen scope: golden lists the imported parameter `K` under the gen scope, ours does not |
| VG/vg09_func_call | the condition's function call: golden `vpiFunction`, ours none |
| VG/vg12_interface | interface `i0.s` actual / typespec order |
| VG/vg14_nested_if_noblock | elab: an actual of `y` golden lacks; typespec order |
| VD/vd06_nonansi_modparam_after | elab array size: golden 3 (the module parameter), ours 2 |
| VD/vd07_typedef_port | port typespec: golden the typedef `arr_t`, ours an anonymous array_typespec |
| VD/vd10, vd27, vd31 (interface port with `$unit` dimension) | interface port net: golden array_net, ours logic_net |
| VD/vd11, vd22, vd25 (class method argument) | elab call site: golden keeps `ref_obj N`, ours folds |
| VD/vd15_expr_size | (A) the `$unit` ref inside `N*2`: golden keeps the operation, we fold |
| VD/vd23_genblk_func | the generate block's `int` variable: golden int_var, ours logic_var |
| VD/vd28_class_property | class property dimension, another rule |
| VD/vd29_func_local_var | (A) a function local's `$unit` dimension: golden binds, we do not |
| VD/vd32_two_files (a.sv, b.sv) | uhdm-cmp equal; strict `file` of one int_typespec (the binding is golden's) |

## Switch-off identity

On the 118 cases of r11u580repro and v11u580repro (tests/ and tools/):
`R11U580_OFF=1` and the three R11U580 switches together give the pristine
binary's bytes in all 118; each R11U580 switch alone gives the pristine
bytes wherever it changes anything (no interaction);
`R11V580_UNITDIMCLASS_OFF=1` changes vd11 and vd22 only (the implementer's
binding).  On the 8 target rows (four tests, both modes) `R11U580_OFF=1`
and the three switches give the pristine bytes.

## Tnoc

The row stays CMP_NOTEQUAL (as reported).  Read with a filter that stops at
the first match: golden's def-view `tbcm_demux` port `i_select` has
`vpiLowConn ref_obj(work@tbcm_demux.i_select.i_select) |vpiActual
logic_net(work@tbcm_demux.i_select)` (9:37-9:45); the verified binary
writes the same.

## Full gate on the verified binary

Exit 0; `law index current`.  probe `regressions=0 conversions=0 changes=0
only-fresh=95` (41 implementer cases, 54 verifier cases); surelog
`regressions=0 conversions=0 changes=0`; uhdm2rtlil `regressions=0
conversions=2 changes=2`: CONVERSION unit_param_unpacked_port_dim default
and testflags CMP_NOTEQUAL -> CMP_EQUAL, CHANGE net_whole_assign_genscope_inst
default and testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL `line(2)`; downstream
`regressions=0`; sv-tests `regressions=0 conversions=0 changes=0`.  One
TIMEOUT each in surelog (Google testflags) and sv-tests, both in the
baselines.  The key-level fix moved no row beyond the implementer's.

## Not done / not proven

- net_whole_assign_genscope_inst `line(2)`: two int_typespec objects swapped
  between `parameter Seed` of two instances (golden 24:44 / 11:13); a
  TypespecCache order of Surelog, not pinned here.
- No independent check of the alias on corpus rows beyond the full gate.

## Minimal pairs rerun at landing

The master reran one pair per law on golden at landing. `gu01` against
`gu03` (the else clause and nothing else) and `lc01` against `lc03` (one
instantiation line moved and nothing else) are minimal and read as stated.
`vd13` against `vd11`, the pair given for "not inside a class", also
differs in the argument's type and in the rest of the design, and `vd11`
is not equal on both binaries for another object. Two cells that differ in
the one property were added: `cases/VD/vd13m_module_func_min` (the
function in a module: golden binds the argument dimension's `N` to the
design parameter) and `cases/VD/vd11m_class_method_min` (the same function
as a class method: golden leaves that reference without an actual). Both
are equal on the verified binary. The clause is a boundary golden shows.
