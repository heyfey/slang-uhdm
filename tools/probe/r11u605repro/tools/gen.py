#!/usr/bin/env python3
"""gen.py <outdir> <ctx>...: write the grid cells <outdir>/<ctx>_<enc>_<pos>/dut.sv"""
import os, sys
ENC = {
 'top':     '{S}',
 'if':      'if (c == 1) begin\n      {S}\n    end else x = 0;',
 'else':    'if (c == 1) x = 0; else begin\n      {S}\n    end',
 'while':   'while (c == 1) begin\n      {S}\n    end',
 'do':      'do begin\n      {S}\n    end while (c == 1);',
 'repeat':  'repeat (c) begin\n      {S}\n    end',
 'forever': 'forever begin\n      {S}\n    end',
 'for':     'for (int i = 0; i < c; i++) begin\n      {S}\n    end',
 'foreach': 'foreach (a[i]) begin\n      {S}\n    end',
 'case':    'case (c)\n      1: begin\n      {S}\n    end\n    endcase',
 'blk':     'begin\n      {S}\n    end',
 'ifinfor': 'for (int i = 0; i < c; i++) begin\n      if (c == 1) begin\n      {S}\n    end\n    end',
 'forinif': 'if (c == 1) begin\n      for (int i = 0; i < c; i++) begin\n      {S}\n    end\n    end',
 'ifinwhile': 'while (c == 1) begin\n      if (c == 1) begin\n      {S}\n    end\n    end',
 'ifincase': 'case (c)\n      1: begin\n      if (c == 1) begin\n      {S}\n    end\n    end\n    endcase',
}
POS = {
 'ifp':    'if (v == 1) x = 1;',
 'elsif':  'if (c == 2) x = 2; else if (v == 1) x = 1;',
 'casec':  'case (v) 1: x = 1; endcase',
 'casei':  'case (c) v: x = 1; endcase',
 'whilec': 'while (v == 1) x = 1;',
 'doc':    'do x = 1; while (v == 1);',
 'repc':   'repeat (v) x = 1;',
 'forc':   'for (int i = 0; i < v; i++) x = 1;',
 'asg':    'x = v;',
 'assert': 'assert (v == 1);',
}
CTX = {
 # formal of a package function
 'pf': ('package p;\n  int v;\n  function void f(int v, int c);\n    int x;\n    int a[2];\n    {B}\n  endfunction\nendpackage\n'),
 # formal of a package task
 'pt': ('package p;\n  int v;\n  task t(int v, int c);\n    int x;\n    int a[2];\n    {B}\n  endtask\nendpackage\n'),
 # TF-item body local of a paren-less package function
 'pl': ('package p;\n  int v;\n  function void f;\n    input int c;\n    int v;\n    int x;\n    int a[2];\n    {B}\n  endfunction\nendpackage\n'),
 # formal of an out-of-body method of a package class
 'po': ('package p;\n  int v;\n  class k;\n    extern function void f(int v, int c);\n  endclass\n  function void k::f(int v, int c);\n    int x;\n    int a[2];\n    {B}\n  endfunction\nendpackage\n'),
}
TOP = 'module top;\n  import p::*;\nendmodule\n'
out = sys.argv[1]
ctxs = sys.argv[2:] or list(CTX)
for cx in ctxs:
    for e, et in ENC.items():
        for p, pt in POS.items():
            body = et.replace('{S}', pt)
            src = CTX[cx].replace('{B}', body) + TOP
            d = os.path.join(out, f'{cx}_{e}_{p}')
            os.makedirs(d, exist_ok=True)
            open(os.path.join(d, 'dut.sv'), 'w').write(src)
