#!/usr/bin/env python3
# gen.py <outdir>: the held-out grid of the pass 598 verifier (one dut.sv per
# cell, <outdir>/<axis>/<cell>/dut.sv).  Axes: MIcall MIidx MIpos MIcomp MIsub (methRecvIdxBare598),
# IDop IDdep IDloc IDsub (incDecBlkLocalInOpaqueBody598).
import os, sys
OUT = sys.argv[1]
PRE = """typedef enum {E0, E1, E2} e_t;
typedef struct {int q[$]; int f;} st_t;
class obj_c; int v; int qa[$][$]; function int getv(); return v; endfunction endclass
"""
DECLS = """  int qq[$][$];
  int mm[int][int];
  int mq[4][4][$];
  int ms[string][string];
  int mh[obj_c][obj_c];
  string ss[4];
  e_t ee[4];
  obj_c oo[4];
  obj_c oh;
  mailbox #(int) mb[2];
  semaphore sm[2];
  event ev[2];
  st_t sq[2];
  int pa[4];
  int r;
  int pr;
"""
SIG = "input int j, input int k, output int jo, input string sk"
def ctx(name, body, kind='function'):
    """return the full source for subroutine context `name` with BODY."""
    fb = f"    int t;\n    {body}\n"
    ret = "    return 0;\n" if kind == 'function' else ""
    hdr = (f"function int f({SIG});" if kind == 'function' else f"task f({SIG});")
    end = "endfunction" if kind == 'function' else "endtask"
    def cls(prefix='virtual ', cparam='', extra=''):
        return (f"package p;\n{PRE}class c{cparam};\n{DECLS}  static int sp;\n  localparam int LP = 1;\n{extra}"
                f"  function void sink(int x); endfunction\n  task tk(int x); endtask\n"
                f"  {prefix}{hdr}\n{fb}{ret}  {end}\nendclass\nendpackage\nmodule top; endmodule\n")
    if name == 'cls':  return cls()
    if name == 'cls_static':
        sd = ''.join('  static ' + l.strip() + '\n' for l in DECLS.splitlines() if l.strip())
        return (f"package p;\n{PRE}class c;\n{sd}  static int sp;\n  localparam int LP = 1;\n"
                f"  static function void sink(int x); endfunction\n"
                f"  static {hdr}\n{fb}{ret}  {end}\nendclass\nendpackage\nmodule top; endmodule\n")
    if name == 'cls_task':
        hdr2 = f"task f({SIG});"
        return (f"package p;\n{PRE}class c;\n{DECLS}  static int sp;\n  localparam int LP = 1;\n"
                f"  function void sink(int x); endfunction\n  task tk(int x); endtask\n"
                f"  virtual {hdr2}\n{fb}  endtask\nendclass\nendpackage\nmodule top; endmodule\n")
    if name == 'cls_new':
        return (f"package p;\n{PRE}class c;\n{DECLS}  static int sp;\n  localparam int LP = 1;\n"
                f"  function void sink(int x); endfunction\n"
                f"  function new({SIG});\n    int t;\n    {body}\n  endfunction\nendclass\nendpackage\nmodule top; endmodule\n")
    if name == 'cls_param': return cls(cparam=' #(int P = 1)')
    if name == 'cls_oob':
        return (f"package p;\n{PRE}class c;\n{DECLS}  static int sp;\n  localparam int LP = 1;\n"
                f"  function void sink(int x); endfunction\n  extern virtual function int f({SIG});\nendclass\n"
                f"function int c::f({SIG});\n{fb}  return 0;\nendfunction\nendpackage\nmodule top; endmodule\n")
    if name == 'unit':
        return (f"{PRE}{DECLS}function void sink(int x); endfunction\nfunction automatic int f({SIG});\n{fb}  return 0;\nendfunction\nmodule top; endmodule\n")
    if name == 'unit_task':
        return (f"{PRE}{DECLS}function void sink(int x); endfunction\ntask automatic f({SIG});\n{fb}endtask\nmodule top; endmodule\n")
    if name == 'pkg':
        return (f"package p;\n{PRE}{DECLS}function void sink(int x); endfunction\nfunction automatic int f({SIG});\n{fb}  return 0;\nendfunction\nendpackage\nmodule top; endmodule\n")
    if name == 'ifcu':
        return (f"{PRE}interface ifc;\n{DECLS}function void sink(int x); endfunction\nfunction automatic int f({SIG});\n{fb}  return 0;\nendfunction\nendinterface\nmodule top; endmodule\n")
    if name == 'ifci':
        return (f"{PRE}interface ifc;\n{DECLS}function void sink(int x); endfunction\nfunction automatic int f({SIG});\n{fb}  return 0;\nendfunction\nendinterface\nmodule top; ifc u(); endmodule\n")
    if name == 'mod':
        return (f"{PRE}module top;\n{DECLS}function void sink(int x); endfunction\nfunction automatic int f({SIG});\n{fb}  return 0;\nendfunction\nendmodule\n")
    if name == 'prog':
        return (f"{PRE}program pg;\n{DECLS}function void sink(int x); endfunction\nfunction automatic int f({SIG});\n{fb}  return 0;\nendfunction\nendprogram\nmodule top; endmodule\n")
    if name == 'init':
        return (f"{PRE}module top;\n{DECLS}  int j, k, jo, t; string sk;\nfunction void sink(int x); endfunction\ninitial begin\n    {body}\nend\nendmodule\n")
    raise KeyError(name)

cells = {}
def add(group, name, body, c='cls', kind='function'):
    cells[f"{group}/{name}"] = ctx(c, body, kind)

# ---------------- MI: methRecvIdxBare598 ----------------
B = "if (qq[j].size() == 0) r = 1;"
# axis 1: which call (index j, position if)
for n, e in [('size', 'qq[j].size() == 0'), ('exists', 'mm[j].exists(k)'), ('num', 'mm[j].num() == 0'),
             ('sum', 'qq[j].sum() == 0'), ('len', 'ss[j].len() == 0'), ('substr', 'ss[j].substr(0, 1) == "a"'),
             ('toupper', 'ss[j].toupper() == "A"'), ('ename', 'ee[j].name() == "E0"'), ('enext', 'ee[j].next() == E1'),
             ('user', 'oo[j].getv() == 0'), ('rand', 'oo[j].randomize() == 0'), ('mbnum', 'mb[j].num() == 0'),
             ('mbtry', 'mb[j].try_put(k) == 0'), ('semtry', 'sm[j].try_get(1) == 0'), ('evtrig', 'ev[j].triggered'),
             ('noparen', 'qq[j].size == 0'),
             ('minsz', 'qq[j].min().size() == 0'), ('stmem', 'sq[j].q.size() == 0'), ('objmem', 'oh.qa[j].size() == 0'),
             ('2d', 'mq[j][k].size() == 0'), ('bsel', 'qq[j][k] == 0'), ('firstk', 'mm[j].first(k) == 0')]:
    add('MIcall', n, f"if ({e}) r = 1;")
for n, s in [('pushb', 'qq[j].push_back(k);'), ('popf', 't = qq[j].pop_front();'), ('insert', 'qq[j].insert(0, k);'),
             ('sort', 'qq[j].sort();'), ('delete', 'qq[j].delete();'), ('mdel', 'mm[j].delete(k);')]:
    add('MIcall', n, s)
# axis 2: which index (call size, pos if)
for n, ix, pre in [('formal', 'j', ''), ('out', 'jo', ''), ('local', 't', ''), ('prop', 'pr', ''), ('thisprop', 'this.pr', ''),
                   ('static', 'sp', ''), ('lparam', 'LP', ''), ('enumc', 'E1', ''), ('plus1', 'j + 1', ''),
                   ('tern', 'k ? j : 0', ''), ('lit', '0', '')]:
    add('MIidx', n, f"if (qq[{ix}].size() == 0) r = 1;")
add('MIidx', 'blkloc', "begin int bl; if (qq[bl].size() == 0) r = 1; end")
add('MIidx', 'forvar', "for (int i = 0; i < 2; i++) if (qq[i].size() == 0) r = 1;")
add('MIidx', 'forvar_ref', "for (int i = 0; i < 2; i++) if (qq[i][0] == 0) r = 1;")
add('MIidx', 'fevar', "foreach (pa[i]) if (qq[i].size() == 0) r = 1;")
add('MIidx', 'strkey', "if (ms[sk].size() == 0) r = 1;")
add('MIidx', 'strkey_ref', "if (ms[sk][sk] == 0) r = 1;")
add('MIidx', 'hkey', "if (mh[oh].size() == 0) r = 1;")
add('MIidx', 'hkey_ref', "if (mh[oh][oh] == 0) r = 1;")
add('MIidx', '2d_jk', "if (mq[j][k].size() == 0) r = 1;")
add('MIidx', '2d_ref', "if (mq[j][k][0] == 0) r = 1;")
# axis 3: where the call stands (size on qq[j])
for n, s in [('stmt', 'void\'(qq[j].pop_front());'), ('if', B), ('elif', 'if (k) r = 0; else if (qq[j].size() == 0) r = 1;'),
             ('while', 'while (qq[j].size() == 0) break;'), ('dowhile', 'do r = 1; while (qq[j].size() == 0);'),
             ('repeat', 'repeat (qq[j].size()) r = 1;'), ('casec', 'case (qq[j].size()) 0: r = 1; endcase'),
             ('casei', 'case (k) qq[j].size(): r = 1; endcase'),
             ('forinit', 'for (int i = qq[j].size(); i < 1; i++) r = 1;'), ('forcond', 'for (int i = 0; i < qq[j].size(); i++) r = 1;'),
             ('forstep', 'for (int i = 0; i < 1; i += qq[j].size()) r = 1;'),
             ('sysarg', '$display(qq[j].size());'), ('userarg', 'sink(qq[j].size());'), ('rhs', 'r = qq[j].size();'),
             ('lhsidx', 'pa[qq[j].size()] = 1;'), ('ret', 'return qq[j].size();'), ('assert', 'assert (qq[j].size() == 0);'),
             ('inforb', 'for (int i = 0; i < 2; i++) if (qq[j].size() == 0) r = 1;'),
             ('infeb', 'foreach (pa[i]) if (qq[j].size() == 0) r = 1;'),
             ('incaseb', 'case (k) 0: if (qq[j].size() == 0) r = 1; endcase'),
             ('ternarm', 'r = k ? qq[j].size() : 0;'), ('ifbody', 'if (k) r = qq[j].size();'),
             ('notcond', 'if (!qq[j].size()) r = 1;'), ('andcond', 'if (k && qq[j].size() == 0) r = 1;')]:
    add('MIpos', n, s)
add('MIpos', 'varinit', 'begin int t2 = qq[j].size(); r = t2; end')
add('MIpos', 'taskarg', 'tk(qq[j].size());', c='cls_task', kind='task')
add('MIpos', 'taskarg_base', 'tk(j);', c='cls_task', kind='task')
add('MIpos', 'wait', 'wait (qq[j].size() == 0);', c='cls_task', kind='task')
add('MIpos', 'wait_ref', 'wait (qq[j][0] == 0);', c='cls_task', kind='task')
# axis 4: what else in the expression
add('MIcomp', 'argformal', 'if (mm[j].exists(j)) r = 1;')
add('MIcomp', 'argprop', 'if (mm[j].exists(pr)) r = 1;')
add('MIcomp', 'second', 'if (qq[j].size() > j) r = 1;')
add('MIcomp', 'second_sink', 'sink(qq[j].size() + j);')
add('MIcomp', 'localroot', 'begin int lq[$][$]; if (lq[j].size() == 0) r = 1; end')
add('MIcomp', 'tworecv', 'if (qq[j].size() == qq[k].size()) r = 1;')
# axis 5: which subroutine (if and else-if and call-arg)
for c in ['cls', 'cls_static', 'cls_task', 'cls_new', 'cls_param', 'cls_oob', 'unit', 'unit_task', 'pkg', 'ifcu', 'ifci', 'mod', 'prog', 'init']:
    kind = 'task' if c in ('cls_task', 'unit_task') else 'function'
    for n, s in [('if', B), ('elif', 'if (k) r = 0; else if (qq[j].size() == 0) r = 1;'), ('arg', 'sink(qq[j].size());'),
                 ('ifref', 'if (qq[j][0] == 0) r = 1;')]:
        add('MIsub', f'{c}_{n}', s, c=c, kind=kind)
cells['MIsub/mod_acomb'] = f"{PRE}module top;\n{DECLS}  int j, r2;\n  always_comb r2 = qq[j].size();\nendmodule\n"
cells['MIsub/mod_acomb_ref'] = f"{PRE}module top;\n{DECLS}  int j, r2;\n  always_comb r2 = qq[j][0];\nendmodule\n"

# ---------------- ID: incDecBlkLocalInOpaqueBody598 ----------------
F = "for (int i = 0; i < 2; i++) "
for n, s in [('post', 'cur++;'), ('pre', '++cur;'), ('postdec', 'cur--;'), ('predec', '--cur;'), ('pluseq', 'cur += 1;'),
             ('asg', 'cur = cur + 1;'), ('shl', 'cur <<= 1;'), ('rhs', 'r = cur++;'), ('bsel', 'cur[0]++;'),
             ('idx', 'pa[cur]++;'), ('inner', 'pa[cur++] = 1;')]:
    add('IDop', n, F + f"begin int cur; {s} end")
add('IDop', 'stmem', F + "begin st_t sv; sv.f++; end")
add('IDop', 'objmem', F + "begin obj_c o; o.v++; end")
add('IDop', 'locarr_k', F + "begin int la[4]; la[k]++; end")
add('IDop', 'forstep', F + "begin int cur; for (int m = 0; m < 2; cur++) r = 1; end")
# depth
for n, s in [('direct', F + 'begin int cur; cur++; end'),
             ('if_between_blk', F + 'if (k) begin int cur; cur++; end'),
             ('if_in_blk', F + 'begin int cur; if (k) cur++; end'),
             ('while_in_blk', F + 'begin int cur; while (k) cur++; end'),
             ('do_in_blk', F + 'begin int cur; do cur++; while (k); end'),
             ('rep_in_blk', F + 'begin int cur; repeat (k) cur++; end'),
             ('forever_in_blk', F + 'begin int cur; forever begin cur++; break; end end'),
             ('forfor', F + F + 'begin int cur; cur++; end'),
             ('fe_case', 'foreach (pa[i]) case (k) 0: begin int cur; cur++; end endcase'),
             ('fe_direct', 'foreach (pa[i]) begin int cur; cur++; end'),
             ('case_direct', 'case (k) 0: begin int cur; cur++; end endcase'),
             ('case_default', 'case (k) 0: r = 1; default: begin int cur; cur++; end endcase'),
             ('fe_outer', 'begin int cur; foreach (pa[i]) cur++; end'),
             ('case_outer', 'begin int cur; case (k) 0: cur++; endcase end'),
             ('for_outer2', 'begin int cur; begin ' + F + 'cur++; end end'),
             ('nest_unn_in', F + 'begin begin int cur; cur++; end end'),
             ('nest_unn_out', F + 'begin int cur; begin cur++; end end'),
             ('nmd_in_unn', F + 'begin int cur; begin : nb cur++; end end'),
             ('unn_in_nmd', F + 'begin : nb begin int cur; cur++; end end'),
             ('while_body', 'while (k) begin int cur; cur++; end'),
             ('if_body', 'if (k) begin int cur; cur++; end'),
             ('rep_body', 'repeat (k) begin int cur; cur++; end'),
             ('do_body', 'do begin int cur; cur++; end while (k);'),
             ('top_blk', 'begin int cur; cur++; end'),
             ('while_in_for_case', F + 'case (k) 0: begin int cur; while (k) cur++; end endcase')]:
    add('IDdep', n, s)
add('IDdep', 'fork_in_blk', F + 'begin int cur; fork cur++; join end', c='cls_task', kind='task')
add('IDdep', 'fork_blk', F + 'fork begin int cur; cur++; end join', c='cls_task', kind='task')
add('IDdep', 'fork_blk_base', F + 'begin int cur; cur++; end', c='cls_task', kind='task')
# local
for n, d in [('integer', 'integer cur;'), ('byte', 'byte cur;'), ('logic4', 'logic [3:0] cur;'), ('real', 'real cur;'),
             ('static', 'static int cur;'), ('auto', 'automatic int cur;'), ('init', 'int cur = 0;'),
             ('twodecl', 'int a2, cur;'), ('twodecl1', 'int cur, a2;'), ('shortint', 'shortint cur;')]:
    add('IDloc', n, F + f"begin {d} cur++; end")
add('IDloc', 'forinit', F + 'i++;')
add('IDloc', 'subloc', F + 't++;')
add('IDloc', 'prop', F + 'r++;')
add('IDloc', 'formal', F + 'jo++;')
add('IDloc', 'twoblk', F + 'begin int cur; begin int c2; cur++; c2++; end end')
# subroutine
for c in ['cls', 'cls_static', 'cls_task', 'cls_new', 'cls_param', 'cls_oob', 'unit', 'unit_task', 'pkg', 'ifcu', 'ifci', 'mod', 'prog', 'init']:
    kind = 'task' if c in ('cls_task', 'unit_task') else 'function'
    add('IDsub', f'{c}_for', F + 'begin int cur; cur++; end', c=c, kind=kind)
    add('IDsub', f'{c}_case', 'case (k) 0: begin int cur; while (k) cur++; end endcase', c=c, kind=kind)
    add('IDsub', f'{c}_forsub', F + 't++;', c=c, kind=kind)

# ---------------- context cells: a class declared in a module / interface /
# program / package; inout and ref formals; a process element; the depth-0
# twin of the named-block gap
def cls_in(wrapper, body, extra_sig=''):
    sig = SIG + extra_sig
    inner = (f"class c;\n{DECLS}  function void sink(int x); endfunction\n"
             f"  virtual function int f({sig});\n    int t;\n    {body}\n    return 0;\n  endfunction\nendclass\n")
    if wrapper == 'mod': return f"{PRE}module top;\n{inner}endmodule\n"
    if wrapper == 'ifc': return f"{PRE}interface ifc;\n{inner}endinterface\nmodule top; endmodule\n"
    if wrapper == 'prog': return f"{PRE}program pg;\n{inner}endprogram\nmodule top; endmodule\n"
    return f"package p;\n{PRE}{inner}endpackage\nmodule top; endmodule\n"
for w in ['mod', 'ifc', 'prog', 'pkg']:
    cells[f'MIx/{w}cls_if'] = cls_in(w, 'if (qq[j].size() == 0) r = 1;')
    cells[f'MIx/{w}cls_ifref'] = cls_in(w, 'if (qq[j][0] == 0) r = 1;')
    cells[f'IDx/{w}cls_for'] = cls_in(w, 'for (int i = 0; i < 2; i++) begin int cur; cur++; end')
    cells[f'IDx/{w}cls_forsub'] = cls_in(w, 'for (int i = 0; i < 2; i++) t++;')
cells['MIx/inout_if'] = cls_in('pkg', 'if (qq[ji].size() == 0) r = 1;', ', inout int ji')
cells['MIx/inout_ifref'] = cls_in('pkg', 'if (qq[ji][0] == 0) r = 1;', ', inout int ji')
cells['MIx/ref_if'] = cls_in('pkg', 'if (qq[jr].size() == 0) r = 1;', ', ref int jr')
cells['MIx/ref_ifref'] = cls_in('pkg', 'if (qq[jr][0] == 0) r = 1;', ', ref int jr')
cells['MIx/proc_if'] = cls_in('pkg', 'begin process pq[2]; if (pq[j].status() == process::FINISHED) r = 1; end')
cells['MIx/stat_if'] = cls_in('pkg', 'begin process pq[2]; if (pq[j] == null) r = 1; end')
add('IDx', 'top_unn_in_nmd', 'begin : nb begin int cur; cur++; end end')
add('IDx', 'top_unn_in_nmd_base', 'begin begin int cur; cur++; end end')

for k, src in cells.items():
    d = os.path.join(OUT, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
print(len(cells))
