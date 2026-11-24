# v11u527repro: adversarial verification of pass 527 (verifier v11u527)

Base c9d570ba6 (v1.88 matrix, passes 494 to 526 landed) with /tmp/r11u527.patch
applied.  Direction in every diff: golden = Surelog v1.88, ours = slang-uhdm.
Every number below is against the control rows of c9d570ba6 (pristine binary
built at the base).

## Verdict: ACCEPT-WITH-FIX

The implementer's numbers reproduce cell for cell: the 31 tests/probe cases
(pristine EQUAL 4, NOT_EQUAL 27; patched EQUAL 31), the 19 kept cases (TM/XF 9
of 12 EQUAL, CU c08/c12, UE u03 NOT_EQUAL, CU c16 and UP p12 STRICT_NOTEQUAL),
sv-tests fx68k and hdlconvertor_std2017_p489 DIFFERENT -> EQUAL, scr1 and
rggen still DIFFERENT.  Three fixes:

| fix | switch | what broke | the fix |
|---|---|---|---|
| prior-error abstain | R11V527_PRIERR_OFF (uhdm_main.cpp) | § ansiContPortPrevUnpacked527 turned designs slang REJECTS into accepted ones (exit 3 -> database written): `input logic [7:0] a, b [3:0]` bound to a scalar `.b(z)` ("value of type 'logic[7:0]' cannot be assigned to type 'logic[7:0]$[3:0]'"), `a [1:0], b` bound to an unpacked actual, `assign y = b` with b unpacked, an interface port list (CA a03, a13, a14, a17, a18, a23).  The trial elaboration only guarded the other direction. | the design as written is compiled first; with any error every declarator keeps its own dimensions and slang's rejection stands (one extra elaboration, only when the law would fire) |
| typedef abstain | R11V527_UBTYPEDEF_OFF (UhdmExporter.cpp post-pass) | § unitParamBoundElab527 stamped a ref_typespec on the bound of a typedef'd type (`typedef logic [15:Z] t_t; t_t v;`, two instances): golden carries none, and the shared typespec took the first instance's name (UB b11 dump diff 43 -> 50 lines) | the post-pass abstains when the variable's typespec is named (a typedef) |
| syntax key | R11V527_UBSYNTAX_OFF (TypeEmit.cpp records, UhdmExporter.cpp reads; state unitBoundElabSyn527 in LawState.h) | the implementer's admitted weakness: the post-pass read the bound's text from the physical source line, which a macro earlier on the line shifts (UB b05 `` logic [`XL-1:Z] v ``, sv-tests scr1 scr1_pipe_csr.sv:162) | makeTypespec records, per elaborated bound span, the `$unit` parameter that slang's own `Lookup::unqualified` from the declaration resolves a bare-name bound to (keyed by span: a later law rebuilds the range on a macro line); the post-pass reads that record.  Imports, enum members, genvars, module and generate parameters of the same name resolve elsewhere and are never recorded. b05 converts; scr1's csr_mtvec_base bound now matches golden |

## Attack grid (78 cases, `cases/` here and tests/probe/v11u527repro/cases)

Pristine c9d570ba6 / verified binary; EQUAL = uhdm-cmp and uhdm-strictcmp equal.

| grid | law | cases | pristine -> verified |
|---|---|---|---|
| CA continuation ports | § ansiContPortPrevUnpacked527 | 33: head with dims (a01), first port only (a02), non-ANSI (a04), function/task ports (a05), int (a06), C-style `[2]` (a07), implicit packed (a08), wire head (a09), real (a10), typedef (a11), body bit-select `b[0]` (a12), instance actuals (a13, a14, a17, a31), direction change (a15), `var` (a16), nested module (a18), program (a19), explicit port before (a20), interface port before (a21), `$bits(b)` (a22), `assign y = b` (a23), chain of four (a24), struct (a25), inout tri (a26), ref (a27), default value (a28), `$size(b)` generate (a29), unrelated width warning (a30), macro dimension (a32), type parameter (a33) | 9 NOT_EQUAL -> EQUAL; 4 EQUAL -> EQUAL; 9 rejected -> rejected (after R11V527_PRIERR; 6 of them accepted on the implementer's binary); 11 residues: 10 NOT_EQUAL -> NOT_EQUAL or STRICT_NOTEQUAL, a05 (function ports, not reached by the law) STRICT_NOTEQUAL endcol on both |
| UB elaborated `$unit` bound | § unitParamBoundElab527 | 17: wildcard / explicit import of a same-named package parameter (b01, b02), enum member (b03, b12), typed `logic [7:0] Z` (b04), macro-shifted (b05), both bounds (b06), generate scope with a shadowing localparam (b07), tabs (b08), instance parameter of the same name (b09), two instances (b10), typedef (b11), port nets (b13), genvar of the same name (b14), same-valued localparam (b15), unpacked bound (b16), struct member (b17) | 6 NOT_EQUAL -> EQUAL; 4 EQUAL -> EQUAL; 7 NOT_EQUAL -> NOT_EQUAL (b07, b13 closer; b11 back to pristine bytes after R11V527_UBTYPEDEF) |
| UP `$unit` param in a port actual | § unitParamConnClone527 | 12: select `K[1]` (q01), replication (q02), Rhs an operation (q03), typed `logic [3:0]` (q04), interface instance (q05), instance array (q06), generate loop (q07), string (q08, slang rejects), ternary (q09), hex (q10), declared after the module (q11), nested child (q12) | 4 NOT_EQUAL -> EQUAL; 1 EQUAL -> EQUAL; 6 NOT_EQUAL -> NOT_EQUAL, bytes as pristine (the law does not fire); q08 rejected both |
| TA `--top top` | § unrefIfacePortedDefListed527 | 14: generic `interface p` (t01), mixed ports (t02), interface array port (t03), parameters and generate (t04), a child reading `p.v` (t05), always body (t06), interface with an interface port (t07), top owning an interface (t08), two unreferenced (t09), modport task import (t10), parameterised interface (t11), inner interface and child (t12), unreferenced plain module beside (t13), unpacked ports too (t14) | 9 NOT_EQUAL -> EQUAL; 1 EQUAL -> EQUAL; 4 NOT_EQUAL -> NOT_EQUAL (t03 76 -> 43 dump lines, t12 106 -> 23; t05, t10 abstain-invalid, pristine bytes) |
| XF two root files | § unitXFileBoundResolves527 | 2: the reading file first (y01), typed bound + init (y02) | 2 NOT_EQUAL -> EQUAL |

Runner (scratch): golden = `surelog -parse -nobuiltin -nocache -sv [-I<case>] [--top-module top] <srcs> -mt 0 -mp 0`;
ours = `slang-uhdm <srcs> [-I<case>] --single-unit --nobuiltin [--top top]`; uhdm-cmp, then uhdm-strictcmp `--max 0`.
Probe-stage shaped cases (one dut.sv, no --top) that read EQUAL moved to
tests/probe/v11u527repro/cases (CA 13, UB 10, UP 5: 28, each with a LAW file);
the --top grid TA, the two-file grid XF, the rejected and the residue cases stay here.

No pristine-right, verified-wrong cell in the 126 cells (78 attack + the implementer's 48).

## Residues (wrong on both binaries), ranked by reach

1. sv-tests generated/scr1/scr1: the first difference moved from scr1_pipe_csr.sv:162 (now golden's ref_typespec) to the generate choice at scr1_pipe_csr.sv:694 — golden elaborates `mtvec_base_rw`, ours `mtvec_base_ro_rw`.
2. sv-tests generated/rggen/rggen: unchanged (the abstain-invalid shape, TA t05, t10).
3. CA a09, a26, CU c16: a `wire`/`tri` head's array_typespec starts at the net type in golden, at the name in ours (col).
4. CA a29: golden keeps `$size(b)` unfolded in the definition view; both elaborate branch `h` (the rewrite picks golden's branch; pristine picked `g`).
5. CA a08: golden marks the implicit `signed` continuation vpiSigned (4 lines).
6. CA a10, a11, a25, a33 (real, typedef, struct, type-parameter heads) and a20, a28: the law abstains, pristine bytes; golden applies Surelog's rule to these heads too.
7. UB b03, b12 (an enum member named like the `$unit` parameter), b16 (unpacked bound), b17 (struct member), b13 (port nets, closer): no ref_typespec rule here.
8. UP q01, q03-q07: the `$unit` read in a select, an operation Rhs, a typed parameter, an interface instance, an instance array, a generate loop.

## Switch-off identity (verified binary, same work-directory paths)

| set | R11U527_OFF=1 = pristine | each switch alone on single-law cases |
|---|---|---|
| 126 grid cases | 126 of 126 | 72 of 72 (the one two-law case, TA t14, reads pristine with R11U527_UNREFIFACEDEF_OFF alone) |
| 20 random probe cases (seed 5279) | 20 of 20 (also every switch, R11V527_OFF and the full pass on: none fire) | — |
| 20 random uhdm2rtlil names, both modes (32 databases) | 32 of 32 (same) | — |

## Gate on the verified binary (against the c9d570ba6 control rows)

| stage | rows | moved | direction |
|---|---|---|---|
| probe (main tree's 34720) | 34720 | 36 | all toward: 29 NOT_EQUAL -> EQUAL, 3 STRICT_NOTEQUAL -> EQUAL, 2 NOT_EQUAL -> STRICT_NOTEQUAL (v11u433repro VU vu08, vu15) = the implementer's 34; plus r11u182verify/cases/G g01, g04 STRICT_NOTEQUAL col 9 -> 3 objects |
| new probe cases (r11u527repro, v11u527repro) | 59 | — | EQUAL 59 of 59 (pristine c9d570ba6: EQUAL 13, NOT_EQUAL 46) |
| uhdm2rtlil, both modes | 3066 | 2 | genfor_unit_param_bound default and testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL (toward) |
| Surelog suite minus the fenced tests, both modes | 1758 | 0 | — |
| sv-tests | 2346 | 2 (+1 load) | fx68k, hdlconvertor_std2017_p489 DIFFERENT -> EQUAL; generated/rsd SURELOG_CRASH -> TIMEOUT on the Surelog side under load; run alone it reads SURELOG_CRASH, as the control; SLANG_ONLY 18, BOTH_REJECT 302, SURELOG_ONLY 76 rows unchanged |
| downstream (uhdm2rtlil plugin) | 1533 | 0 | — |
