# v11u593repro: verifier of pass 593 (§ progKeepsContAssigns593)

Base f982d2cb5; matrix slang v12.2, Surelog / UHDM v1.94. Direction in every
diff: LHS / `-` / golden = Surelog v1.94; RHS / `+` = ours.

## Verdict: ACCEPT-WITH-FIX

| law | verdict |
|---|---|
| § progKeepsContAssigns593 (R11U593_PROGCA_OFF) | ACCEPT-WITH-FIX: two cells where the law's added objects differ from golden's, fixed below |
| § progTopDeclOrder593 (R11V593_TOPORDER_OFF, verifier) | new: the order the law reads, tops by declaration |
| § progFillUnsized593 (R11V593_FILL_OFF, verifier) | new: no adjustSize on a program's `'0` |

`R11V593_OFF=1` drops both fixes; `R11U593_OFF=1` drops the whole pass.

## Reproduction

- The patched binary built from r11u593.patch on f982d2cb5 is byte-identical
  to the implementer's frozen binary (same md5).
- The implementer's grid (118 cells): 109 STRICT_EQUAL, 4 STRICT_NOTEQUAL
  (PT t01 t02 t05, PB m_r09_sysfunc_i), 5 CMP_FAIL (PI i07 i17 i23 i24, PB
  f01), as its README says. Same counts on the verified binary.

## What broke (pristine wrong, patched wrong, the added object differs from golden's)

1. **Top order.** With two top modules each instantiating the program, golden
   binds the shared assignments to the instance under the top DECLARED first
   and names / parents them after the one under the top declared last
   (O/o09: `ztop` declared before `atop`: golden binds `work@ztop.uz.i`,
   names `work@atop.ua`; O/o15 three tops m, z, a). The law read
   `buildProgSrcIdx283v`, which walks slang's `topInstances` (sorted by name),
   so it bound and named the opposite pair. Fix § progTopDeclOrder593: the law
   reads its own index (`buildProgSrcIdx593`, the same preorder walk with the
   tops sorted by their definition's location). Pair O/o09_two_tops_zfirst
   against O/o13_two_tops_afirst (the two module declarations swapped, nothing
   else): golden swaps binding and name; o13 was already equal.
   § progDefKeepsLastInstProcs283 has the same top-order gap for the processes
   (O/o14_two_tops_zfirst_initial under tools/: STRICT fullname before and
   after this pass): an older law, not touched; named as a residue.
2. **Fill literal.** `assign o = '0;` in a program: golden keeps the constant
   at size -1 (writeCont_assign's adjustSize never runs on a program's
   vector), the law stamped the left side's width (4) at
   § caUnbasedFillPackedAggregateKeepsRaw43's definition-view site, the size a
   module's assignment takes. Every program cell with a whole-side `'0`
   (K k01-k06, k12, G g07's default arm) read CMP_FAIL. Fix
   § progFillUnsized593: not stamped while `progCaNoReduce593()`. Pairs
   K/k01_fill_i against tools K/m_k01_fill_i and K/k02_fill_u against tools
   K/m_k02_fill_u (keyword only). `'1`, `'x`, `'0` into a select and `'0` as an
   operand were already equal (k08-k11).

## Clauses (CLAUSES of this directory; the implementer's file stands)

| | law | clause | pair / residue |
|---|---|---|---|
| B | progTopDeclOrder593 | tops in declaration order | O/o09, O/o13 |
| B | progFillUnsized593 | a program's whole-side `'0` stays -1 (module: LHS width) | K/k01, tools K/m_k01 |
| B | progFillUnsized593 | the same, definition of an uninstantiated program | K/k02, tools K/m_k02 |
| B | progKeepsContAssigns593 | (held out) FIRST / LAST = preorder of the hierarchy, not text order of the statements | O/o03, O/o04 |
| A | progKeepsContAssigns593 | (restated, wider than the implementer's) an IMPORTED package parameter, explicit or wildcard, folded whole or as a select bound: golden's ref_typespec named `work@prg`; ours the instance | tools P/p08, P/p12 (and p07, p13) |

The implementer's clause list was checked on held-out cells: one set shared by
the definition and every instance (o01-o12), parameter reads not folded
(p01 port, p02 `$unit`, p09 localparam operand, p10 overrides, p11 a width
parameter), no reduction (s04 a call with three arguments, s05 system calls
as operands), generate bodies flat in source order (g01-g08, a loop body's
genvar reads, nested loop / if, unnamed loop, a case generate per override,
a parameter loop bound). Its abstention "wildcard-imported" is narrower than
golden: an explicit `import pk::Q` reads the same (p08, p12, p13); a
qualified `pk::Q` (p03) and an imported parameter as a binary operand (p04,
p05, p06) read equal.

## Held-out grid (golden v1.94; pristine / implementer / verified)

Axes: instance order (two modules declared and instantiated in either order,
a direct instance before and after a module holding one, a module
instantiated twice, a three-level hierarchy, a generate loop of three, both
arms of two generate-ifs, parameter overrides, two and three tops in either
declaration order, names against order); parameter forms (port, `$unit`,
`pk::Q`, explicit import, wildcard in the program and in `$unit`, localparam,
whole and operand, override, width); the form of each side (indexed part
select with a parameter base, nested selects of an unpacked array, struct
member of an array element, a call with three arguments, system calls, string
and real, `assign a = x, b = y`, delay and strength, a hierarchical name, an
implicit net on the left, replication / ternary / cast, net against variable,
whole unpacked arrays, fill literals `'0 '1 'x` whole / select / operand);
generate (loop genvar, nested loop and if, unnamed loop, a net declaration
assignment in a generate block, assign after a generate, case generate per
override, loop bound from a parameter); listing order beside `initial`,
`final`, a function and a net declaration assignment; module and interface
twins of six cells (tools T/, byte-identical pristine and patched).

| cells | pristine | implementer | verified |
|---|---|---|---|
| 42 | CMP_FAIL | EQUAL | EQUAL |
| 10 (k01-k06, k12, g07, o09, o15) | CMP_FAIL | CMP_FAIL / NOTEQUAL | EQUAL |
| 6 (k07-k11, o13) | CMP_FAIL | EQUAL | EQUAL |
| 4 (p07 p08 p12 p13) | CMP_FAIL | NOTEQUAL fullname | NOTEQUAL fullname (abstention) |
| 2 (g05, s10) | CMP_FAIL | CMP_FAIL | CMP_FAIL (pre-existing: g05 net order of a generate net; s10 a net minted for the implicit left side; the assignments match golden's) |
| 1 (o14) | CMP_FAIL | NOTEQUAL | NOTEQUAL (no assign: § progDefKeepsLastInstProcs283's top order) |
| 14 twins | EQUAL | EQUAL (same bytes) | EQUAL (same bytes) |

Coverage: golden lists a written assignment in 64 held-out program cells;
the implementer's binary reproduces 48 STRICT_EQUAL, the verified binary 58;
the other 6 are the restated abstention (4) and two pre-existing objects
outside the assignment (g05, s10).

## Switch-off identity (234 cases: held-out grid, implementer grid, 37 targets; `cmp` of the .uhdm)

- verified binary with R11U593_OFF=1 = pristine: 234 / 234
- verified binary with R11U593_PROGCA_OFF=1 = pristine: 234 / 234
- verified binary with R11V593_OFF=1 = implementer's binary: 234 / 234
- verified binary with R11V593_FILL_OFF=1 R11V593_TOPORDER_OFF=1 = implementer's: 234 / 234

## Gate (verified binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe       regressions=0 conversions=32 changes=4 only-fresh=154
    surelog     regressions=0 conversions=2 changes=0   (ProgramPortTypes default, testflags)
    uhdm2rtlil  regressions=0 conversions=2 changes=0   (program_as_top default, testflags)
    svtests     regressions=0 conversions=1 changes=0   (hdlconvertor_std2017_p745)

The movers are the implementer's, row for row (32 probe targets; CHANGE
a29_program, k11_program_owner, vb17_program, va21_program_assign; the
three suites as predicted); only-fresh 154 = its 96 cases and these 58. No
uhdm2rtlil row whose verdict stayed not equal holds a program (the corpus's
program sources: program_as_top, converted; OneNetModport, equal before and
after; a slang-rejected one), so no such row's database moved.

## Landing check (master, land-change 1a)

The patch was rebased on passes 588 and 591 (every pass appends a section at
the end of src/law/LawState.h; all are kept).

Pairs rerun on golden v1.94, reading the cont_assign vectors, the parent of
the listed assignments and the size of a `'0` constant in golden, in the base
binary and in the landing binary:

| pair | golden | base | landing |
|---|---|---|---|
| PI/i03_two / PB/m03_two (module twin) | one set of objects parented at the LAST instance of the program; a copy per instance in the module | the program lists nothing | golden's, both |
| PG/g08_if_false_u / PB/m_g08_if_false_u | the untaken arm's assign listed flat in the program; under the generate statement in the module | the program lists nothing | golden's, both |
| O/o09_two_tops_zfirst / O/o13_two_tops_afirst | parented at the instance under the top declared last (atop.ua / ztop.uz) | nothing listed | golden's, both |
| K/k01_fill_i / K/m_k01_fill_i | `'0` at size -1 in the program, at the left side's width (4) in the module | nothing listed in the program | golden's, both |
| K/k02_fill_u / K/m_k02_fill_u | the same in an uninstantiated definition | nothing listed in the program | golden's, both |
| PR/r02_net_u, PN/n01_nda_and_assign_u | the written assign listed, the net declaration assignment not | nothing listed | golden's |

The four module twins write the base's bytes.

Held-out cells (cases/landing, 24): the program's declaration and its
connection, which the two grids vary least: `program automatic` and
`program static`, a `.*` and a named connection with an expression, an
unconnected output, struct ports, an enum variable, array elements on the
left, two programs in one module, a program instantiated in an interface, a
clocking block beside the assign, a type parameter, procedures around the
assign, a non-ANSI header, an end label with a delay, a chain through a
local wire, an inout with a tristate, a function call on the right, a
localparam and a cast, a program that is the only design unit, one program
under two modules, a drive strength, timeunit in the body, an interface
port.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 20 |
| not equal on both, closer (p10 program in an interface, p12 type parameter) | 2 |
| Surelog rejects the source (p14 non-ANSI header) | 1 |
| slang rejects the source (p23 timeunit after the header) | 1 |

In the 20 cells every line the landing binary adds is one golden has. In
the other two the assignment golden lists is listed, and its references
carry a difference the base already has at the objects they bind: p10, the
nets of a program instantiated in an interface are named `u.i` in golden and
`work@top.f.u.i` in ours (the interface is a module_inst in ours); p12, a
variable whose type is a type parameter is a logic_net in golden and a
logic_var in ours. Both are residues outside the law (the base's dump has
the same lines at the net and the variable).

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 32 conversions, 4 changes from NOT_EQUAL to STRICT_NOTEQUAL
(a29_program, k11_program_owner, vb17_program, va21_program_assign) and 154
new cases, all EQUAL; Surelog suite ProgramPortTypes and uhdm2rtlil
program_as_top EQUAL in both modes; sv-tests hdlconvertor_std2017_p745
EQUAL. Downstream: program_as_top goes from STATUS_DIFF to IDENTICAL; no
verdict moved away. No database moved bytes against the control with its
verdict unchanged.
