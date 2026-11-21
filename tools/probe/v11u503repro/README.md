# v11u503 — verification of pass 503 (§ xorReduces503, § litOwnSign503, § xzLitWidens503)

Base b9b80e80e, implementer patch /tmp/r11u503.patch (applies clean, no results/*.csv edit), control
/tmp/int501. Pristine binary /tmp/pris_b9b80e80e.bin; the patch built here (`impl`, md5 14582650…)
writes the same bytes as the implementer's final3 on all 216 attack cases. Verified binary `v1`
(md5 e8ede518…) = patch + the three verifier fixes below.

## Verdict: ACCEPT-WITH-FIX

The patch broke 20 attack cells (pristine EQUAL, patched NOT_EQUAL). All of them are XOR shapes
that the fence does not cover. With the fix: 0 breaks, and every implementer number is unchanged.

## Fixes (all in the § xorReduces503 / § xzLitWidens503 sites, `fixOn(503, ...)`)

1. R11V503_XORLEAVES_OFF (xorFence503, src/ExprEmit.cpp). reduceExpr reduces the operands of `^`
   first. When an operand subtree holds an operator reduceExpr still has no case for
   (red72ReduceLeavesOp: `~^`, `===`, `!==`, `==?`, `!=?`, unary `+`), golden keeps the whole `^`.
   Breaks fixed: XA a12 `(8'd1 ~^ 8'd2) ^ 8'd3`, a62 `(8'd1 === 8'd2) ^ 1'b1`, XF p05 (the same in a
   child instance), p06 `(+8'd1) ^ 8'd3`.
2. R11V503_XORCALL_OFF (xorFence503). A call of a module-scope function (not a package function)
   whose argument reads a parameter keeps the `^`, unless that parameter is a plain unsized decimal
   (`A = 2`). That covers parameters written `8'd2`, `8'b10`, `8'h2`, `8'o2`, `'d2`, `'b10`,
   `8'd1 + 8'd1`, `32'd2`, and any overridden parameter. Golden keeps the operation for all of these
   and folds `A = 2` (XC k01, k03; XA a68) and package functions (XE n01-n08, XA a61, a65). Breaks
   fixed: XA a41, a64; XC k04-k07; XD m01-m03, m05-m11. The same shapes under `&`, `|` and `+`
   (a58, a59, k10, m12) are wrong on the base too, so they are residue.
3. R11V503_XZOVSIGN_OFF (the override half of § xzLitWidens503, src/ParamEmit.cpp). A `'s` override
   actual is zero-extended, not sign-extended, because its decompile reaches adjustSize without the
   `s` (the § litOwnSign503 override half). ZA d21 `.F(2'sbz1)` into `int F`: golden
   `32'b0…0z1`, patch `32'bz…z1` (base `2'bz1`), fixed NOT_EQUAL -> EQUAL.

## Reproduction (impl = the patch as delivered, v1 = verified; control /tmp/int501)

| corpus | rows | impl toward / away | v1 toward / away |
|---|---|---|---|
| probe: every case containing `^`, `'b`, `'sb`, `'x`, `'z` or `'0`, plus the census 256 (6777 in the control) | 6777 | 63 (50 EQUAL, 13 STRICT_NOTEQUAL) / 0 | 63 (the same 63) / 0 |
| r11u503repro cases | 38 | 38 EQUAL | 38 EQUAL |
| Surelog: census 3 + 40 random, both modes, fenced excluded | 86 | BinarySize d/t CMP_NOTEQUAL -> CMP_EQUAL / 0 | the same / 0 |
| uhdm2rtlil: census 38 + 40 random, both modes | 156 | unchanged | unchanged |
| sv-tests: generic/number, chapter-5/5.7, chapter-11/11.4, p733 | 105 | unchanged | unchanged |

## Attack grid (216 cases, generator gen_attack.py; P = pristine, I = impl, V = v1)

| group | axis | cases | P->I up / down | P->V up / down |
|---|---|---|---|---|
| XA | XOR with x/z, signed and mixed-width operands; chains `^ ~^ ^~`; function bodies, parameters, ranges, generate conditions, case items, port connections, genvars, packages, interfaces, 64/80 bits; each fenced shape with `&` and `\|` controls | 71 | 13 / 6 | 13 / 0 |
| XC, XD, XE | the call distinguisher: argument parameter type and literal base, module vs package function, child override | 31 | 4 / 14 | 4 / 0 |
| XF | the fix shapes at the generate-scope, parameter, child-instance and unary sites | 8 | 2 / 2 | 2 / 0 |
| SA | literals of every base and sign, sized and unsized, negative, 64-bit and wider; int, integer, byte, bit, logic signed, int unsigned; parameter, localparam, override, defparam, package, $unit, port default, cont_assign, function local, range | 42 | 5 / 0 | 5 / 0 |
| ZA | x/z literals in b/o/h/d and `'0 'x 'z`; target narrower, equal and wider (to 100 bits); bit/int vs logic/integer; `'s`; parameter, localparam, untyped, override, package, $unit, function local, return, concatenation, net declaration, generate scope, struct field, port default | 64 | 19 / 0 | 20 / 0 |
| total | | 216 | 43 / 20 (153 same) | 44 / 0 (172 same) |

On V, 133 cases are judge-equal: 121 EQUAL and 12 STRICT_NOTEQUAL. 44 of them are NOT_EQUAL on the
base. They are in tests/probe/v11u503repro/cases/ with LAW files. The 83 residue cases are in
tools/probe/v11u503repro/cases/.

## Residues (wrong on P and V, ranked by count; first differing object, golden first)

1. XOR not reached at other sites (6). a20, the port-connection actual `A ^ B`: golden UINT:3 size
   64, ours the operation. a23 genvar `i ^ 1`: size 64 vs 1. p04, parameter `g(A) ^ 8'd1`: golden
   UINT:2. a50, a52 and a54 cover parameter override, generate scope and interface.
2. Signed XOR (3). a05 `-8'sd3 ^ 8'sd1`: golden UINT:252. a06 int `A ^ B`: UINT:4294967292. a53
   `-6 ^ 3`. Ours keeps the operation on both binaries.
3. XOR with x/z (3). a01 `4'b10x1 ^ 4'b0001`: golden UINT:3. a04, a sized x/z parameter `P ^ 4'd1`:
   golden UINT:0, kept by the implementer's x/z-default fence. A `'x` default (a47) is kept by golden
   and is EQUAL.
4. The same operand shapes under `&`, `|` and `+` (13): a30, a31, a35-a38, a40, a44, a56-a59, a67,
   k10, m12. They are base residues. The kept-vs-folded rule for calls is the one fix 2 models.
5. x/z widening not modelled (28). These are signed `'s` x/z sign extension (c15, c16, c26, d14,
   d15, d28), octal, decimal and hex x/z (c01, c03, c04, c24, d22, d27), narrower targets (c10,
   d06, d23), 100 bits (c14), the untyped parameter (c20, d20), concatenation (c23, d07), the net
   declaration (d18), the generate scope (d35), the struct field (d36), the port default (d32), the
   package read (d24, d25), $unit (d29) and `P | 8'd0` (d33).
6. Literal sign (13): octal and `'s` (b06, b19, b20, b38), wide (b13), integer and byte (b14, b17),
   defparam (b31), package and $unit (b33-b35), port default (b36), range (b42).

## Switch-off identity (byte comparison of the .uhdm, same path lengths, old outputs deleted)

- R11U503_OFF=1 on v1 vs pristine: 290 of 290 identical. That covers the 54 r11u503 grid cells, the
  216 attack cases and 20 random probe cases. On 20 random uhdm2rtlil rows, 20 of 20 are identical
  (DpiChandle is slang-rejected and writes no database on either binary).
- R11V503_OFF=1 on v1 vs impl: 290 of 290 and 20 of 20 identical.
- Each law switch alone vs pristine, on its own groups:
  - R11U503_XORREDUCES_OFF on XR+XA..XF: 133 of 133 identical.
  - R11U503_LITSIGN_OFF on SL+SA: 56 of 56.
  - R11U503_XZWIDEN_OFF on XZ+ZA: 81 of 81.
- Each verifier switch alone vs impl:
  - R11V503_XORLEAVES_OFF differs only on the 18 call cells.
  - R11V503_XORCALL_OFF differs only on the 5 leaves cells (a12, a62, a66, p05, p06).
  - R11V503_XZOVSIGN_OFF on ZA: 0 differ.

## Tools

- gen_attack.py writes the cases under tests/probe/v11u503repro/attack/; after the run they were
  moved to cases/.
- grid.sh runs check_probe on that tree.
- cadiff.sh diffs the dumps.
- gold.py gives a case's cached golden.
- probe_list.py runs check_probe over a case list.
- swid.sh runs the switch byte check.
