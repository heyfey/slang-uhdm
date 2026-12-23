# Pass 604, verifier (v11u604repro)

Verifier of `tools/probe/r11u604repro` (three laws).  Direction everywhere:
golden = Surelog v1.94 (LHS, `-`), ours (RHS, `+`).  Base f72fad7f4.

Verdict per law:

| law | verdict |
|---|---|
| § ifacePortReadMovesParamValue604 | ACCEPT-WITH-FIX (three v-fixes, below) |
| § bitsAnonTypeFoldSpansType604 | ACCEPT |
| § escIdNewlineEndSameLine604 | ACCEPT-WITH-FIX (one v-fix, below) |

## 1. Reproduction

- The worktree was the implementer's patch (`git apply -R --check` passes),
  the build had nothing to do, `build/slang-uhdm` had the md5 of the
  implementer's frozen binary.
- Implementer's 89 grid inputs (75 cases + 14 residues) with `vrun.sh` on
  the pristine and the implementer's binary: the 75 cases read STRICT_EQUAL,
  the 14 residues keep the verdicts the implementer's README names.
- The two ends of law 1 (`judge.py`: every elaborated interface instance's
  param_assign Rhs, golden / pristine / patched; `lines.py`: every dump line
  the patched binary moved, against golden's count) on the 49 older probe
  cases the law fires on (traces of the implementer's gate) and the three
  suite rows whose bytes moved with an unchanged verdict
  (GenForIfaceLocalparamNestedGen, iface_param_port_width, jeras_tcb_gpio):
  every moved Rhs is golden's object (location, parent operation, typespec
  full name), no line moved away from golden that is the law's (the dump
  line counts that drop are other listings of the same object golden also
  lists elsewhere, or tail listings the pristine output lacks too).  The two
  not-equal older cases the law fires on (r11u162verify cx/x02, r11u164repro
  PV/a06_mp_ordered_two) read WORKS at both ends; a06 and
  iface_param_port_width are pass 606's ground (golden shares this Rhs with a
  receiver's reduced bound): the law moves the same object golden shares, so
  the two laws agree there.

## 2. Breaks found (implementer's binary) and fixes

Held-out grid: `tests/probe/v11u604repro/cases`, residues
`tools/probe/v11u604repro/residue`, every interface named `chan_if` with
port names `link` / `lk` / `q` / `pp`, parameters WIDTH / DEPTH / AW (no
`bus_if`, `sub`, `P`, `L` of the implementer's grid).

| cell | pristine | implementer | golden | kind | fix |
|---|---|---|---|---|---|
| N/k_nonansi (non-ANSI reader, genfor read) | Rhs at decl 1:43 = golden | moved to 9:26 | 1:43 | right -> wrong | NONANSI |
| N/k_nonansi_alone_range | 1:43 = golden | moved | 1:43 | right -> wrong | NONANSI |
| N/k_nonansi_after (ANSI reader, then non-ANSI) | decl | non-ANSI reader's read | ANSI reader's 6:26 | moved to a read golden does not hold | NONANSI |
| R/r_array_after, r_iface_reader_after, r_program_after | decl | the module reader's read | the later array / interface / program reader's read 12:10 | moved to a read golden does not hold | READERKIND |
| P/p_portdim_lp, p_lp_portdim_two_readers | decl | the localparam's 7:22 | the port dimension 6:40 | moved to a read golden does not hold (order) | PORTDIMORDER |
| E/e_ref_in_op, e_ref_in_op2 (`b & \x_y<NL>`) | operation / cont_assign end 4:20 | 4:21 / 4:17 (own start + 9) in the listings after the identifier, 4:20 in the earlier ones | 4:25 | a location golden lacks | ESCNLOWN |

Fixes (all inside the implementer's laws, each behind its own `fixOn(604,
...)` switch; `R11V604_OFF=1` drops all four):

- `R11V604_READERKIND_OFF` (src/UhdmExporter.cpp, the reader loop): an
  interface instance or a program instance with an interface port, and every
  element of an instance array, is a reader like a module instance, in
  instantiation order.  Golden: alone (r_array_alone, r_iface_reader_alone,
  r_program_alone) the value moves to their read; after a module reader
  (r_*_after) theirs wins; before it (r_*_before) the module reader's wins.
- `R11V604_NONANSI_OFF`: a reader whose port list is not ANSI reads nothing
  (pair k_nonansi_alone_range / n_ansi_alone_range; k_nonansi_after: the ANSI
  reader before keeps the value; k_nonansi_before: the ANSI reader after
  takes it).
- `R11V604_PORTDIMORDER_OFF`: the port header's packed dimensions are read
  after the localparam initializers, with the other packed dimensions (pair
  p_portdim_lp / p_lp_alone; body dimensions still after the port's:
  p_portdim_lp_var, implementer's l46).
- `R11V604_ESCNLOWN_OFF` (setLoc and locKey497): the end is rewritten only
  for the identifier's own span (end - start = width - 5, the backslash and
  the name); a parent that ends with the identifier keeps the pristine end
  (named abstention: golden ends it at the identifier's moved end, 4:25).

## 3. Clauses

The implementer's 19 B lines and 7 A lines stand; added (CLAUSES of
r11u604repro, marked v-fix): 5 B lines (array, interface, program readers
in instantiation order; a non-ANSI reader reads nothing; port dimensions
after localparams), 3 A lines for law 1 (unary / cast / concatenation as the
winning read; a read in a function; an abstained read after a handled one),
1 B line and 1 A line for law 3.

Law 3's "+ 6": Surelog's preprocessor writes an escaped identifier as
`#~@name#~@` (CommonListenerHelper.h:52 `EscapeSequence`,
SV3_1aPpTreeShapeListener.cpp:1050-1062, the newline appended after it), so
the token is the name's length + 6 wide on its own line.  Golden on the
held-out grid: length 1, 2, 7, 30 (e_len1/2/7/30), `\a+b`, `\bus[3]`, CRLF,
a tab or other tokens before, two escaped identifiers on one line, the next
line indented, a variable, a net, an ANSI port, an instance name, an
assignment left-hand side: every cell is start + length + 6 on the start
line and the law reproduces it (EQUAL).  Objects whose span does not come
through nameSpan keep the pristine width (named gaps, residue E: a
parameter, a named block, a range bound reference, a port-connection
reference, a hierarchical path element; golden gives them the same + 6).
`\9lives`, `\$x` are rejected by slang; a tab-terminated identifier has no
golden.

Law 2: held out `$bits` of a nested anonymous struct member type, a 2-D
packed array of an anonymous struct, `union packed` of two equal members, a
space or a newline before the parenthesis, an operand of `*`, a parameter
default, a typed localparam, a continuous assign, an always_comb, a
function: the constant spans the type in golden and in ours (EQUAL; the
function cell is not equal for another object, the constant reads golden's
2:44-2:85).  `$bits(enum ...)`: golden writes no fold (structural, not
taken); a range bound and a generate condition: golden has a type-spanned
constant ours lacks (structural, both binaries, residue B); `$high` /
`$size` of a type are not the law's.  The law writes the span only (no
dump line moved away from golden in any cell).

## 4. Held-out grid coverage (verified binary)

| law | cells built | golden differs from pristine at the object | patched right at the object | gaps (law abstains) | breaks left |
|---|---|---|---|---|---|
| 1 ifacePortRead | 107 (+1 slang reject) | 101 | 90 | 11 (unary, cast, concatenation, an abstained read after a handled one x6, a function read, a unary after a range) | 0 |
| 2 bitsAnon | 17 | 11 (+2 where golden's object is missing in ours: range bound, generate condition) | 11 | 0 | 0 |
| 3 escIdNewline | 22 (+3 without a database) | 21 | 17 moved, every moved object golden's (15 EQUAL) | 4 (parameter, named block, range reference, hierarchical path: objects outside nameSpan) | 0 |

Breaks on the implementer's binary: law 1 two right -> wrong cells and six
cells moved to a read golden does not hold; law 3 two cells with a
location golden lacks.  All fixed (table in §2).

### What every cell had in common, and the cell that flips it

| template item (law 1) | flipped by |
|---|---|
| interface parameter in a `#(...)` header | F/f_body_param (a body `parameter`) |
| `parameter int` | F/f_untyped_param (untyped), residue F/f_logic_param (`logic [3:0]`: moved right; golden's value takes a fresh loc-less logic_typespec, ours keeps the declaration's, as on both binaries) |
| literal default, no override | K/i_default_expr, i_override_expr, i_override_from_parent, i_one_reader_two_inst |
| interface instance in the top module | F/f_iface_in_mid (and the implementer's m19) |
| one interface instance | K/i_two_inst_one_read, i_two_inst_two_readers, k_two_ports_two_ifaces |
| a module reader, ANSI, plain port type | R (array, interface, program readers), N (non-ANSI), K/i_modport |
| named connection | the implementer's m17 (positional), m13b (implicit) |
| one reader, no reader parameter | R/r_three_readers, K/k_branch_per_inst(_rev) |
| read through the first parameter WIDTH | K/e_two_params, z_loop_init_body, k_genif_else_taken (DEPTH), i_localparam_read (an interface localparam) |
| the read as an operand of `*` | K/e_bare, e_neq, e_nested, e_logand, e_twice, residue K (unary, cast, concatenation, conditional, `$clog2`) |
| law 3: `wire`, `;` at the start of the next line | E/e_var, e_inst, e_port_ansi, e_ref_lhs, e_next_line_indented, e_blank_line_after, e_comment_line_after |
| law 2: an untyped localparam | B/b_param_default, b_assign_expr, b_in_always, residue B/b_in_function |

The F cases and the two E cases after the blank or comment line were added
after the gate below had started; they read STRICT_EQUAL with `vrun.sh` on
the verified binary and in the probe-stage filter run named in §7.

## 5. Switch identity

- `R11U604_OFF=1` on the verified binary: the pristine bytes on all 89
  implementer inputs and all 143 held-out inputs that write a database.
- The four `R11V604_*_OFF` together (and `R11V604_OFF=1`): the
  implementer's binary's bytes on all 143 held-out inputs; the verified
  binary writes the implementer's bytes on all 89 implementer inputs and
  the 49 older probe cases the law fires on, and on every suite row the
  implementer's gate traced.
- Each v-fix alone moves only its own cells: READERKIND the nine array /
  interface / program cells, NONANSI three, PORTDIMORDER two, ESCNLOWN two.

## 6. Prediction for the gate (written before it ran)

Verified binary = the implementer's on every row the implementer's gate
traced, so the movers are the implementer's:

- probe: 45 conversions STRICT_NOTEQUAL -> EQUAL (r11u130repro grid/g6
  p09_child_reads_param; r11u146repro grid/hp g2_iface_port, g8_genif_port;
  r11u153verify cases/hp p01_modport_port, p02_case_generate,
  p03_genfor_bound; r11u155repro cases/PV g01-g09; r11u157hp cases/g1
  c11_param_binop, c15_genif_cond; r11u158repro cases/hp c11_param_binop;
  r11u161gen cases/gp b01_genif_cond_iface_param,
  c01_genfor_bound_iface_param, c03_genfor_init_bound_iface,
  e04_range_in_genblock; r11u162verify cases/cx
  x01_pv_fold_and_nested_pat, x13_pv_fold_nested_pat_typed_port,
  cases/pvl v01-v06; r11u173verify cases/gp g02_genif_cond_two_paths,
  g04_genfor_port_param_bound; v11u134repro grid/hp06; v11u146repro
  cases/hp h3_ifport_child, h4_ifport_gen; v11u155repro cases/PV p01, p02,
  p04, p06, p07, p09, p11, p12, p13; v11u552repro cases/A
  a10_lp_from_param); 2 changes staying not equal (r11u161gen
  gp/b05_gencase_cond_iface, v11u155repro PV/p03); new rows: the
  implementer's 75 and these 83 cases, all EQUAL.
- surelog: GenForIfaceLocalparamBound, InterfacePortParamGenerate,
  BitsAnonStruct, EscapedIdNewlineEdgePath, both modes (8 conversions).
- uhdm2rtlil: iface_scalar_localparam, iface_struct_field_partsel,
  bits_anon_struct, both modes (6); bytes move with the verdict unchanged
  on iface_param_port_width and jeras_tcb_gpio (judged at the moved
  objects: golden's).
- svtests: no mover.

## 7. Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (no trace variable), exit 0:

| stage | regressions | conversions | changes | new rows |
|---|---|---|---|---|
| probe | 0 | 45 | 2 | 158 (75 + 83), all EQUAL |
| surelog | 0 | 8 | 0 | 0 |
| uhdm2rtlil | 0 | 6 | 0 | 0 |
| svtests | 0 | 0 | 0 | 0 |

Every mover is the predicted one (§6), by name: the 45 probe conversions,
the two probe changes (b05 line 2 -> 1, the case-item read; p03 line ->
col, the pass-155 fold column), the 14 suite conversions.  One testflags
TIMEOUT and one sv-tests TIMEOUT as in the baselines.  The surelog and
uhdm2rtlil databases are byte-identical to the implementer's gate on every
row (1208 and 3100 compared) except lrm_nested_module default (EQUAL in
both): this gate's bytes are the pristine binary's and the verified
binary's (three runs each identical), the implementer's gate copy is the
odd one.  Bytes moved with the verdict unchanged (uhdm2rtlil, where a
downstream verdict can move): iface_param_port_width and jeras_tcb_gpio,
both modes; every moved object reads golden's (§1).

The five cases added after the gate started (F/f_untyped_param,
f_body_param, f_iface_in_mid; E/e_blank_line_after, e_comment_line_after):
probe stage `--filter v11u604repro` on the verified binary, exit 0, 88 new
rows, all EQUAL.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 600, 603, 602 and 605 and on
the comparator that also reads the object a reference is bound to (the
state header merged by hand; the other files without conflict). Judge:
the strict comparator of the head and the line comparison of the three
dumps (golden v1.94, the head's binary, the landing binary).

Pairs rerun: the 55 cells of the B lines of
`tools/probe/r11u604repro/CLAUSES`: 35 go to STRICT_EQUAL (28 from a
line difference, 4 from an end line, 3 from a column), 13 were
STRICT_EQUAL and keep the head's bytes, 7 are not equal before and
after (6 of them nearer to golden by the line comparison; the seventh,
the non-ANSI abstention, keeps the head's bytes). No object is added that golden
lacks: the two interface-reader cells that list one operation more
often than golden do so on the head too (the interface body is listed
twice by us and once by golden, pass 600's ground); the value the law
moves stands where golden has it.

Held-out cells (cases/landing, 24), from another template than the
grids: law 1 in fuller designs (two interface types into one reader;
two parameters read in two places; an overridden instance; the
interface declared in a submodule, and that submodule instantiated
twice; a reader beside a module without an interface port; one reader
on two interface instances; a modport port and a modport at the
connection; a positional connection; a read in the port header and in
the body; a localparam of the reader computed from the port's
parameter; a nested generate; a reader with a procedural block); law 2
in a package, in a function, twice on one line, over a type written on
several lines, in a parameter default; law 3 on a port in the header,
an instance name, two declarations, an indented variable, a net in a
generate block.

| result | cells |
|---|---|
| head not equal, landing binary STRICT_EQUAL | 20 |
| nearer to golden, another object still differs (z02 two parameters; z11 a column; z16 `$bits` in a function) | 3 |
| the head's bytes, not equal before and after (z15: `$bits` in a package parameter, golden's constant has another form) | 1 |
| lines the landing binary adds that golden lacks | 0 |

### The landing gate

Exit 0, `regressions=0` in the five stages, with the comparator that
also reads the object a reference is bound to. Surelog suite: 8
conversions (BitsAnonStruct, EscapedIdNewlineEdgePath,
GenForIfaceLocalparamBound, InterfacePortParamGenerate, both modes).
uhdm2rtlil: 6 (bits_anon_struct, iface_scalar_localparam,
iface_struct_field_partsel, both modes). Probe: the 45 older cases
convert, the two changes the verifier named
(`r11u161gen/cases/gp/b05_gencase_cond_iface`, `v11u155repro/cases/PV/p03`),
163 new cases, all EQUAL. sv-tests: no mover. Downstream: no verdict
moves.

Bytes against the control sweep with the verdict unchanged:
GenForIfaceLocalparamNestedGen in the Surelog suite;
iface_param_port_width and jeras_tcb_gpio in uhdm2rtlil and in the
downstream stage (verdicts as before).
