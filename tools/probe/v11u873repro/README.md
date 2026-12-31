# Pass 873, verifier (v11u873repro)

Base: the implementer's patch of pass 873 as the master moved it onto slot
H (passes 867, 868, 870 in the base); rebased binary = the master's build
of that tree (byte-identical to this tree's build before any edit of mine).
Direction in every diff: LHS / `<` / golden = Surelog; RHS / `>` = ours.
Cells are run in both views (`-parse` and `-parse -elabuhdm`) with the
accept options of scripts/verify_golden.py, judged by uhdm-cmp, the strict
comparator and the object-key listing (kind, name, line:col, parent kind
and name).  An independent verifier: this pass.

## Verdict: ACCEPT-WITH-FIX (all four laws)

| law | verdict | site | written twice? |
|---|---|---|---|
| § ansiExplicitPort873 | ACCEPT-WITH-FIX | `ansiExplicitPort873` / `ansiExplicitPortObj873` (ModuleEmit.cpp), called by `emitPorts`, `emitTopPorts` and the child port writer of `emitInstance` | it was: the child branch wrote its own LowConn place and its own HighConn (a bare `emitExpr`) beside the port writer's; now the port object of the law goes through the writer's LowConn reader (`placeChildLowConn`), its HighConn writer and its empty-connection operation (`emptyConnNullOp`), one text each (§ explicitChildConn873v) |
| § nonAnsiPortSignalAtHeader873 | ACCEPT | one pass after the elaborated net loop of `emitInstance` | no: it reads each object the builders wrote, once |
| § elabImplicitNetAnchor873 | ACCEPT-WITH-FIX | `elabImplicitNetAnchor873` (ModuleEmit.cpp) | it was: a second walk of the keepers beside `implicitNetKeptInElab`'s; now one walk `forEachElabKeeper873` serves both (§ elabKeeperOneWalk873v) |
| § defImplicitNetBinders873 | ACCEPT-WITH-FIX | `collectDefBoundNames`, `creates404` (UhdmExporter.cpp), the strNetRefs422 reader | it was, three times: the primitive set (`elabOnlyPrimKw873` beside emitGates' `elabOnly402` list), the gate-terminal output test (inline in creates404 and in strNetRefs422), the delay2 test (`udpFormDelay2_873` beside `udpShapedInstanceSyntax`); now `elabOnlyPrimitive873`, `defGateTermBinds873` and `delay2Override873` (src/EmitHelpers.h), each read by every site |

## Item (a): the tables

### The primitive set (18 names)

| reader | before | after |
|---|---|---|
| emitGates `elabOnly402` (definition view drops the gate) | its own list | `elabOnlyPrimitive873(name)` (byte-identical on every case of passes 402, 404, 422: 0 DIFF) |
| `collectDefBoundNames`, primitive branch | `elabOnlyPrimKw873(TokenKind)` | `elabOnlyPrimitive873` |
| `creates404` (law 404's place) | `elabOnlyPrimKw873` + inline output test | `elabOnlyPrimitive873` + `defGateTermBinds873` |
| strNetRefs422 (law 422's mint) | `elabOnlyPrimKw873` + inline output test | the same two |

The set: bufif0, bufif1, notif0, notif1, tran, tranif0, tranif1, rtran,
rtranif0, rtranif1, nmos, pmos, cmos, rnmos, rpmos, rcmos, pullup, pulldown.
Grid K (50 cells, each primitive with the implicit name at the output and
at an input terminal, both views): every one of the 18 went from base
CMP_FAIL to STRICT_EQUAL; the 8 logic gates (and, nand, or, nor, xor, xnor,
buf, not) bind and are unchanged (base equal).

### The UDP-form readers

| reader | scope | override | first terminal | empty terminal |
|---|---|---|---|---|
| `udpFormInstantiation` (binder, swallow) | the statement | none | not read | a UDP form |
| `udpFormDelay2_873` (binder, the pass) | the statement | `delay2Override873` | not read | a UDP form |
| binder after § udpFormTermBinds873v | the statement | as above | `isNetLvalueSyntax` (u29, u30 bind; u32 a select keeps the form) | a UDP form |
| `udpShapedInstanceSyntax` (ref_module listing) | one instance | `delay2Override873` (§ delay2OverrideOneRule873v: `#()` is no delay2, u28) | `isNetLvalueSyntax` | not a UDP form |
| `udpFormSwallow176` | the statement | none | `netLvalueSyntax176` | — |

One delay2 text now; the net_lvalue first-terminal test is the listing's
`isNetLvalueSyntax` in the binder too.  Left two texts: 176's own
`netLvalueSyntax176` (another pass's, documented there as reading a
concatenation differently) and the empty-terminal clause (no golden pair
of the binder measured).  In the UDP form a terminal that is an
expression binds (u19 to u25, CLAUSES), a bare name does not.

### The keeper walk

| caller | keeper of an instance connection | primitive arrays | after |
|---|---|---|---|
| `implicitNetKeptInElab` (law 858's, existence) | assignable names (`collectLhsSyms`) | walked | `forEachElabKeeper873(sym, body, bare = on, arrays = true)` |
| `elabImplicitNetAnchor873` (place) | its own walk: any name, a concatenation too (an04, an21, an22 put the net at the concatenation) | not walked (an05, an23) | the same walk: the connection's bare name only (after assignment and conversions), arrays walked |

A `.*` connection keeps the net; when it is the first keeper golden writes
the net with no location (an31, an32): the anchor abstains there (the
base's place); a keeper before it anchors (an33).  `.name` anchors at the
name (an20).

### Kind x builder x place of a non-ANSI port (grid P and pp, both views)

| kind | builder | place before | after |
|---|---|---|---|
| logic, wire, reg, enum, int, integer, signed, bit/logic packed 2-D, scalar struct, unpacked struct, tri inout | the ordinary builders | header (equal) | unchanged |
| packed array of a struct, input / output / output var, two names, three dims, ordered, generate, two instances, top only, same line, package type | `emitPackedStructArrayVar` / `...Net` | body declaration | header: STRICT_EQUAL |
| inout / input wire / two outputs of a packed struct array (p10, pp09, pp02) | `...Net` | body declaration | header; 1 line left: a vpiNetType golden does not write (another law) |
| re-declared in the body (p15) | | body | body (golden) |
| real, typedef'd vector, union array, interface, type parameter (pp05, pp11, pp14, pp18, pp22) | | base gaps of other mechanisms, byte-identical to the base | |

## Item (b): the explicit port, direction x expression (both views)

| direction | whole | bit select | part select | concatenation | operation | empty `.q()` |
|---|---|---|---|---|---|---|
| input | e13 EQ | x12 EQ | e02, e07, x01, x14 EQ | x03 EQ | e17 EQ | e15 EQ |
| output | x11 EQ | e04, x02 EQ | e01, e03, e09 EQ | e05, x04 EQ | (illegal) | x26 child EQ |
| inout | abstains (§ explicitInoutAbstains873v): golden carries CP0363, X/e08_inout (base bytes) | | | | | |

Children: named (e11, x22), ordered one terminal (x20, e12), ordered two
terminals in the UDP form (x21, x13), an operation first (x23), empty named
(x25, x26, x16), no connection (x07), generate (x09, x27, x24), two
instances (x08): all STRICT_EQUAL after the fixes.  Left: x05, x28 (a plain
port after an explicit one inherits the dot's typespec column in golden),
x19 (an interface holder, base-same), e16 (the implementer's abstention).

The definition and elaborated binders one step beyond: `pk::n`, `C::m`,
`$unit::x`, `u[0].n`, `a.b.c`, `i.sig`, a modport (B b01-b16): nothing of a
`::` name binds or places (b02, b15, b16 were wrong), the member of a
hierarchical name places nothing (b14 was wrong); the rest equal as
written.

## My changes

| name | switch | what | pair |
|---|---|---|---|
| § explicitInoutAbstains873v | R11V873_INOUT_OFF | `ansiExplicitPort873` false for an inout | X/e08_inout (golden CP0363) |
| § explicitNetTsUnparented873v | R11V873_TSPARENT_OFF | the elaborated net's typespec is unparented exactly when the net is the left side of the port's net declaration assignment | E e02 / e01, e17 / e07, e15 / e13 (parents, `--parent 1`) |
| § explicitChildConn873v | R11V873_CHILDCONN_OFF | the child port of the law goes through the port writer (LowConn reader, HighConn writer, empty operation) | X x21 / x20, x23, x25 / x22, x26, x16, x27 / x24, x09, x13 |
| § udpFormTermBinds873v | R11V873_UDPTERM_OFF | an expression terminal binds; a first terminal that is no net_lvalue leaves the UDP form | U u29 / u01, u30 / u16, u32, u19, u21 |
| § delay2OverrideOneRule873v | R11V873_DELAY2_OFF | one delay2 test; `#()` is none | U u28 / u02 |
| § defScopedNameBinds873v | R11V873_SCOPED_OFF | nothing of a `::` name binds (binder and walk404) | B b16 / b02, b15 / b12, b14 / b05 |
| § elabKeeperOneWalk873v | R11V873_KEEPER_OFF | one keeper walk, bare names, arrays; abstains when a `.*` is the first keeper | A an04 / an30, an05 / an01, an23 / an10, an33 / an32, an31 |
| (refactor) | none | `elabOnlyPrimitive873`, `defGateTermBinds873` | byte-identical |

Switch identity on 255 cells (the implementer's 72, my 183), both views:
`R11U873_OFF=1 R11V873_OFF=1` gives the base binary's bytes (500 same, 10
no database on either: slang rejects), `R11V873_OFF=1` gives the rebased
binary's bytes (the same counts).

## Cells (verified binary, both views)

- The implementer's 72 cells: 62 STRICT_EQUAL in both views, every gated
  one; the rest his residues (a01, e16, n05, n22, p10, p15, r01-r03) and
  X/e08_inout (base bytes).
- My 183 cells: 141 STRICT_EQUAL in both views, copied with their `LAW`
  files to tests/probe/v11u873repro/cases.  0 right before and wrong after
  (u30 was, on the rebased binary; u17 and u23, which the rebased binary
  broke, are back at the base's 2 lines).  Golden of the gated cells: no
  error in the parse view; the elaborated view of the output form carries
  Surelog's UH0718 (as the implementer's E cells), the probe stage reads
  the parse view only.
- Objects neither golden nor the base has: none in the design (key
  listing of every cell; the keys left are the parents of the base's range
  constants).  One outside it: the elaborated view of the input form
  (E e02, e07, e11, e12, e15, e20, X x01, x08, x13, x14, x16, x21-x23, x25,
  x28) lists a second copy of the port's net declaration assignment among
  the weakly referenced objects, reachable from nothing (collected; the
  gate judges with collection on).  A residue of the law, named.
- Neighbours, before the gate: the probe directories of passes 93, 130,
  171, 176, 185, 301, 402, 404, 422, 574, 662, 809, 842, 858, 862, 864,
  866, 869 (3008 cells, both views), base against verified, byte for byte:
  26 cells differ (in both views), 30 have no database on either (slang
  rejects, exit 3).  Every differing cell read against golden: 864 and
  869's E residues (18 cells), 301 p16, 574 pk04, 404 vn02, 176 u2, u3 now
  STRICT_EQUAL; 858 known_concat, 176 u7, u8 nearer (no new key).

## Residues

- U u17, u19-u25, A an21: the elaborated reference binds the definition
  net in golden (the implementer's n22 mechanism), 2 lines.
- U u06, u11-u14, u26: instance arrays and multi-instance statements of the
  UDP form (base gaps).
- X x05, x28: the column of a plain port's typespec after an explicit port.
- P p10, pp02, pp09: vpiNetType.  A an06: the generate scope's net.
- A an07, an08, an12-an14, pp16: macro and include locations (base-same).
- A an31, an32: a `.*` first keeper, golden's net has no location.
- A an22: a concatenation terminal's operation column (base-same).

## Predicted movers (written before the gate)

The implementer's 16 lines and 2 probe cases.  Beyond them, toward golden
only: rows with a `#()` instantiation of two or more ordered connections
(it now lists the ref_module and binds), UDP-form instantiations whose
first terminal is an operation, a literal or a call (binder) or whose
terminals hold an expression, implicit nets read as `pkg::x` or at a
concatenated connection.  No regression.

## Landing check (master, land-change 1a)

The verified patch on the head that holds pass 872; the base binary is
that head's, both views, the collection on. The patch applied with no
conflict and the three sources hold exactly the verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`, written before the
verified patch was read): an explicit ANSI input port over a part-select
and an explicit output port, instantiated by name (z01); non-ANSI ports
that are a packed array of a struct, a struct and an output array (z02);
implicit nets kept by an instance connection, a `bufif1` and an `and`,
with a continuous assignment before them (z03); `pullup`, `tran`, a
module instantiated in the UDP form under `#(1)` and a hierarchical
read of an instance's port (z04). z01, z03 and z04 are not equal on the
base, z02 reads STRICT_NOTEQUAL (line) on the base; all four are
STRICT_EQUAL on the patched binary in both views.

Deaths: the patched binary was run on every source of the pass's four
directories (259 sources) in both views: no signal and no exit 5.

Held cells (the landing cells of the earlier passes, 308 a view): 306
write the same bytes before and after in each view. `v11u846repro/
landing/z02` (it holds an explicit port) is not equal before and after
and nearer golden: 73 reached keys apart before, 49 after (80 and 60 in
the elaborated view). `v11u844repro/landing/z04` gives no database on
either binary (Surelog dies on it in the elaborated view).

Own cells (255 a view): the 197 gated cases are STRICT_EQUAL after in
both views (57 before). Of the 58 evidence cells 6 are STRICT_EQUAL
before and after, 2 go from not equal to STRICT_NOTEQUAL, 45 stay not
equal, on 4 slang rejects the source and on one Surelog gives no
database. By object keys 314 cell views are nearer golden, 186 the
same, none further; no cell is further in reached objects.

Keys neither golden nor the base has, 36 cell views and `z01`, one
shape, at an explicit input port whose expression is a select: the two
constants of the select's bounds name the select as their parent where
golden's name none (the parent is not part of equal), and in the
elaborated view the database holds a second copy of the port's net
declaration assignment with its select, under no object of the design
(uhdm-dump prints it among the weakly referenced objects). It is the
residue the verifier names; uhdm-cmp and the strict comparator read
these cells equal.

### The landing gate

One gate for passes 873 and 874, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=7 changes=0 only-fresh=317 only-committed=0
    evidence    runs=146327 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=28 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Fourteen of the 28 conversions of the Surelog stage and the two of the
uhdm2rtlil stage are this pass's, the verifier's sixteen lines; the
others are pass 874's. Two of the seven probe conversions are this
pass's (r11u301repro p16 and r11u574repro pk04), and 197 of the 317
fresh probe cases (56 of the implementer, 141 of the verifier), all
EQUAL. In the downstream stage the nested test sv_elab_issues/issue_67
goes from EQUIVALENT to IDENTICAL. Content scan against the control
sweep of the head: 358 databases moved, the 216 of this pass's
verifier's scan and the 142 of pass 874's, and none else; this pass's
are the 197 fresh cases, the two probe conversions, the sixteen
converted lines and Verilator t_lint_implicit_port.v, toward golden.
