#!/usr/bin/env python3
"""gen2.py <outdir>: task-only enclosures and positions (package task formal)."""
import os, sys
ENC = {
 'top': '{S}',
 'wait': 'wait (c == 1) begin\n      {S}\n    end',
 'evctl': '@(c) begin\n      {S}\n    end',
 'delay': '#1 begin\n      {S}\n    end',
 'fork': 'fork\n      begin\n      {S}\n      end\n    join',
 'uniqif': 'unique if (c == 1) begin\n      {S}\n    end',
 'elsif2': 'if (c == 1) x = 0; else if (c == 2) begin\n      {S}\n    end',
 'casedef': 'case (c)\n      1: x = 0;\n      default: begin\n      {S}\n    end\n    endcase',
 'nmd': 'begin : nb\n      {S}\n    end',
 'whilefor': 'for (int i = 0; i < c; i++) begin\n      while (c == 1) begin\n      {S}\n    end\n    end',
 'ifinrep': 'repeat (c) begin\n      if (c == 1) begin\n      {S}\n    end\n    end',
}
POS = {
 'ifp': 'if (v == 1) x = 1;',
 'waitc': 'wait (v == 1) x = 1;',
 'whilec': 'while (v == 1) x = 1;',
 'asg': 'x = v;',
 'caseins': 'case (c) inside [v:2]: x = 1; endcase',
 'uniqp': 'unique if (v == 1) x = 1;',
 'ternp': 'x = (v == 1) ? 1 : 0;',
 'ifnest': 'if (c == 1) x = 0; else if (c == 2) x = 2; else if (v == 3) x = 3;',
}
CTX = 'package p;\n  int v;\n  task t(int v, int c);\n    int x;\n    int a[2];\n    {B}\n  endtask\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
out = sys.argv[1]
for e, et in ENC.items():
    for p, pt in POS.items():
        d = os.path.join(out, f'tk_{e}_{p}'); os.makedirs(d, exist_ok=True)
        open(os.path.join(d, 'dut.sv'), 'w').write(CTX.replace('{B}', et.replace('{S}', pt)))
