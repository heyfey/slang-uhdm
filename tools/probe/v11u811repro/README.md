# v11u811repro: the verifier of pass 811 (`param_unpacked_struct_array_default`)

This is the adversarial verification of r11u811repro. I rebuilt it on base
d7ae38a30c (Surelog/UHDM v2.3, slang v12.3, uhdm2rtlil v0.71.5) and attacked
it on 226 new cells, plus the master's two held-out cells y01 and y02.

## Verdict per law

| Law | Verdict | What the verifier changed |
|---|---|---|
| keyedParamReadSubst811 | ACCEPT | no change of its own. Its struct arm gained a probe mode that elabDefaultKeepForm811v asks. The `#(...)` clause is measured: the property is the presence of a parameter port list, and an empty `#()` counts (kc01 against kc06) |
| readPatParamFlatInPlace811 | ACCEPT-WITH-FIX | flatLiteralGuard811v (`R11V811_FLATGUARD_OFF`) and flatNoInPlaceStamp811v (`R11V811_NOSTAMP_OFF`) |
| unpackedDefaultKeepsPattern811 | ACCEPT-WITH-FIX | elabDefaultKeepForm811v (`R11V811_DEFFORM_OFF`) |

`R11V811_OFF=1` turns off all three of my fixes, and the binary then writes
the implementer's bytes. `R11U811_OFF=1` turns off all of the pass, and the
binary then writes the base's bytes.

## Breaks found on the implementer's binary (rebuilt on this base)

On the implementer's binary, the cells below have objects whose keys go above
both golden's count and the base's count (idlist23 keys, both modes).

- **unpackedDefaultKeepsPattern811.** It kept the pattern with the default
  value's own tree, but golden keeps the pattern with the value reduced to a
  constant:
  - an expression (kb02), a cast (kb03), a select (kb04), a member (kb13),
    an enum constant (ke15, ea16), a `$unit` parameter (kb08), a struct
    member read (sa10), a negated literal (ea24);
  - a parameter whose value is not a constant (kh05, ke12, ke13, kb11);
  - a struct element outside the clone chain of pass 721: an interface's
    struct (sc06, s17, ea26, where the array typespec reference was lost),
    a typedef of a typedef (ea25, sb11, one struct copy more than golden),
    and a package's typedef or parameter (sb09, sc05; the master's y01 had
    10 keys above both counts and y02 had 13);
  - a sized signed literal (ea20, ea08: an unparented int_typespec);
  - an overridden parameter whose tree at the site is the declaration's
    default (v11u680 landing e02 `gl[*].l .T(GT)`, 16 keys above).
- **readPatParamFlatInPlace811.** It rewrote the read parameter in place where
  golden keeps its tags:
  - a member wider than 64 bits (sd01);
  - a literal whose leading digit is x or z (sd03, sd06);
  - a unary minus (sd05);
  - a member given by an expression or by a parameter expression (sb06,
    sb07);
  - a `default:` key inside the read pattern (s04, the implementer's own
    abstention, which did not abstain).
- **readPatParamFlatInPlace811 with law 498's in-place stamp.** When another
  parameter member-selects the rewritten parameter (`A = D.a`; sa04, sa05),
  law 498 stamped a ref_typespec onto the rewritten D operand. Golden has no
  ref_typespec there.

The implementer reported 0 cells with new objects. My stricter object list
found 3 on its own grid: e03, s04 and s17.

## Fixes (each switched, each with its pairs in CLAUSES)

1. **elabDefaultKeepForm811v** (src/ParamEmit.cpp, at the ELABDEFPAT
   condition). Law 1 keeps the pattern only when all of these hold:
   - ours writes the reduced constant golden writes: an UnbasedUnsized
     literal, an IntegerLiteral that is not sized signed, a package
     parameter, or a bare parameter that keyedParamReadSubst811
     substitutes (asked in probe mode, which creates no objects);
   - for a packed struct or union element, the element is in pass 721's
     clone chain (unpStructLocal721) and its alias target is not itself a
     typedef;
   - the parameter is not overridden, or, if it is, its tree here is the
     actual and not the default.

   Pairs: ea20/ea21 (sized signed against unsigned), kb06/kb08 (package
   parameter against `$unit`).
2. **flatLiteralGuard811v** (src/ExprEmit.cpp). The in-place rewrite runs only
   when the read pattern has member keys alone and every member meets all of
   these:
   - it is at most 64 bits wide;
   - it is an IntegerLiteral, an UnbasedUnsized literal, a StringLiteral or
     a NamedValue;
   - its leading digit is not x, z or ?.

   These are pass 624v's measured flatten bounds. Pairs: sd01/sd02 (65 bits
   against 64), sd03/sd04 (leading x against inner x).
3. **flatNoInPlaceStamp811v** (src/ModuleEmit.cpp, in the 498 stamp loop). An
   operation the rewrite produced (recorded in flatRewrote811v,
   src/law/LawState.h) gets no in-place ref_typespec stamp. Pair: sa04/sa07.

I over-narrowed twice during the work and corrected both:
- An unsized decimal `5` is signed, so I now reject only *sized* signed
  literals (e02 and e03 are restored).
- A NamedValue member is allowed (sd12 is restored).

## The clauses the master asked about

- **The `#(...)` clause.** The property is the presence of a parameter port
  list, and an empty `#()` counts. Golden keeps the reference for kc01 (empty
  list), kc02 (another parameter in the list), kc03 (X in the list), kc04
  (the reader in the list) and kc05 (a localparam beside a list). It
  substitutes for kc06 (no list). In the elaborated view the list makes no
  difference.
- **The `int` clause.**
  - `int` and a typedef of `int` (ea09, ea18) expand to the array_expr fill.
  - `integer`, `shortint`, `longint` and `byte` keep the pattern, as golden
    does. Golden then types the kept constant with its own integer, shortint,
    longint or byte typespec, where ours writes int_typespec. That is the
    base's cause and is named a residue (ea03, ea04, ea05, ea10, ea11, ea22,
    ke02, ke04, ke05, ke06, e03).
  - Logic, bit, a vector typedef and a packed struct keep the pattern.
- **The "same module" clause.**
  - A package parameter (`p::X` or imported): golden's elaborated pattern
    keeps the reference, and the definition listing substitutes with the
    package's typespec reference. The latter is the implementer's abstention
    k09 and stays a residue (kb06, kb07).
  - A `$unit` parameter: golden reduces it to a constant, and law 1 abstains
    (kb08).
- **Readers of the rewritten parameter (law 2).**
  - Golden rewrites once, whatever the number of readers and their order
    (sa02 before, sa03 after, sa06 two patterns, sa07 a continuous
    assignment, sa08 the whole parameter, sa09 a member-key reader). All are
    EQUAL.
  - A parameter that member-selects D (sa04, sa05): golden types the
    elaborated A constant, and ours does not. This is a residue (it was
    CMP_FAIL before the pass as well).

## Grid (my 160 cells by name, both modes; base -> implementer -> verified)

| Transition | Cells |
|---|---|
| CMP_FAIL -> EQUAL -> EQUAL | 53 |
| EQUAL -> EQUAL -> EQUAL | 6 |
| CMP_FAIL -> CMP_FAIL -> CMP_FAIL | 68 (fewer objects golden lacks; see above) |
| CMP_FAIL -> STRICT_NOTEQUAL/CMP_FAIL -> same | 30 |
| CMP_FAIL -> EQUAL -> CMP_FAIL | 1 (ea20, abstained under elabDefaultKeepForm811v: a parent-only int_typespec) |

The 59 cells that are EQUAL in both modes are in
`tests/probe/v11u811repro/cases/{E,K,S}`. The other cells are in
`tools/probe/v11u811repro/cases/{E,K,S}`. Two of them, sb13 and sd11, are
rejected by slang (exit 3 in every binary) and are not cells.

The implementer's 66 cells are unchanged by my fixes, with these exceptions:
- s04 and s17 now write the base's bytes;
- e02 and e03 keep the implementer's form.

The target is STRICT_EQUAL in both modes (483 and 504 objects).

The master's y01 and y02 write the base's bytes in both modes, so no key is
above both counts:
- y01: golden/base 5370 dump-diff lines (parse) and 5820 (elab);
- y02: 2404 (parse) and 2594 (elab).

## Keys above both golden's and the base's counts on the verified binary

There are 21 such cells. Every one is a named residue:
- the int_typespec for integer, shortint, longint and byte, which is the
  base's cause;
- eb07 and kf04: one INT range constant is parented where golden leaves it
  unparented. Both are STRICT_EQUAL in that view;
- sb06: a ref_typespec under the tagged_pattern of a member given by a
  parameter, which the base also writes.

Golden has keys that ours loses in kb06, kb11, ke12, ke13, kh05, sa10 and
sb11. These are the definition view's reduced constant, which law 1 does not
write.

## Neighbours

I searched by tokens: a `default:` or a numeric index key inside a parameter's
assignment pattern, over tests/probe and tools/probe, plus the whole
directories of passes 721, 806 and 614 and their verifiers. That gave 1336
cells. I compared bytes in both modes, verified binary against base, with
`R11U811_OFF=1` as the control.

| Result | Cells |
|---|---|
| SAME in both modes | 1280 |
| moved, and OFF equals the base | 34 |
| OFFDIFF | 16 |
| no output in either binary | 6 |

- **Moved cells.** I read all 34 against golden. None loses a verdict.
  - Moved to STRICT_EQUAL: r11u149 n02, r11u670 p17, p18, p19, p21, p22,
    v11u721 p19, and v11u680 lpdef_a_dflt.
  - The rest move nearer to golden by dump-diff lines.
  - Three have keys above both counts:
    - v11u734 k02 and v11u530 PD are the base's range-bound form (golden's
      `MSB-1` operation, `Cfg.B` hier_path) on one more copy that golden
      also holds.
    - v11u405 va04 has one array_typespec more than golden: golden's
      overriding instance binds the array typespec the first instance
      minted. This is a residue.
    - r11u729 v18 is the byte/int_typespec residue.
- **OFFDIFF cells.** They are r11u730 da6 and the v11u730 cells. The base
  binary's own output changes with the length of the output path (a03: the
  base writes a different dump at two output paths), so these are not a
  difference of the pass. At one fixed path the verified binary with
  `R11U811_OFF=1` writes the base's bytes.
- **No output.** These are the base's own failures: v11u523 vt04 (signal 11
  in the base too), vt17 and v11u256 vf02 (rejected by slang).

## Switch-off identity (verified binary, 266 cells, both modes)

There are 266 cells: the implementer's cells, mine, y01, y02 and the 38 moved
neighbours.
- With `R11U811_OFF=1` the bytes are the base's.
- With `R11V811_OFF=1` the bytes are the implementer's.

Both hold on all cells except sb13 and sd11, which slang rejects. Every exit
status is 0 and every dump passes uhdm-dump.

## Gate prediction (written before the gate)

- uhdm2rtlil: conversions=2, `param_unpacked_struct_array_default` in
  default and in testflags.
- probe: only-fresh=79, every case EQUAL (the implementer's 20 and my 59).
- surelog and svtests: no change.
- regressions=0 in every stage.

The corpus search found 21 Surelog-suite rows and 19 uhdm2rtlil rows whose
sources hold a `default:` or an index key in a parameter's pattern, and 0
sv-tests rows. I expect none of them to move: they are baseline CMP_EQUAL
with int elements or concatenation values, or slang rejects them.

## Gate and content scan (measured)

- The gate exited 0.
  - probe: regressions=0 conversions=0 changes=0 only-fresh=79. All 79
    fresh cases are EQUAL and strict equal.
  - surelog: regressions=0 conversions=0 changes=0.
  - uhdm2rtlil: regressions=0 conversions=2. These are the two CONVERSION
    lines of `param_unpacked_struct_array_default`, default and testflags,
    CMP_NOTEQUAL -> CMP_EQUAL.
  - svtests: regressions=0 conversions=0 changes=0.
- The movers are as predicted.
- The content scan against control base809 found 71061 pairs with different
  bytes, of which 70978 are STRICT_EQUAL.
  - ONLY_SWEEP: 79, the fresh cases.
  - NOT_EQUAL: 2, the target's two rows (gate movers).
  - RAW_STRICT_EQUAL: 2, the probe case r11u123canon t07_nested_struct_dag16
    and the sv-tests row tnoc. For t07, base and verified binary write
    identical bytes in both modes at one output path. The implementer's scan
    showed the same two rows.

## Residues

- the int_typespec for integer, shortint, longint and byte (the base's cause);
- the reader fold: an elaborated `assign o = T[1]` is folded by ours and by
  the base, where golden keeps the bit_select under a kept pattern (ka01 and
  similar);
- sa04 and sa05: golden types the elaborated A constant and the elaborated
  clone operand;
- va04: the overrider's own array_typespec copy;
- the definition-view reduced constant of an expression default (kb02 to
  kb13);
- ea20: the parent-only int_typespec of a sized signed default;
- the base's sensitivity to the output path on the v11u730 cells.

No independent check ran on my fixes beyond this record.

## Surelog bugs

None found.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 807 and 812 landed
(the merged sources hold exactly the verifier's change; every other file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 226 single-file cells (the 79 gate cases of both
  directories and 147 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 79 gate cases
  STRICT_EQUAL in every view (82 own cells from not equal). 163 cells
  move, every one nearer to golden by differing dump lines and as line
  multisets. No cell is further from golden than the base. One residue
  cell (S sd11) has no golden: Surelog rejects it.
- 162 held-out cells of earlier landings and of this one, parse and
  elaborated view: every one keeps the base's bytes. `landing/z01`
  (package struct parameters as defaults of unpacked array parameters
  with a parameter-sized range and index keys) and `landing/z02` (package
  parameters as defaults of arrays, of a typedef'd array and of a
  two-dimensional array, in a module with a parameter port list) are not
  equal before and after: their struct elements stand outside the typedef
  clone chain the law requires, so the law abstains. Two older held-out
  cells have no golden in the elaborated view (Surelog v2.3 dies of a
  segmentation fault on them).
- By object keys (kind, name, line and column, parent kind): no object of
  golden's lost that the base holds. 14 own cells hold one key above
  golden's and the base's count, each a residue named above: E eb07 (a
  gate case, STRICT_EQUAL) and K kf04, one range constant whose parent
  is the operation where golden's has none; E e03, ea03, ea04, ea05,
  ea10, ea11, ea22 and K ke02, ke04, ke05, ke06, the int_typespec ours
  writes for an integer, shortint, longint or byte element where golden
  writes the element's own typespec; S sb06, one ref_typespec under a
  tagged pattern. Each of the 14 holds fewer keys golden lacks and fewer
  keys of golden's missing than on the base.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=79 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: param_unpacked_struct_array_default in both modes. Its
downstream verdict moves from DIVERGENT to IDENTICAL. The 79 fresh probe
cases read EQUAL.

Content scan against the head's control sweep: content moved in 81
pairs: the 79 fresh cases and param_unpacked_struct_array_default in
both modes. Three EQUAL cases of pass 730's verifier (A a03, R pc7,
X m01) differ from the control in the order of their typespec copies
only: the dumps are equal as sorted lines, and the order there follows
the binary's memory layout (the OFFDIFF cells above).
