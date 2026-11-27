# v11u549repro — verifier of pass 549 (fill literals in cont-assign functions, subroutine-local implicit nets)

Verifier pass 549 of r11u549repro. Direction in every note: LHS / golden = Surelog, RHS = ours.

## Verdict

ACCEPT-WITH-FIX. Base: 04310a0c7 (pass 548 landed; the attack grid and the reproduction were first run at 9fe8049a6, and the grid and the switch-off check were rerun at 04310a0c7 with the same verdict in every cell).

- One break, fixed: § fillSelLhsKeepsUnsized549 treated a CONCATENATION Lhs as a select.
  `{b, c} = '1` takes ExprEval's whole arm, and golden's literal is sized (vpiSize 8 in A a04 and
  a25, 5 in a26, where the concatenation holds a part-select). The patch wrote `'1`/-1 there, so
  the first differing object (the Rhs constant) also differed in size, a field pristine had matched.
  The fix is § fillConcatLhsSized549v (`fixOn(549, "R11V549_CONCATLHS_OFF")`, src/ExprEmit.cpp): only
  a bit, part or member select keeps the raw literal. With the fix, a04, a25 and a26 are byte
  identical to pristine. They stay NOT_EQUAL: golden's constant has a vpiDecompile that names an
  unrelated string (`work@dut.f`, `BIN:00000001`) and no value, which reads as a dangling string in
  Surelog's select-free size rewrite and is not reproduced.
- Every citation checked: UHDM templates/ExprEval.cpp:7849-7874 (the size -1 rewrite,
  `size = ExprEval::size(lhsexp)`), :8085-8135 (the case/if_else/if_stmt arms; `evalStmt` returns
  at once while `invalidValue` is set, :8079-8081), :8155-8165 (the assignment arm);
  Surelog src/DesignCompile/UhdmWriter.cpp:3475-3479 (`uhdmfunction` arm, Variables(), ref_var
  skipped; the `uhdmtask` arm starts at :3518) and :4066-4085 (the module-level logic_net mint).
- Reproduced at 9fe8049a6: the implementer's grid, cell for cell (19 cells), the 14 cases (8 EQUAL,
  6 STRICT_NOTEQUAL on the worktree's check_probe), and the 8 movers (four uhdm2rtlil tests, d/t,
  CMP_NOTEQUAL -> STRICT_NOTEQUAL with the claimed details).

## Switch-off identity

`R11U549_OFF=1` against the pristine binary 9fe8049a6, md5 of the database:
the 60 grid cases + 20 random probe cases: 80 of 80 identical; 25 uhdm2rtlil tests (20 random + the
5 targets) both modes: 50 of 50 identical. Each single switch (FILLSELLHS, FILLCONDARM, SUBLOCALNET,
CONCATLHS) moves only a subset of the cells the whole pass moves (26, 25, 25, 41 of 80 differ from
pristine; the fully-on binary differs on 38; CONCATLHS_OFF = those 38 plus a04, a25, a26).

## Attack grid (cmp/strict, pristine 9fe8049a6 -> verified binary)

A = fill literals (§ fillSelLhsKeepsUnsized549, § fillCondArmUnreached549), B = function-local
implicit net (§ subLocalRefVarImplicitNet549, an interface `types` with `hdr_t`, `child` taking it
as a port, `typedef t.hdr_t hdr_t;`).

| case | shape | pristine | verified |
|---|---|---|---|
| A/a01 | `if (P == 1) b = '1; else b = '0;` first statement, module parameter P | NE/NE | EQ/EQ |
| A/a02 | `case (2'b01)` constant selector, first statement | NE/NE | EQ/EQ |
| A/a03 | `if (1) b = '1;` (golden sized: § 516 fills the reached arm) | EQ/EQ | EQ/EQ |
| A/a04 | `{b, c} = '1` concatenation Lhs | NE/NE | NE/NE (break fixed; = pristine) |
| A/a05 | unpacked array element `m[0] = '1` | NE/NE | EQ/EQ |
| A/a06 | whole `b = '1` AFTER a runtime if | NE/NE | NE/NE (residue R1) |
| A/a07 | `b = 'x; b[3:0] = 'z;` | NE/NE | NE/NE (residue R2) |
| A/a08 | call under `~` on the cont assign (unsized arm, control) | EQ/EQ | EQ/EQ |
| A/a09 | call from always_comb (control) | EQ/EQ | EQ/EQ |
| A/a10 | select Lhs in a function evaluated for a localparam | NE/NE | NE/NE (= pristine; residue R3) |
| A/a11 | nested if: parameter outer, runtime inner | NE/NE | EQ/EQ |
| A/a12 | struct: `r = '1; r.hi = '0;` | NE/NE | NE/NE (moved toward: the `'0` now raw) |
| A/a13 | for loop, `b[j] = '1` | NE/NE | EQ/EQ |
| A/a14 | static function, fill in the else arm of a runtime if | NE/NE | EQ/EQ |
| A/a15 | unique case arms beside a second whole-fill function | NE/NE | EQ/EQ |
| A/a16 | whole `'1` then `b[0] = '0` | NE/NE | EQ/EQ |
| A/a17 | nested call `g(f(o))`, select Lhs in both | NE/NE | EQ/EQ |
| A/a18 | return variable `f = '0; f[i] = '1;` | NE/NE | NE/NE (moved toward; residue R4) |
| A/a19 | case arms in an interface function | NE/NE | NE/NE (head is the interface port typespec, unrelated) |
| A/a20 | `b = 8'd5; if (b == 8'd5) b = '1;` (golden sized) | EQ/EQ | EQ/EQ |
| A/a21 | whole-fill function first called inside an always_comb if arm (counter scope) | EQ/EQ | EQ/EQ |
| A/a22 | whole-fill function called inside another function's if arm (counter scope) | EQ/EQ | EQ/EQ |
| A/a23 | function in a generate-if block, whole fill + if arm | NE/NE | EQ/EQ |
| A/a24 | whole `b = '1` in a runtime while body | NE/NE | NE/NE (residue R1) |
| A/a25 | `{b, c} = '0`, widths 3 + 5 | NE/NE | NE/NE (= pristine after the fix) |
| A/a26 | `{c, b[3:0]} = '1` | NE/NE | NE/NE (= pristine after the fix) |
| B/b01 | return variable of an `hdr_t` function written by name | NE/NE | NE/NE (= pristine; golden binds the cloned Return) |
| B/b02 | local with an initializer | EQ/NE | EQ/NE (= pristine bytes) |
| B/b03 | two functions with a local `h` each | NE/NE | NE/NE (moved past; head is a ref_typespec of `d`) |
| B/b04 | local read before it is written | NE/NE | EQ/NE fullname |
| B/b05 | static function | NE/NE | EQ/NE fullname |
| B/b06 | function local copied into a begin-block local | NE/NE | NE/NE (head is the block local `g`, § 481's g02 residue) |
| B/b07 | task local, task from initial and always_comb | NE/NE | EQ/NE fullname |
| B/b08 | local named like a module localparam | EQ/NE | EQ/NE (= pristine bytes) |
| B/b09 | function from always_ff | NE/NE | EQ/NE fullname |
| B/b10 | local written by member selects only | EQ/NE | EQ/NE (= pristine bytes) |
| B/b11 | the same local in a function of an INTERFACE that has the port | NE/NE | NE/NE (= pristine; residue R5) |
| B/b12 | two instances of child | NE/NE | EQ/NE fullname |
| B/b13 | plain struct typedef local (control) | EQ/EQ | EQ/EQ |
| B/b14 | local in a for loop and an if condition | NE/NE | EQ/NE fullname |
| B/b15 | module net of the same name declared after the function | NE/NE | NE/NE (= pristine; § 481's same-name abstain) |

No cell is pristine-right and verified-wrong. The fullname residue of every B STRICT_NOTEQUAL cell
is the implementer's (the interface-typedef struct_typespec's parent).

Cases: the 26 cells that read EQUAL or STRICT_NOTEQUAL are in tests/probe/v11u549repro/cases
(17 EQUAL, 9 STRICT_NOTEQUAL on the worktree's check_probe, each with a LAW file); the 15 others stay
here under cases/ with LAW files.

## Residues, ranked

- R1 (a06, a24): a whole fill AFTER a statement that stops the run (a runtime if, a runtime while
  condition) is raw in golden; ours sizes it, pristine too. evalStmt returns while invalidValue is
  set (ExprEval.cpp:8079-8081), so any statement after an unreducible condition is unreached. A
  model would need § 516's run model on the cont-assign arm.
- R2 (a07): `b = 'x` sized to `XXXXXXXX` by the cont-assign arm; golden keeps `'X`/-1 (the
  untyped arm, as § 516 and § pkgFuncFillSizedInElab already note). Pristine the same.
- R3 (a10): the localparam fold's value (golden 15 at the param_assign) differs; pristine the same.
- R4 (a18): the return variable `f = '0` is sized `00000000` with a typespec where golden has none.
- R5 (b11): golden mints the logic_net `h` in the interface_inst `work@top.w`; ours mints none.
- concat (a04, a25, a26): golden's Rhs constant has a dangling vpiDecompile and no value.

## Gate (verified binary at 04310a0c7 (pass 548 landed; the attack grid and the reproduction were first run at 9fe8049a6, and the grid and the switch-off check were rerun at 04310a0c7 with the same verdict in every cell), against the control rows of that base)

Verified binary: 04310a0c7 + this patch. Control: the master's sweep of 04310a0c7 (fenced rows dropped
from both sides).

| stage | rows | moved |
|---|---|---|
| probe (worktree tests/probe) | 36674 | 0 of the 36634 control rows; 40 new (r11u549 14: 8 EQUAL, 6 STRICT_NOTEQUAL; v11u549 26: 17 EQUAL, 9 STRICT_NOTEQUAL) |
| uhdm2rtlil, whole corpus, both modes | 3066 | 8, the claimed ones: func_formal_struct_field_select_rmw, func_local_dyn_indexed_partsel_write, func_local_packed2d_outer_partselect, func_zero_arg_reads_signal, d/t, CMP_NOTEQUAL -> STRICT_NOTEQUAL (fullname(4), type(1), type(1), fullname(5)) |
| Surelog suite minus the fenced tests, both modes | 1758 | 0 |
| sv-tests, all | 2346 | 0 against the control sweep's matrix |
| downstream | 1533 | 0 away; 1 toward: iface_port_typedef_func_local_member EQUIVALENT -> IDENTICAL (side effect; its database row stays CMP_NOTEQUAL) |

sv-tests against results/golden_svtests.csv (not against the control sweep) shows 3 changes:
generated/scr1/scr1.sv EQUAL -> DIFFERENT, generated/rggen/rggen.sv SLANG_ONLY -> DIFFERENT,
hdlconvertor_std2017_p751 BOTH_REJECT -> SURELOG_ONLY. The control sweep of 04310a0c7 shows all three
too, and the pristine 04310a0c7 binary writes a scr1 database byte-identical to the verified one
(the first difference is a param_assign constant `32'hFFFF0000`). They come from the base, not
from this pass.
