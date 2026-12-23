# v11u521: verification of pass 521 (five faces of the call-evaluation stamp)

Base 020eec0c1 (v1.88 matrix, passes 494-522) for every measurement below. The implementer's patch was
applied at 182147173, its grid reproduced there, then re-applied cleanly at 020eec0c1 (no conflict;
pass 522 does not touch src/TaskFuncEmit.cpp). Delivered patch /tmp/r11u521.verified.patch =
`git diff 020eec0c1` of this tree. Pristine = the master's pris_020eec0c1.bin; control rows = the
master's sweep at 020eec0c1. Verdict = uhdm-cmp, then uhdm-strictcmp; golden = Surelog v1.88 with the
check_probe.py arguments. Direction in every diff: golden first, ours second.

## Verdict: ACCEPT-WITH-FIX

Every implementer number reproduces: grid 36 gate cases (25 NOT_EQUAL -> EQUAL, 8 EQUAL both, r06 v09
v11 at their claimed STRICT status), 14 residues NOT_EQUAL both; uhdm2rtlil asym_ram_sdp_read_wider,
asym_ram_sdp_write_wider, recursive_function_const_depth d/t, Surelog BlockingAssignRewrite d/t,
FuncCase d/t, Scoreboard d, SimpleUVM d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal). No cell went
pristine-EQUAL -> patched-not-EQUAL on the grid, the attack grid or any gate stage. Two objects went
pristine-right -> patched-wrong on pristine-wrong cells (RECBUDGET, DEFPARAM), fixed; one law boundary
extended (DEPTH); the MiniAmiq/SeqDriver residue taken (IMPCLONE).

## Verifier fixes (src/TaskFuncEmit.cpp, each `lawFixOn(521, ...)`: R11U521_OFF and R11V521_OFF drop them)

1. **R11V521_RECBUDGET_OFF** (§ evalFuncRecurse521). The replay's step budget (200000) is design-wide
   and never reset. A recursion now spends it: q03 (`fib(24)` then `g(1)`) lost `g`'s `t = 5` stamp,
   which the pristine binary writes. A re-entry's steps now count against a budget of their own, reset
   at every root call; depth-0 steps keep the design-wide budget, so a design without recursion is
   byte-identical.
2. **R11V521_DEPTH_OFF** (§ evalFuncRecurse521). Surelog has no recursion limit; the replay's 64 is
   raised to 1024 (the step budget bounds the time): q04 (depth 100), q08 (70), q09 (1001) now stamp
   their base case (their next head: the elaborated fold's INT vs UINT, the implementer's r04 residue).
3. **R11V521_DEFPARAM_OFF** (§ paramActInstVal521). Under `defparam u.P = 5` Surelog runs the call
   with P's DEFINITION value (p01: golden stamps the P = 1 arm's `t = 8`); the law stamped the
   instance arm's `t = 7`, an object the pristine binary leaves bare. A call whose actuals read, directly
   or through the body's other parameters, a defparam'd parameter abstains (p01, p19: pristine bytes);
   a defparam on another parameter keeps the law (p18 EQUAL, p17 a defparam on the parent EQUAL).
4. **R11V521_IMPCLONE_OFF** (§ evalFuncLocalLitTs497, the 497 include-copy guard R11V497_INCLDEF_OFF).
   A package that wildcard-imports the run's package holds Surelog's clone of the imported function, and
   the clone carries the stamp in both its definition-view and elaborated listings, with the clone's full
   name (`q::f`) on the ref_typespec (k09 k10 k11 k13). Only a run rooted in a package subroutine's
   return (Trig497::takeReturns, the package and out-of-block class method returns) stamps clones: a
   module continuous assignment's run leaves the clone bare (k12, pristine bytes). The imported package's
   own definition-view listing stays bare. Surelog MiniAmiq d/t, SeqDriver d/t -> CMP_EQUAL.

## Attack grid (tests/probe/v11u521repro: 36 gate cases with LAW files; tools/probe/v11u521repro: 25 residues)

| law | cells | pristine | verified |
|---|---|---|---|
| PA | p02 p03 p04 p06 p08 p12 p16 p17 p18 (nested override, reversed instances, bare override, range, package actual, two actuals, port range, defparam on parent, defparam on another parameter) | NOT_EQUAL | EQUAL |
| PA | p01 p19 (defparam on the read parameter) | NOT_EQUAL | NOT_EQUAL, pristine bytes (DEFPARAM) |
| PA | p05 p15 (generate for / if header under override) | NOT_EQUAL | NOT_EQUAL: the elaborated function copy (implementer's a13) |
| PA | p07 (interface), p09 (`f(R) + 1`), p11 (parameter chain), p13 (typed), p14 (cont_assign root), p10 (generate block) | NOT_EQUAL | NOT_EQUAL: stamp right or abstained; next head another object |
| V | w01 w02 w06 w08 (packed 2-D, package function, shadowing a module variable, int array) | NOT_EQUAL | EQUAL |
| V | w04 (inout formal), w07 (module variable target) | EQUAL | EQUAL |
| V | w03 (compound `|=`), w05 (return-variable select) | NOT_EQUAL | NOT_EQUAL (abstain; golden stamps) |
| R | q05 q06 (override into a recursive parameter fold, non-constant actual) | NOT_EQUAL | EQUAL |
| R | q01 q13 (mutual recursion, two and three functions) | NOT_EQUAL | STRICT_NOTEQUAL file (the elaborated fold constant, implementer's r06) |
| R | q02 (non-terminating recursion, 0.03 s), q11 (depth 1000, nested body) | EQUAL | EQUAL |
| R | q03 q12 (fib 24 / fib 30, 3.4 s / 1.2 s), q04 q08 q09 q10 (depth 100, 70, 1001, 2000), q07 (package recursion) | NOT_EQUAL | NOT_EQUAL (fold value / body-literal residues) |
| C | k01 k02 k06 k08 (static, virtual, derived class, member actual) | NOT_EQUAL | EQUAL |
| C | k07 (two classes) | NOT_EQUAL | STRICT_NOTEQUAL type |
| C | k03 (module class), k14 (importer's own function) | EQUAL | EQUAL |
| C | k09 k10 k11 k13 (import clones) | NOT_EQUAL | EQUAL (IMPCLONE) |
| C | k04 (parameterized class), k05 (literal actual), k12 (module run) | NOT_EQUAL | NOT_EQUAL |
| F | e01 e04 e05 e07 (package typedef, enum on the left, item lists, cast condition) | NOT_EQUAL | EQUAL |
| F | e02 (overridden case-item parameter), e03 (case arms assign), e06 (operation item) | NOT_EQUAL | NOT_EQUAL |

Run time: every attack case under 0.1 s except q03 (3.4 s) and q12 (1.2 s); no hang, no crash.
Scoreboard 4.3 s pristine, 4.3 s verified; SimpleUVM 4.9 s, 4.5 s (default mode).

## Gate stages (verified binary at 020eec0c1, against the control rows at 020eec0c1)

- Probe, 34485 cases: 8 NOT_EQUAL -> EQUAL (r10uvm60repro/b5_negctl, r10v180repro/v180_a_share,
  r11u457repro IC/ic07 KC/kc23 KC/kc24, v11u457repro VC/vc10 VK/vk08 VK/vk12), 0 away; the 36 r11u521
  cases EQUAL or their STRICT status (r06 file, v09 v11 type). The 36 v11u521 cases (check_probe.py --filter v11u521repro): EQUAL 33, STRICT_NOTEQUAL 3
  (k07 type, q01 q13 file).
- uhdm2rtlil, both modes, 3066 rows: 6 CMP_NOTEQUAL -> CMP_EQUAL (asym_ram_sdp_read_wider d/t,
  asym_ram_sdp_write_wider d/t, recursive_function_const_depth d/t), 0 away.
- Surelog suite minus the fenced tests, both modes: 11 CMP_NOTEQUAL -> CMP_EQUAL (BlockingAssignRewrite
  d/t, FuncCase d/t, MiniAmiq d/t, Scoreboard d, SeqDriver d/t, SimpleUVM d/t), 0 away.
- sv-tests, 2346 rows: 0 changes.
- Downstream (uhdm2rtlil synthesis), 1533 rows: 0 changes.

## Switch-off identity

- R11U521_OFF=1: byte-identical to the pristine binary on all 147 grid cases (implementer's 50, the
  61 attack cases, the 36 moved cases), 20 random probe cases and 20 random uhdm2rtlil tests (40 rows).
- Each law switch alone (PARAMACT, VARSELLHS, RECURSE, OOBRET, ENUMCOND) returns its family's cases to
  the pristine bytes (36, 20, 19, 19, 14 of 36, 20, 19, 19, 14).
- R11V521_OFF=1: byte-identical to the implementer's patch on all 105 grid cases at 182147173.
- The final binary (verifier switches gated by `lawFixOn`) is byte-identical to the binary the gate
  stages ran (`fixOn`) on all 147 grid cases: the change only adds R11U521_OFF to the verifier switches.

## Residues (first differing object, golden vs ours)

- p01 p19: golden runs a defparam'd parameter's call with the definition value (stamp `t = 8`); ours
  abstains.
- p05 p15 (and r11u521 a13): the generate header's call stamps an elaborated copy of the function.
- q03 q12: Surelog's fib unrolling (millions of elaborated fold objects); q04 q07 q08 q10: the
  elaborated fold constant INT vs UINT (r04); q09: the cont_assign Rhs is the body literal (f04).
- w03 (compound) and w05 (return-variable select): golden stamps, the law abstains.
- k04 (parameterized class), k05 (literal actual), e02 e03 e06: unchanged heads.
