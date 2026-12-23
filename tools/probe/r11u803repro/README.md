# Pass 803 (implementer): the end columns slang v12.3 moved

## Step 0 (on the base binary, both modes, before the law)

Base: the pin-move head 57f2a4245c (slang v12.3, Surelog and UHDM v2.3).
Cells: the target test, the 35 probe cases the pin move opened with
`differ:endcol`, one UVM row of sv-tests read from the control sweep.

| target | parse | elab | first difference | shape at that place | mover |
|---|---|---|---|---|---|
| uhdm2rtlil `macro_double_token_paste` | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol | port `p` 7:10-7:24, ours 7:10-7:39; the constants of `[1:0]` 7:19 / 7:21, ours 7:35 / 7:37 | `.port(sig``add_suffix````BUS_WIDTH``)`: a pasted actual (`s``_tmp`, joined), a paste followed by a paste (ignored), then the run `[1:0]` (an actual) and `)` | slang v12.3: v12.2 rejected the source (commit 5fc5cfd7e "Ignore a macro paste that is immediately followed by another paste"); golden is Surelog v1.96's and v2.3's alike |
| sv-tests UVM rows (156: chapter-16, chapter-18, generated/uvm-examples, uvm_classes_0..3, testbenches, uvm) | STRICT_NOTEQUAL endcol (one mode) | - | uvm_resource_pool.svh 247 `M__TABLE_Q(rq).size()` / 248 `M__TABLE_GET(rq, iter)` (and 16 more calls of the two), uvm_object_defines.svh 829-830 `m_uvm_field_op_begin` | `QUEUE_NAME``.value[ITER]` (an actual pasted to a `.`: the paste joins nothing) and `(!((FLAG)&UVM_NO``OP))` (a joined paste followed by `))`) | slang v12.3 |
| probe r11u747repro P (15), v11u747repro A (8) | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol | `Q``.value[I]` run: ends 2 columns right (`` counted) | arg-left paste that joins nothing | slang v12.3 |
| probe r11u416repro PB (2), v11u416repro VP (3) | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol | `!(k&UVM_NO``OP)` ends 3:22, golden 3:23 (only the OP whose pasted text is ONE longer than written) | joined body-left paste followed by `))` | slang v12.3 |
| probe v11u160repro PA a4, r11u170verify pa p03 | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol | `n``_arr[1]` / `a``_``b[0]`: the `[0]` after a joined arg-left paste | joined arg-left paste followed by `[..]` | slang v12.3 |
| probe v11u403repro VL vl01 vl03, r11u262repro A a18, r11v184repro T vt04, r10uvm60repro v7 | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol | `n``'d5`, `{``a``, ...}`, enum bodies built by pastes | pastes that re-lex into the same two tokens | slang v12.3 |

What slang v12.3 changed (read only, `git log v12.2..v12.3` of
third_party/slang): commit 35cb72ee7 "Stop macro argument expansion looping
on a concat that joins nothing" — `MacroOpEvaluator::doConcat` now returns
false when `Lexer::concatenateTokens` re-lexes the two operands into the
same two tokens.  slang v12.2 accepted such a "concatenation": it replaced
both tokens by copies laid at the left token's location plus the running
offset (Lexer.cpp concatenateTokens), and set `didConcat`, so every later
token of the blank-free run (`prevDidConcat`, no leading trivia) was laid
the same way.  slang v12.3 drops the `` and keeps the right token (and the
rest of the run) at its WRITTEN place.  The joins themselves (`UVM_NO``OP`
-> `UVM_NOA`) are unchanged.  The exporter's laws for these columns
(§ ppMacroBodyLines160's PASTE axis, § pasteChainRunning160v,
§ pasteBlankLedStartWritten416, § argLedPasteRun747, § macroVecLitTokenText403)
were measured against v12.2's running layout.

Surelog v2.3 did not move them: golden of Surelog v1.96 (the release's
v196 build) and of v2.3 give the same lines and columns on pb02, m04 and the
target; the release exporter (slang v12.2) is uhdm-cmp equal to v1.96's
golden on pb02 and m04.

Slip: the first edit of src/law/LawState.h was made before this Step 0
section was written; the section was written right after it, from runs on
the base binary.

## The rule

Golden is written against Surelog's own preprocessor, which lays every
token of a pasted run at the place of the text Surelog wrote out.  That is
the place slang v12.2 gave the tokens (its running layout); slang v12.3
gives back the written place.  So the exporter reads the running layout
again, from the tokens, and the older laws keep reading what they were
measured on.

### § pasteRunRunningLayout803 (switch `R11U803_PASTERUN_OFF`)

`pasteRun803Build` (src/UhdmExporter.cpp, state `PasteRun803` in
src/law/LawState.h) walks the tokens of every syntax tree once.  A run
starts at a token of a macro expansion right after a `` that does not join
(the token keeps its written text), no blank before it, the left operand an
actual or a token that is not an identifier; it goes on through the
blank-free tokens of the same expansion, and after a joined arg-left paste.
Each token of the run is laid at the previous one's running end (v12.2's
`concatenateTokens` offset).  The running place of a token's start and end
is read at the outermost `locLineCol`, in `rawText` (when the remapped range
lies in one actual's buffer), in the token walks of `buildMacroExpansions`
and of the pp166 model, and for a method call's receiver (ExprEmit.cpp
`twoBuf128`, `methNameLoc244`: `M__TABLE_Q(rq).size()`).

Abstentions (the run keeps its written place):
- a body identifier on the left of the paste (`rq``.value`, `v``S`): on
  `rq``.value` golden is the written place (r07, equal); on `v``S` with an
  actual on the right golden is neither layout (residue a02);
- a run that runs on into a nested call's expansion (`Q``.`V`: residue a01,
  golden is neither layout);
- a run that ends inside an actual of several tokens (`TG(rq, i + j)`) and
  a run whose written text runs on into a comment (`Q``.value[I]// tail`):
  the two places § argLedPasteRun747 abstains (tools/probe/r11u747repro/cases/P
  p10, p21), held byte for byte.

### § pasteJoinedWrittenEnd803 (switch `R11U803_JOINEND_OFF`)

A body paste that joins (`NO``OP` -> `NOEEEEE`) and whose pasted text is
longer than the written span: the end of an object whose last token is a
written token right after the joined one (`NO``OP))`) is, in golden, the
written column plus the excess (pasted length minus written span).  slang
v12.2 laid that token at the joined token's offset plus the running offset,
and the paste axis of § ppMacroBodyLines160 (`macroRepls`, `ppPaste160`)
was measured on it; v12.3 lays it at its written place, so its end and the
joined token's end coincide.  The object's own tokens decide which one ends
it: from the object's first token (from the expansion's first token when
the object starts before the call) with balanced brackets.  The joined
token's own end stays with the paste axis.  Recorded per body buffer in
`PasteRun803::joinEnd` by the `ppPaste160` loop.

With both switches off (or `R11U803_OFF`) the databases are byte-identical
to the base on every cell of the grid and of the neighbours below.

## Grid (final binary, both modes)

Cells: the target, the 35 probe cases, 26 cases under
tests/probe/r11u803repro/cases/R, two residues under
tools/probe/r11u803repro/cases/A.  62 STRICT_EQUAL per mode (the base:
6 of the 26 R cases, the controls r03 r07 r08 r10 r21 r25, equal on
both); the residues a01, a02 byte-identical to the base.  Each switch off
alone: § pasteRunRunningLayout803 carries the target, 30 of the 35 probe
cases and r09 r12 r15 r16 r17 r18 r24 r26 r28;
§ pasteJoinedWrittenEnd803 carries pb01 pb02 vp01 vp11 vp12 and r01 r02 r04
r05 r06 r11 r13 r19 r20 r22 r27.  An object key (type, name, parent type,
idlist23) that neither golden nor the base has: 0 cells.

sv-tests UVM row chapter-18/18.5.4--distribution_1 (our binary only; golden
from the cache): STRICT_EQUAL 401330 objects.

## Neighbours (held out)

227 tools/probe cells: every cell of passes 160, 170, 403, 416 and 747 and
every other tools/probe cell holding a `` (both modes).  Changed: 8, all
toward golden (no line further from golden, no new object):
v11u747repro landing z04 and r11u747repro m01 m04 m06 now STRICT_EQUAL;
landing z05, v11u747repro A a19 a22 and r11u177verify L l06 nearer golden.
The rest byte-identical; nine cells have no golden (Surelog fails) and
three give no database on the base and on ours alike (D d13, L l28, ux s01).

## Gate (stages probe surelog uhdm2rtlil svtests, exit 0)

Predicted before the gate: the 35 probe cases, macro_double_token_paste
in both modes and the 156 UVM rows convert; regressions=0 everywhere.

| stage | regressions | conversions | changes | new |
|---|---|---|---|---|
| probe | 0 | 38 | 2 | 26 (this pass's cases) |
| surelog | 0 | 0 | 0 | 0 |
| uhdm2rtlil | 0 | 2 (macro_double_token_paste default, testflags) | 0 | 0 |
| svtests | 0 | 156 | 0 | 0 |

Probe conversions beyond the 35: r11u416repro PB pb04, v11u416repro VP
vp13 (both open with endcol since before the pin move) and v11u188repro M
m10 (col before the pin move, endcol after it).  Changes: ml01_macro_paste_lit
(r11u403repro ML and its withdrawn copy under r11u401repro) endcol(32) ->
endcol(12), back to what it was before the pin move.

Content scan against the control of the pin-move base: 69 rows moved
(43 STRICT_NOTEQUAL, 26 new cases).  The 43: the 38 probe conversions, the
two ml01 rows, macro_double_token_paste in both modes, and one row outside
this pass's set: r11u223repro F f15 (open, endcol(3) before and after),
whose `set_``T(T v)` io_decl ended at 6:30, before its own start; it
now ends at 6:35, golden 6:42 (toward golden, no new object).

## Residues

- a01_nested_macro_in_run: `Q``.`V`; golden ends the run at neither layout.
- a02_bodyleft_ident_arg_right: `v``S`, S = `[2]`; golden ends at neither
  layout (the paste axis reads `v``S` as one joined identifier).
