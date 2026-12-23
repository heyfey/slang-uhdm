#!/usr/bin/env python3
"""genb2.py <outdir>: step-B boundary cells (fn: free package function cloned
by `import p::*` into t; each cell one read)."""
import os, sys
PRE = "package p;\n{T}  function void f({A});\n    int y;\n    int x[$];\n{D}    {S}\n  endfunction\nendpackage\npackage t;\n  import p::*;\nendpackage\nmodule top;\n  import t::*;\nendmodule\n"
C = {
 # name: (package-scope text, formal list, body declarations, statement)
 'loc_size':    ('', '', '    int q[$];\n', 'y = q.size;'),
 'formal_size': ('', 'int q[$]', '', 'y = q.size;'),
 'pkgv_size':   ('  int q[$];\n', '', '', 'y = q.size;'),
 'loc_parens':  ('', '', '    int q[$];\n', 'y = q.size();'),
 'struct_max':  ('  typedef struct {int max; int size;} s_t;\n', '', '    s_t q;\n', 'y = q.max;'),
 'qstruct_size':('  typedef struct {int max; int size;} s_t;\n', '', '    s_t q[$];\n', 'y = q.size;'),
 'qstruct_mbr': ('  typedef struct {int max; int size;} s_t;\n', '', '    s_t q[$];\n', 'y = q[0].size;'),
 'q2_sel_size': ('', '', '    int q[2][$];\n', 'y = q[0].size;'),
 'mbr_size':    ('  typedef struct {int a; int q[4];} m_t;\n', '', '    m_t o;\n', 'y = o.q.size;'),
 'loc_and_local':('', '', '    int q[$];\n    int size;\n', 'y = q.size + size;'),
 'fe_key_len':  ('', '', '    int aa[string];\n', 'foreach (aa[k]) y = k.len;'),
 'str_len':     ('', '', '    string q;\n', 'y = q.len;'),
 'strformal_len':('', 'string q', '', 'y = q.len;'),
 'enm_num':     ('  typedef enum {A, B} e_t;\n', '', '    e_t q;\n', 'y = q.num;'),
 'enmformal_num':('  typedef enum {A, B} e_t;\n', 'e_t q', '', 'y = q.num;'),
 'loc_exists':  ('', '', '    int q[string];\n', 'y = q.exists("a");'),
 'loc_num_asc': ('', '', '    int q[string];\n', 'y = q.num;'),
}
out = sys.argv[1]
for n, (t, a, d, s) in C.items():
    dd = os.path.join(out, f'bb_{n}'); os.makedirs(dd, exist_ok=True)
    open(os.path.join(dd, 'dut.sv'), 'w').write(PRE.replace('{T}', t).replace('{A}', a).replace('{D}', d).replace('{S}', s))
