# v11u507: verification of r11u507 (§ tfItemInitLhsImportCopy507)

Verdict: **ACCEPT**. Nothing broke, so the verifier added no fix.

Base 71b211f37. Patch /tmp/r11u507.patch applied clean. Pristine binary /tmp/pris_71b211f37.bin
(md5 61eac4d3); patched binary built in this worktree (md5 8981ce6b). The strict comparator is
this worktree's build/uhdm-strictcmp. Golden = Surelog v1.88, through the golden cache.

## Headline numbers reproduced

| claim | measured here |
|---|---|
| sv-tests uvm-examples: 17 STRICT_NOTEQUAL depth(1) -> EQUAL | 35 uvm-examples rows: 17 STRICT_NOTEQUAL -> EQUAL, the same 17 rows as in the census; 18 unchanged (apb_protocol_monitor EQUAL, 11 BOTH_REJECT, 4 SLANG_ONLY, 1 SURELOG_ONLY, 1 TIMEOUT). All 35 rows on the patched binary have their v1.87 status (results/golden_svtests.csv) |
| probe: 4 STRICT -> EQUAL (t02_oob_parenless_init, vt04, vt16, vt17), the rest unchanged | 2843 probe cases whose source has `import` and (`function` or `task`): exactly those 4 move STRICT_NOTEQUAL -> EQUAL (each is back at its v1.87 EQUAL). The other 2839 have the same status and detail on both binaries. 0 moved away |
| Surelog suite unchanged | 32 tests x 2 modes = 64 rows (13 picked for uvm/task/func/pkg/import in the name, 14 random, plus MiniAmiq, SeqDriver, SimpleUVM, Scoreboard and BuildUVMPkg): 0 status, strict or detail changes |
| uhdm2rtlil unchanged | 30 tests x 2 modes = 60 rows (15 with func/task/pkg in the name, 15 random): 0 changes |
| both switches byte-identical | see the switch-off check below |

The fenced names were read from the canaudit.sh `FENCED=` line by a script that never prints
them. They were removed from every row list by word boundary before the harness opened any
file.

## Switch-off identity

For each input, the pristine binary was run once, then the patched binary with `R11U507_OFF=1`,
then with `R11U507_TFINITLHS_OFF=1`. Every run used the same output path, deleted first. The
uhdm-dump md5 of each switched run was compared with the pristine run's.

- 88 probe cases (the implementer's 20, this pass's 48 attack cases, and 20 random cases from
  the import set): 176 of 176 cells identical.
- 2 uvm-examples rows (uvm_ac_config_db, uvm_vif_config_db): 4 of 4 cells identical.

## Attack grid (tools/probe/v11u507repro/gen.py; pristine -> patched)

The axes are import chains, mixed imports, many importers, local kinds, subroutine shapes and
class controls.

| group | cases | pristine -> patched |
|---|---|---|
| A, import chains and mixes | a01 chain p<-q<-r; a02 chain with `export p::*`; a03 three-deep export chain; a04 a chain where q has its own initialised function; a07 p imported into q, r and a module that calls f; a10 two home packages imported into one package; a11 a module importing through `export p::f` | 7 STRICT depth(1) -> EQUAL |
| A residues | a05 `import p::f; import p::*`; a06 the same in the other order; a08 interface and program import; a09 q calls f; a12 an explicit chain `import p::f; export p::f` -> `import q::*; export q::f` -> `import r::f` | 5 NOT_EQUAL -> NOT_EQUAL (pre-existing, see Residues) |
| K, local kinds (package `function automatic` with an `input` body port, importer q) | scalar from a formal; string; packed struct; unpacked struct; class handle `= null`; three locals in one declaration (`int x = 1, y = 2, z;`); a local read by another; static and automatic mixed; logic vector; enum; real; uninitialised and initialised locals mixed; static function; byte and bit; an initialiser that calls a function | 16 STRICT depth(1) -> EQUAL |
| K control | k06 class handle `= new` (§ 66, not collected) | EQUAL -> EQUAL |
| K residues | k13 `int d[] = '{1, 2}`, k14 `int qq[$] = {1}` | NOT_EQUAL -> NOT_EQUAL (closer: dump 685 -> 819 lines, golden 843; 665 -> 801, golden 821) |
| T, subroutine shapes | task with input and output ports; function with an output port; task whose body is only the initialised local (empty-body face); paren-less function with no port; inout port; body is a written begin; body is a for loop | 7 STRICT depth(1) -> EQUAL |
| T controls | t06 function with a port list `f(int a)`; t07 task with no body port | EQUAL -> EQUAL (abstain) |
| C, classes | c04 subclass in q overriding the method, with r importing q; c05 parameterized class out-of-class method; c06 out-of-class method through an export chain; c07 several locals and a string in an out-of-class method; c09 out-of-class method imported into a package and a module | 5 STRICT depth(1) -> EQUAL |
| C controls | c01 in-class method with a body port; c02 extern method with a port list; c03 extern task with no body port; c08 module import only | EQUAL -> EQUAL (abstain) |

Totals over the 48 cases: wrong -> right 34, right -> right 7, wrong -> wrong 7, right -> wrong
**0**. The 41 cases that are EQUAL on the patched binary are in
tests/probe/v11u507repro/cases with LAW files. The 7 residues stay in
tools/probe/v11u507repro/cases.

## Residues, ranked (all NOT_EQUAL on both binaries)

1. **a05, a06** (`import p::f` and `import p::*` in the same package). Ours lists `q::f` twice
   in q's vpiTaskFunc, once per import, where golden lists it once. Golden's single copy has
   the Lhs copy parented at the assignment. The duplicate is pre-existing. The law then makes
   a copy in each of ours (dump 1055 -> 1129 lines; golden 805). The duplicate listing is the
   head; with it fixed, this law's copy is the right one.
2. **k13, k14** (array or queue local with an initialiser, in the importer). The Lhs copy now
   matches golden. The remaining head is pre-existing: golden's pattern operands of the Rhs
   carry a vpiParent `operation` that ours leaves out, plus the typespec order at the tail of
   the dump. This is the implementer's s13/s21/s22 face.
3. **a12** (explicit export chain): ours is missing the vpiParent and ref_typespec of `p::f`'s
   return variable in the explicit-import copies (dump 611 lines against golden 1127). The
   law does not touch this case: both binaries write identical bytes.
4. **a08** (interface and program import): golden names the program's copy `work@pg.f`; ours
   names it `p::f`. Pre-existing.
5. **a09** (q calls f in its own function): the vpiParent of the call argument is missing and a
   ref_typespec on the constant is extra. Pre-existing.
