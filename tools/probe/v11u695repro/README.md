# Pass 695, verifier (v11u695repro)

Verdict per law:

| Law | Switch | Verdict |
|---|---|---|
| § pkgNamedDimsTdNoLawSCopy695 | R11U695_F3NOLAWS_OFF | ACCEPT |
| § pkgNamedDimsRangePhantom695 | R11U695_F3RANGEPHANTOM_OFF | ACCEPT (it changes saved bytes toward golden) |
| § patParamAggCopyClone695 | R11U695_PATAGGCLONE_OFF | ACCEPT-WITH-FIX (§ aggCloneAliasOfAlias695v, R11V695_ALIASOFALIAS_OFF) |

The verifier worked in the implementer's worktree, on base 298373ca6, with
the implementer's binary, the pristine binary of the base, and its own
verified binary. Cell runner: the campaign's prun (Surelog `-parse`,
`-nobuiltin`). Both modes: default, and `-elabuhdm` / `--elabuhdm`. A cell is
judged by object keys (kind, name, line, parent kind, parent name) of golden,
base and patched. Here `go` is golden's keys that ours lacks, `oo` is ours
beyond golden, and `idnew` is keys above both golden's and the base's count.
A cell is also judged by the order-free distance: the multiset of dump lines,
indentation stripped, `id:N` normalised. Numbers are golden / base / patched,
default mode unless shown.

## The fix: § aggCloneAliasOfAlias695v (R11V695_ALIASOFALIAS_OFF)

Cell sp/v02_alias_of_alias is `typedef ctrl_t c2_t; localparam c2_t D = '0;`
with `m = '{default: D}`.

On the implementer's binary this cell broke:

- idnew 3, oo 0 to 3: a struct_typespec `c2_t` ^ref_typespec, plus its two
  members.
- Golden's clone is named by the struct's OWN typedef, `ctrl_t`, and the
  copy's ref binds an `unsupported_typespec 'c2_t'`. That is a name and an
  object the law did not write.

The fix makes the law abstain when the parameter's typedef aliases another
typedef. The cell now reads the base's bytes. It is an A residue, with
v02b_alias_present as the control: the same source with D typed `ctrl_t` is
STRICT_EQUAL.

I also added R11U695_AGGUNPARENT_OFF, a switch that drops the implementer's
UhdmExporter exemption on its own (a measurement switch, below). R11V695_OFF
on the verified binary gives the implementer binary's bytes in 109 of 109
cells in both modes.

## Master's items

### 1. § patParamAggCopyClone695: where the law fires

The law sits inside § ownPatParamSubst545 and fires only where 545
substitutes. 545 substitutes in these cases:

- a KEYED item (`default:` or a member key; index setters do not call it);
- the parameter is a body parameter of a definition WITHOUT a parameter port
  list;
- the parameter has a constant Rhs.

So the edges the master saw are 545's predicate. They are now measured as
clauses:

- **p01 and p02** (same bytes): both leaf modules have `#(parameter ...)`
  headers. Golden keeps the bare ref_obj for every pattern there (p01:
  `ref_obj 'D' 14:26`, `15:31`, `D1 16:45`, `17:25`, `18:22`, `DO 19:31`;
  p02: `D 20:36`, `21:33`, `25:20`, `31:32`, `MP 18:31`, `UD 28:31`). Golden
  neither substitutes nor clones.
  - This is a B clause. The pair is v01b_no_header (K is a body localparam:
    golden clones, 199 objects STRICT_EQUAL) against v01_header_param
    (`#(parameter int K = 0)`: golden keeps the ref, base = patched =
    golden).
  - It is the parameter K that stops x5's nonblocking `'{default: D1}` in
    p01. It is not the enum member, the second struct, or the number of
    patterns: s17 and s14 fire, and so does v20, with two parameters.
- **x7 positional `'{D, D}`**: golden keeps ref_obj D (9:11, 9:14). This is a
  B clause, with the pair s02_default against v22_positional (a copy of x7).
- **x3, a pattern-valued parameter**: golden DOES substitute and clone
  (struct_typespec ^ref_typespec 3). The base already writes this through §
  defaultParamPatternClone624, traced on x3. The value form is therefore not
  a clause of this law, and x3 stays STRICT_EQUAL.
- **x6, index keys**: golden substitutes the value and clones once per key
  (constant 6:25 ^param_assign 4, struct_typespec ^ref_typespec 3). Base and
  patched keep two ref_obj. This is a GAP of 545: index setters never call
  it, and the int-valued v12_index_int shows the same.
  - It is named with an A line (v23_index_struct = x6, v12_index_int) and
    not widened. The widening would change 545's substitution for every
    index-keyed pattern of an int parameter in the corpus, which is not this
    pass's law.
- **v08 and v10, cast or concatenation values** (`ctrl_t'(3'b101)`,
  `{1'b1, 2'b10}`): golden substitutes and clones. 545 has no constant Rhs
  there, so this is a gap, A.
- **x8, two child instances, 12 to 2**: the two missing keys are
  `struct_net 'm' ^array_net` and `ref_typespec ^struct_net`. The second
  instance's element net is a struct_net in golden and a logic_net in ours,
  in base and patched alike. This is outside the law, and it is the
  implementer's s07/s19 residue. My v07_gen_child shows the same.
- **x4, continuous assignment, 25 to 15**: the remaining keys are the
  elaborated cont_assign's copy of the pattern. Golden has a tagged_pattern
  with `constant 6:25 ^tagged_pattern` and `string_typespec 'default'`.
  Ours keeps `ref_obj 'D' 8:25 ^operation`: 545 does not substitute in the
  re-emitted cont_assign. This is a 545 gap and the residue s03.
- **The exemption in UhdmExporter's left-side unparenting**: the law-134
  model unparents every typedef object of a key that a continuous
  assignment's left side uses. The exemption keeps the law's clones at the
  copy's ref_typespec, which is golden's parent.
  - The pair is v27_cont_assign_lhs (`assign q = m[1]` with q of the
    typedef) against v27b_proc_lhs (`always_comb q = m[1]`).
  - With R11U695_AGGUNPARENT_OFF, v27 writes 2 clones ^- where golden has
    ^ref_typespec. Strict reads equal either way: the parent is a key, not a
    strict field. v27b does not move.
  - On array_var_elem_copy_field_write the exemption keeps 5 clones at
    ^ref_typespec (off: 3 of them ^-).
  - The implementer's "s14, two patterns" does not reproduce: s14's bytes do
    not move with the exemption off.

### 2. § pkgNamedDimsTdNoLawSCopy695

**n01** (894 to 872, go 139 to 137, oo 96 to 92):

- `p::sh_t` 3:11 ^-: 0 / 1 / 0. `sh_t` 0:0 ^-: 0 / 1 / 0. Range
  ^logic_typespec `p::sh_t`: 3 / 4 / 3. The packed_array_typespec 3:11:
  1 / 0 / 1. Every key the law touches reaches golden's count.
- sh2_t (`ele_t [1:0][2:0]`), chain_t (`sh_t [1:0]`), sta_t and ena_t are
  unchanged, because pass 111 builds no L for them (two dimensions, a chain).
  That is outside the law, and those are the 22 lines left.

**n02** (197 to 114, go 22 to 18, oo 44 to 30):

- `p::sh_t` 3:11 ^-: 0 / 3 / 0, `q::sh_t` 0 / 1 / 0, `sh_t` 0:0 0 / 1 / 0,
  `sh_t` 41:5 (generate) 0 / 1 / 0.
- ref_typespec ^`p::sh_t`: 1 / 4 / 1.
- Golden holds ONE `p::sh_t` logic_typespec for all uses and instances,
  located at 47:38, the function formal. So the listing object is shared by
  every use, and our L is that object.
- Left over: the function's `sh_t` copy (q03), and our L at ^module_inst
  `a5` against golden's ^- (base too).

**Abstentions**: in every one, golden shares the one listing object too, so
they are gaps, not boundaries (q03, q05, q06, q09, q10, q11, and my w01,
w02, w08). Ours reads closer by the order-free distance in each:

| Cell | Distance base to patched |
|---|---|
| q03 | 87 to 82 |
| q05 | 313 to 297 |
| q06 | 30 to 18 |
| q09 | 95 to 94 |
| q10 | 24 to 8 |
| q11 | 26 to 14 |
| w01 | 9 to 6 |
| w02 | 92 to 78 |
| w08 | 135 to 129 |

**e11 and a03** (an import in the module header), and my w11, w12 and w13
(explicit or wildcard, header or body):

- Golden's one object IS the package's listing object. It is listed under
  the package's vpiTypedef with L's shape: the package instance, the element
  ref, the range at the phantom.
- Golden locates that object at the first use (`q2::row_t` 7:3, `p::sh_t`
  6:3) and leaves it unparented.
- The law binds L there, which is right by identity: keys 9/5 to 5/3, and
  the order-free distance 34 to 18 in e11, a03 and w12.
- The strict file count rises 10 to 12 because golden's single object is
  located, ours is not, and every use now points at it.
- The law does NOT abstain there. Abstaining would keep three per-use copies
  that golden does not have.
- The CLAUSES A line for the import is rewritten to say so.

### 3. § pkgNamedDimsRangePhantom695

The phantom survives the save. In golden and in ours it is the parent of a
reached range, and it is written as `packed_array_typespec '' 3:11 ^-`.

In q07 (key counts golden / patched / switch-off):

| Key | Golden | Patched | Switch off |
|---|---|---|---|
| packed_array_typespec 3:11 ^- | 1 | 1 | 0 |
| range 3:17 ^packed_array_typespec | 1 | 1 | 0 |
| range ^logic_typespec 'p::sh_t' | 0 | 0 | 1 |

- With R11U695_F3RANGEPHANTOM_OFF the saved file differs (md5 327cd19e
  against 24d1be99).
- The law writes golden's bytes, so it stays.
- `uhdm-dump` exits 0 on every patched database of the 109 cells, in both
  modes: nothing dangles.

### 4. Converted rows by object identity (both modes)

| Row | go (base to patched) | oo |
|---|---|---|
| packed_typedef_elem_select | 4 to 0 | 10 to 0 |
| elem_copy_field_write_alias | 20 to 1 | 1 to 1 |
| array_var_elem_copy_field_write | 85 to 1 | 1 to 1 |

idnew is 0 for all three. The 1/1 key left in each of the last two rows is
the base's own, unchanged:

- alias: `constant '' 62:21` is ^operation in golden and ^- in ours.
- array_var: `struct_typespec 'predec_t' 19:11` is ^ref_typespec in golden
  and ^- in ours.

### 5. The nine older probe conversions

All are STRICT_EQUAL in both modes on the verified binary, with go 0 and oo 0:

- r11u284 E e03, e06, e07, e09
- r11u510 A a3
- v11u111 f3 y31
- v11u134 grid bc05
- v11u284 VE ve05, ve06

Each is a module use of a package `typedef ele_t [d] T`. The mover is §
pkgNamedDimsTdNoLawSCopy695: the LAW-S and definition-net copies are gone.
The phantom adds the range's parent. The two changes are e11 (item 2) and
x40: file records 9 to 2, oo 4 to 1, go 3 to 1.

### 6. Abstentions, residues, switch-off identity

- **src/law/LawState.h** against the base: only the pass-695 block is added
  (`namedDimsL695`, `patAggClone695`).
- **The worktree** holds the patch, tests/LAWS.md, and the verifier's files.
- **Switch-off identity** on the verified binary, 109 cells (the
  implementer's 41, my 42, the master's 4 + 8, the 3 rows, the 11 probe
  movers), both modes, byte for byte:
  - R11U695_OFF against the pristine binary: 109 of 109, both modes.
  - All five switches against the pristine binary: 109 of 109, both modes.
  - R11V695_OFF against the implementer's binary: 109 of 109, both modes.
- **tests/probe/r11u695repro and v11u695repro**: every case reads
  STRICT_EQUAL in both modes. No cell holds fewer of golden's objects than
  the base, and lcobjects flags none of the 109 cells in either mode.

### 8. Bug records (pinned Surelog v1.96 and slang v12.2)

- **named_dims_drop**: reproduced. Surelog's elaborated `work@top.arr` is a
  logic_var bound to `data_t`, 16 bits, with the `[3:0]` gone; slang's is a
  packed_array_var, 64 bits.
  - IEEE 1800-2017 7.4.1, 7.4.5 and 6.18 decide it cleanly: further packed
    dimensions on a typedef's use add dimensions.
- **implicit_net_param**: reproduced. Golden's `leaf` definition holds
  `logic_net work@leaf.N` (6:12); slang has none.
  - 6.10 decides it cleanly: an implicit net is made only for an undeclared
    identifier in a port expression, a terminal, or a continuous-assign
    left side. N is a declared parameter, in an instance-array range, of
    another scope.

## Attack grid (held out; tests/probe/v11u695repro/cases, residues tools/probe/v11u695repro/cases)

Axes varied for the pattern law:

- the parameter keyword
- the definition header
- the typedef form: alias of alias, signed
- member kinds: nested struct, vector typedef
- the value form: `'1`, a cast, a concatenation, a sized literal
- names and declaration order
- the key form: positional, index (int and struct)
- the target: packed array of structs
- the place: interface, function local, task, initial, generate-if, a
  module in a generate-for
- two parameters
- the left side: element of a 2-D array, member write, element copy,
  continuous-assign left side

Axes varied for the named-dims law:

- an interface signal
- an unpacked use
- a bound from a package parameter
- a module in a generate-for
- `bit` and signed elements
- an output variable port with always_ff
- a type parameter's default
- a localparam value
- two distinct modules
- an ascending range
- imports: explicit and wildcard, body and header

| Cell | Default mode | Elab mode | Note |
|---|---|---|---|
| sp v01b, v06, v09, v11, v13, v14, v15, v18, v20, v21, v24, v25, v26, v27, v27b, v02b | CMP_FAIL to STRICT_EQUAL | same | the law works |
| sp v01_header_param, v22_positional | equal, unchanged | same | boundary (golden keeps ref) |
| sp v02_alias_of_alias | break, fixed: base bytes | same | A |
| sp v03, v04 | go 26 to 20, 20 to 9 | same | A: member typedef clones |
| sp v05_interface | CMP_FAIL to STRICT_NOTEQUAL endline | same | A: interface span |
| sp v07_gen_child | go 14 to 4 | same | A: struct_net |
| sp v08, v10, v12, v23 | unchanged | same | A: 545 gaps |
| sp v19_gen_if | unchanged | same | A (as s08) |
| nd w03, w04, w06, w07, w09, w10 | STRICT_NOTEQUAL (w07 STRICT_EQUAL) to STRICT_EQUAL | same | the law works |
| nd w01, w02, w08, w11, w12, w13 | closer, go to 0 or down | same | A |
| nd w05, w14 | unchanged (no L) | same | A |

Coverage of the cells where golden shows the behaviour:

- pattern law: 19 of 30 (my grid)
- named-dims law: 6 of 14 equal, and 12 of 14 closer

What every cell has in common, and the cell that flips each item:

| Shared by every cell | Flipping cell |
|---|---|
| a single file | (not flipped) |
| top named `top` | (not flipped) |
| package `p` | w05 names it `defs` |
| the struct's typedef in the parameter's own module | s09 (package typedef) |
| packed, unsigned | v18 signed |
| one pattern per statement | v20 |
| always one instance, or a generate | x8, s07 |

## Predicted movers (written before the gate)

- **probe**: conversions = the implementer's 9 (r11u284 e03, e06, e07, e09;
  r11u510 a3; v11u111 y31; v11u134 bc05; v11u284 ve05, ve06).
  - changes = 2, both open: r11u284 e11 (file 10 to 12) and v11u111 x40
    (file 9 to 2).
  - only-fresh = the implementer's 18 cases plus my 24 (42).
  - regressions = 0.
- **surelog**: no mover.
- **uhdm2rtlil**: conversions = 6: packed_typedef_elem_select,
  elem_copy_field_write_alias and array_var_elem_copy_field_write in both
  modes. No other mover.
- **svtests**: no mover. No sv-tests row is expected to hold a package
  named-dims typedef or a module struct parameter as a keyed pattern value.

## Gate and content scan

The gate ran on the frozen verified binary, over probe, surelog, uhdm2rtlil
and svtests, after `scripts/law_index.py`. Exit status 0.

| Stage | Line |
|---|---|
| probe | `regressions=0 conversions=9 changes=2 only-fresh=42 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

Every mover is exactly the prediction above.

Content scan against control/298373ca6: 262 pairs moved.

- **42 ONLY_SWEEP**: the new cases.
- **6**: the three converted rows, in both modes.
- **11**: the probe conversions and changes.
- **e12_func_arg and vb07_imported_struct_in_module**: two open probe cases
  whose verdict stayed the same. Both read closer to golden:

  | Case | Order-free distance | go | oo |
  |---|---|---|---|
  | e12 | 16 to 9 | 2 to 0 | 3 to 2 |
  | vb07 | 36 to 16 | 5 to 3 | 9 to 5 |

  Both are the same package named-dims binding.
- **The checkout path, not content**:
  - t07_nested_struct_dag16 (RAW): pristine and verified bytes are the same
    in this worktree.
  - The rest are the surelog UVM rows, ApbSlave (col) and Tnoc (RAW); the
    ibex rows and prim_lfsr_perm (uhdm2rtlil, both modes); and 157 sv-tests
    UVM and constraint rows.
  - The pristine binary was rerun on each row's own command line in this
    worktree: all 47 suite rows and a sample of 32 of the 157 sv-tests rows
    (every fifth) read STRICT_EQUAL to the gate's database (strictcmp
    `--canon-fullname 2`), or byte-identical (Tnoc, both modes).
- **uhdm2rtlil rows whose bytes moved while the verdict stayed not equal**:
  none by content (only the path rows above).

## Residues, ranked by golden's keys left

1. **545's gaps**, where golden substitutes and clones and ours keeps the
   ref_obj:
   - index keys (x6 = v23, 24 keys; v12)
   - cast and concatenation values (v08, 13 keys; v10)
   - the elaborated continuous assignment's copy (s03 / x4, 15 keys)
2. **Member typedef clones**: v03 (20 keys) and v04 (9 keys).
3. **The later instances' struct_net**: s07, s19, x8, v07 (2 to 4 keys).
4. **Named-dims**:
   - imports: golden locates the listing object at the first use (a03,
     e11, w11, w12, w13)
   - the interface and unpacked per-use copies (w01, w02)
   - the localparam's element clone (w08)
   - pass 111's L missing for `bit` and signed elements (w05, w14)
   - the implementer's nd residues
5. **v02 alias of alias** (12 keys, the base's bytes; the fix).
6. **v05 interface**: endline of the struct spans, the base's own.

## Slips

None of the removal, fence or lock rules were broken by this verifier.

The first R11V695 measurement switch for the exemption sat under fixOn, so
R11V695_OFF also dropped the implementer's exemption, and one cell
(array_var_elem_copy_field_write) differed from the implementer's binary. I
found it in the identity check and moved the switch to lawOn
(R11U695_AGGUNPARENT_OFF) before the gate.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 690 to 693, built
in the main tree, against the binary of that head. Four held-out
cells and eight one-change variants of s02 (`landing/`), the three
clause pairs and four of the verifier's cells, default and
`-elabuhdm`: every run exits 0, no object neither golden nor the base
has, no key of golden lost, no key above golden's and the base's
count. Order-free distance of the dumps to golden (base to patched;
golden's objects missing, base to patched), default / elaborated:

| cell | default | elaborated |
|---|---|---|
| n01 named-dims typedefs over a vector, a struct, an enum, two dimensions, a chain; variable, port, parameter type, struct member; three instances | 894 to 872 (139 to 137) | 900 to 878 (139 to 137) |
| n02 explicit and wildcard imports, two packages, a `$unit` typedef, element writes, a generate-for, a function; six instances | 197 to 114 (22 to 18) | 267 to 184 (26 to 22) |
| p01 a child with a parameter header, six pattern forms, three instances | 2042, the base's bytes | 2157, the base's bytes |
| p02 package and module parameters, casts, initializers, a function, a generate-for; two instances | 1426, the base's bytes | 1548, the base's bytes |
| x1 child instance, x2 no begin/end, x5 nonblocking | 67 to 0, STRICT_EQUAL | 67 to 0, STRICT_EQUAL |
| x4 continuous assignment | 163 to 96 (25 to 15) | 182 to 115 (28 to 18) |
| x8 two child instances | 81 to 18 (12 to 2) | 81 to 18 (12 to 2) |
| x6 index keys | 164, the base's bytes | 164, the base's bytes |
| x3 pattern-valued parameter, x7 positional | equal on the base, unchanged | equal on the base, unchanged |

p01 and p02 keep the base's bytes because the pattern law fires only
where law 545 substitutes (a module without a parameter header): the
verifier's pair v01b / v01. The clause pairs read as the laws state;
v02 (alias of an alias) keeps the base's bytes, v02b converts.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil packed_typedef_elem_select,
elem_copy_field_write_alias and array_var_elem_copy_field_write
convert (default and testflags); downstream
packed_typedef_elem_select moves from EQUIVALENT to IDENTICAL; nine
older probe cases convert (r11u284 e03, e06, e07, e09; r11u510 a3;
v11u111 y31; v11u134 bc05; v11u284 ve05, ve06); two open probe cases
change their strict detail (v11u111 x40 file 9 to 2; r11u284 e11
file 10 to 12, nearer by keys: the residue named above); 42 new
probe cases, all EQUAL; the Surelog suite and sv-tests: no mover.
Content scan against the sweep of the previous head: these rows and
cases and two more open probe cases (r11u284 e12, v11u279 vb07,
nearer); every other database is identical.
