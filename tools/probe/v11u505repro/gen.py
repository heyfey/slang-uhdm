import os, sys
ROOT = '/tmp/wt_v11u505/tests/probe/v11u505repro/atk'
HDR = '// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: %s)\n'
LITS = ['1s','1.5s','3ms','0.25ms','7us','2.5us','1ns','1.5ns','2.5ns','0.5ns','0.49ns',
        '3ps','2.5ps','1.0005ns','5fs','0.5fs','1_0.2_5ns','01ns','00.5ns','007ps',
        '0.3ns','0.7ns','1.15ns','1.25ns','1.35ns','10.5ns','15ns','25ns','35ns','9000s',
        '1_000_000fs','3.5ps','4.5ps','0.0005ps']
BIG = ['20000s','18446744073709551616ns','9223372036854775807fs','9223372036854775808fs']
def cmps(lits, ind='    '):
    return ''.join('%sif ($time > %s) a = 1\'b%d;\n' % (ind, l, i % 2) for i, l in enumerate(lits))
def w(group, name, desc, text, laws=('timeLitScaled505','timeLitModuleUnit505'), extra=None):
    d = os.path.join(ROOT, group, name); os.makedirs(d, exist_ok=True)
    open(os.path.join(d,'dut.sv'),'w').write(HDR % desc + text)
    open(os.path.join(d,'LAW'),'w').write('\n'.join(laws)+'\n')
    for fn, t in (extra or {}).items(): open(os.path.join(d,fn),'w').write(t)
def mod(name='top', body_lits=LITS, pre=''):
    return 'module %s;\n%s  logic a;\n  initial begin\n%s  end\nendmodule\n' % (name, pre, cmps(body_lits))
# U: unit/arith axis per timescale
TS = {'none':None,'1ps1ps':'1ps/1ps','1ns1ps':'1ns/1ps','10ns1ns':'10ns/1ns','1s1ms':'1s/1ms',
      '100ms1us':'100ms/1us','1fs1fs':'1fs/1fs','1us1us':'1us/1us','10us10us':'10us/10us',
      '100ns100ps':'100ns/100ps','1ps1fs':'1ps/1fs','1ns1ns':'1ns/1ns'}
for k, ts in TS.items():
    w('U','u_'+k,'units, fractions, underscores, leading zeros, half rounding under %s' % (ts or 'no timescale'),
      ('`timescale %s\n' % ts if ts else '') + mod())
for k in ('none','1fs1fs','1ns1ps'):
    ts = TS[k]
    w('U','big_'+k,'literals past 64 bits of femtoseconds under %s' % (ts or 'no timescale'),
      ('`timescale %s\n' % ts if ts else '') + mod(body_lits=BIG))
L6 = ['1s','1ms','1.5ns','2.5ps','1ns','0.5ns','7fs','3.3ps','15ns','25ns']
# T: timeunit / timeprecision forms
TU = {
 'tu1ps_ts1ns1fs': ('`timescale 1ns/1fs\n', 'timeunit 1ps;'),
 'tu10ns_ts1ps1fs': ('`timescale 1ps/1fs\n', 'timeunit 10ns;'),
 'tp1fs_ts1s1ms': ('`timescale 1s/1ms\n', 'timeprecision 1fs;'),
 'tu100ps_div1ps_ts1ns1ns': ('`timescale 1ns/1ns\n', 'timeunit 100ps/1ps;'),
 'tu10ps_tp1fs_ts1s1ms': ('`timescale 1s/1ms\n', 'timeunit 10ps; timeprecision 1fs;'),
 'tp10ps_tu1ns_none': ('', 'timeprecision 10ps; timeunit 1ns;'),
 'tu1us_none': ('', 'timeunit 1us;'),
 'tp1ps_none': ('', 'timeprecision 1ps;'),
 'tu100ns_div10ns_none': ('', 'timeunit 100ns/10ns;'),
 'tu1ns_sep_tp1ps_none': ('', 'timeunit 1ns;\n  logic b;\n  timeprecision 1ps;'),
}
for k,(ts,decl) in TU.items():
    w('T','t_'+k,'module %s%s' % (decl, ' under '+ts.split()[1] if ts else ''), ts + mod(body_lits=L6, pre='  %s\n' % decl))
    w('T','i_'+k,'interface %s%s' % (decl, ' under '+ts.split()[1] if ts else ''),
      ts + mod('ifc', L6, '  %s\n' % decl).replace('module ifc','interface ifc').replace('endmodule','endinterface') + 'module top;\n  ifc u();\nendmodule\n')
# F: timescale directive placement in one file
w('F','f_two_ts_two_mods','two timescales in one file, two top modules',
  '`timescale 1ps/1fs\n' + mod('m1', L6) + '`timescale 10ns/1ns\n' + mod('m2', L6))
w('F','f_three_ts_mid','three timescales, module after the second, third after the module',
  '`timescale 1ps/1fs\n`timescale 100ps/1ps\n' + mod('m1', L6) + '`timescale 1us/1ns\n' + mod('m2', L6))
w('F','f_child_before_parent','child module (1ps) defined before its parent (10ns)',
  '`timescale 1ps/1fs\n' + mod('child', L6) + '`timescale 10ns/1ns\nmodule top;\n  child c();\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\nendmodule\n')
w('F','f_parent_before_child','parent (10ns) defined before its child (1ps)',
  '`timescale 10ns/1ns\nmodule top;\n  child c();\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\nendmodule\n`timescale 1ps/1fs\n' + mod('child', L6))
w('F','f_two_instances','one child (1ps) instantiated twice in two parents (1ns, 100ns)',
  '`timescale 1ps/1fs\n' + mod('child', L6) + '`timescale 1ns/1ns\nmodule p1;\n  child c();\nendmodule\n`timescale 100ns/1ns\nmodule p2;\n  child c();\nendmodule\n')
w('F','f_mod_in_include','a whole module in an include file, timescale in the includer',
  '`timescale 1ps/1fs\n`include "m.svh"\n', extra={'m.svh': mod('top', L6)})
w('F','f_ts_in_include','timescale inside an include file before the module',
  '`include "ts.svh"\n' + mod('top', L6), extra={'ts.svh': '`timescale 1ps/1fs\n'})
w('F','f_ts_in_include_mod_in_include','timescale and module both in an include file, lines shifted',
  '\n\n\n\n\n\n\n\n`include "m.svh"\n', extra={'m.svh': '\n\n\n`timescale 10ps/1fs\n' + mod('top', L6)})
w('F','f_two_includes_shift','two included modules, the second after a timescale change in the includer',
  '`timescale 1ps/1fs\n`include "a.svh"\n`timescale 1us/1ns\n`include "b.svh"\n',
  extra={'a.svh': mod('ma', L6), 'b.svh': mod('mb', L6)})
# S: scopes
w('S','s_nested_iface','interface nested in a module (1ps)',
  '`timescale 1ps/1fs\nmodule top;\n  interface ni;\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\n  endinterface\n  ni u();\nendmodule\n')
w('S','s_class_in_iface','class inside an interface (1ps)',
  '`timescale 1ps/1fs\ninterface ifc;\n  class C;\n    function time f(); return 1.5ns; endfunction\n    function time g(); return 9200s; endfunction\n  endclass\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\nendinterface\nmodule top;\n  ifc u();\nendmodule\n')
w('S','s_pkg_import_func','package function imported into a 1ps module, called and compared',
  '`timescale 1ps/1fs\npackage pk;\n  function automatic time f(); return 1.5ns; endfunction\n  parameter time PT = 3ns;\nendpackage\nmodule top;\n  import pk::*;\n  logic a;\n  initial begin\n    if (f() > 2ns) a = 1;\n    if ($time > PT + 1ns) a = 0;\n'+cmps(L6)+'  end\nendmodule\n')
w('S','s_unit_func','a $unit function and a $unit-scope comparison',
  '`timescale 1ps/1fs\nfunction automatic time uf(); return 2.5ns; endfunction\nmodule top;\n  logic a;\n  initial begin\n    if (uf() > 1ns) a = 1;\n'+cmps(L6)+'  end\nendmodule\n')
w('S','s_program_in_mod_ts','program (1ps) instantiated in a module',
  '`timescale 1ps/1fs\nprogram pr;\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\nendprogram\nmodule top;\n  pr p();\nendmodule\n')
w('S','s_gen_in_iface','for-generate inside an interface (1ps)',
  '`timescale 1ps/1fs\ninterface ifc;\n  logic a;\n  for (genvar g = 0; g < 2; g++) begin : G\n    initial begin\n'+cmps(L6,'      ')+'    end\n  end\nendinterface\nmodule top;\n  ifc u();\nendmodule\n')
w('S','s_func_task_mod','function and task of a 1ps module, local time vars assigned procedurally',
  '`timescale 1ps/1fs\nmodule top;\n  logic a;\n  task automatic tk(); time t; t = 2.5ns; #1.5ns; t = t + 3.3ps; endtask\n  function automatic time f(); time t; t = 1.5ns; return t + 9200s; endfunction\n  initial begin\n'+cmps(L6)+'  end\nendmodule\n')
w('S','s_always_mod','always and final blocks of a 10ns module',
  '`timescale 10ns/1ns\nmodule top;\n  logic a, clk;\n  always @(posedge clk) begin\n'+cmps(L6)+'  end\n  final begin\n    if ($realtime > 1.5ns) a = 0;\n  end\nendmodule\n')
w('S','s_realtime_proc','realtime and time variables assigned procedurally in a 1ps module',
  '`timescale 1ps/1fs\nmodule top;\n  realtime r; time t;\n  initial begin\n    r = 1.5ns; t = 2.5ns; r = r + 0.5ns;\n    if ($realtime > r) t = 9200s;\n  end\nendmodule\n')
w('S','s_expr_forms','time literals in ternary, arithmetic, case items and $time subtraction (1ps)',
  '`timescale 1ps/1fs\nmodule top;\n  logic a; time t;\n  initial begin\n    t = a ? 1ns : 2.5ns;\n    t = ($time - 1ns) * 2;\n    case ($time)\n      5ns: a = 1;\n      1.5ns, 2.5ns: a = 0;\n    endcase\n    if (($time >= 1ns) && ($time <= 2.1ms)) a = 1;\n  end\nendmodule\n')
w('S','s_delays_1ps','procedural delays, gate delays and net delays in a 1ps module',
  '`timescale 1ps/1fs\nmodule top;\n  logic a, b, c;\n  wire #3ns w = a;\n  and #(1.5ns) g1(c, a, b);\n  initial begin\n    #5ns a = 1;\n    #(2.5ns) b = 0;\n    a = #1ns 0;\n  end\nendmodule\n')
w('S','s_wait_event','wait and intra-assignment controls with time literals in a 10ns module',
  '`timescale 10ns/1ns\nmodule top;\n  logic a;\n  initial begin\n    wait ($time > 15ns);\n    a <= #25ns 1;\n    #0.5ns a = 0;\n  end\nendmodule\n')
w('S','s_macro_in_pkg_and_mod','one macro expanded in a package function and in a 1ps module',
  '`timescale 1ps/1fs\n`define D 7.5ns\npackage pk;\n  function automatic time f(); return `D; endfunction\nendpackage\nmodule top;\n  logic a;\n  initial begin\n    if ($time > `D) a = 1;\n    if (pk::f() > `D) a = 0;\n  end\nendmodule\n')
w('S','s_nested_mod_tu','nested module with its own timeunit inside a 1ps module',
  '`timescale 1ps/1fs\nmodule top;\n  module inner;\n    timeunit 10ns;\n    logic a;\n    initial begin\n'+cmps(L6,'      ')+'    end\n  endmodule\n  inner i();\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\nendmodule\n')
# P: parameter overrides across timescales
w('P','p_override_child_cmp','child (1ns) compares $time with a parameter overridden by a 1ps parent',
  '`timescale 1ns/1ns\nmodule child #(parameter time P = 2ns);\n  logic a;\n  initial if ($time > P) a = 1;\nendmodule\n`timescale 1ps/1fs\nmodule top;\n  child #(.P(5ns)) c1();\n  child #(1.5ns) c2();\n  child c3();\nendmodule\n')
w('P','p_defparam','defparam with a time literal from a 1ps parent into a 1ns child',
  '`timescale 1ns/1ns\nmodule child;\n  parameter time P = 2ns;\n  logic a;\n  initial if ($time > P) a = 1;\nendmodule\n`timescale 1ps/1fs\nmodule top;\n  child c1();\n  defparam c1.P = 7ns;\nendmodule\n')
import shutil
for n in ('T/t_tu1ns_sep_tp1ps_none','T/i_tu1ns_sep_tp1ps_none','S/s_nested_iface'):
    shutil.rmtree(os.path.join(ROOT, n), ignore_errors=True)
# interfaces under no timescale: the instantiating top needs a time scale too (slang)
for k,(ts,decl) in TU.items():
    if ts or 'sep' in k: continue
    w('T','i_'+k,'interface %s, top with timeunit 1ns' % decl,
      mod('ifc', L6, '  %s\n' % decl).replace('module ifc','interface ifc').replace('endmodule','endinterface') + 'module top;\n  timeunit 1ns;\n  ifc u();\nendmodule\n')
w('S','s_iface_diff_ts','interface (1ps) instantiated in a 10ns module, both compare',
  '`timescale 1ps/1fs\n' + mod('ifc', L6).replace('module ifc','interface ifc').replace('endmodule','endinterface') +
  '`timescale 10ns/1ns\nmodule top;\n  ifc u();\n  logic a;\n  initial begin\n'+cmps(L6)+'  end\nendmodule\n')
w('S','s_class_prop_in_mod','class properties initialised with time literals, class in a 1ps module and in a package',
  '`timescale 1ps/1fs\npackage pk;\n  class D;\n    time t = 2.5ns;\n    realtime r = 1.5ns;\n  endclass\nendpackage\nmodule top;\n  class C;\n    time t = 2.5ns;\n    time u = 9200s;\n  endclass\n  C c = new;\n  pk::D d = new;\nendmodule\n')
w('S','s_clocking','clocking block skews with time literals and 1step in a 1ps module',
  '`timescale 1ps/1fs\nmodule top;\n  logic clk, a, b;\n  clocking cb @(posedge clk);\n    default input #1step output #1.5ns;\n    input #2ns a;\n    output b;\n  endclocking\nendmodule\n')
w('S','s_tiny_s_fraction','second unit with tiny fractions in a 1ps module',
  '`timescale 1ps/1fs\n' + mod(body_lits=['0.000001s','0.000000001s','0.5s','0.001ms','0.000001ms','0.0001us']))
w('T','t_tp_coarser_than_tu','timeunit 1ns with timeprecision 10ns (precision coarser than unit)',
  mod(body_lits=L6, pre='  timeunit 1ns;\n  timeprecision 10ns;\n'))
w('T','t_ts_prec_coarser','timescale 1ns/10ns (precision coarser than unit)',
  '`timescale 1ns/10ns\n' + mod(body_lits=L6))
w('S','s_unit_param','a $unit parameter time literal compared in a 1ps module',
  '`timescale 1ps/1fs\nparameter time UP = 4ns;\nmodule top;\n  logic a;\n  initial begin\n    if ($time > UP) a = 1;\n    if ($time > 4ns) a = 0;\n  end\nendmodule\n')
w('S','s_localparam_mod','a module localparam time literal compared in a 1ps module',
  '`timescale 1ps/1fs\nmodule top;\n  localparam time LP = 4ns;\n  logic a;\n  initial begin\n    if ($time > LP) a = 1;\n  end\nendmodule\n')
w('S','s_include_twice','one include file expanded in a package function and in a 1ps module function',
  '`timescale 1ps/1fs\npackage pk;\n  function automatic time f();\n`include "r.svh"\n  endfunction\nendpackage\nmodule top;\n  function automatic time g();\n`include "r.svh"\n  endfunction\n  logic a;\n  initial if (g() > pk::f()) a = 1;\nendmodule\n',
  extra={'r.svh': '    return 2.5ns + 9200s;\n'})
w('S','s_macromodule','macromodule (10ns) and a module (1ps) after it',
  '`timescale 10ns/1ns\n' + mod('mm', L6).replace('module mm','macromodule mm') + '`timescale 1ps/1fs\n' + mod('top', L6))
w('S','s_macro_defines_module','a module whose whole text comes from a macro, under 1ps',
  '`timescale 1ps/1fs\n`define MK(n) module n; logic a; initial begin if ($time > 2.5ns) a = 1; if ($time > 1.5ns) a = 0; end endmodule\n`MK(top)\n')
w('S','s_nested_three','three nested modules (1ps outer, inner with literals in both)',
  '`timescale 1ps/1fs\nmodule top;\n  module m1;\n    module m2;\n      logic a;\n      initial if ($time > 2.5ns) a = 1;\n    endmodule\n    m2 u2();\n    logic a;\n    initial if ($time > 1.5ns) a = 1;\n  endmodule\n  m1 u1();\n  logic a;\n  initial if ($time > 3.5ns) a = 1;\nendmodule\n')
w('S','s_task_in_pkg_called_mod','a package task with a delay and a comparison, called from a 1ps module',
  '`timescale 1ps/1fs\npackage pk;\n  task automatic t(output bit a);\n    if ($time > 2.5ns) a = 1;\n    #1.5ns a = 0;\n  endtask\nendpackage\nmodule top;\n  bit a;\n  initial pk::t(a);\nendmodule\n')
w('S','s_macro_class_in_mod','a class written by a macro inside a 1ps module, and the module text around it',
  '`timescale 1ps/1fs\n`define CLS class C; function time f(); return 2.5ns; endfunction endclass\nmodule top;\n  `CLS\n  logic a;\n  initial if ($time > 1.5ns) a = 1;\nendmodule\n')
w('S','s_macro_endmodule','a 1ps module whose endmodule comes from a macro',
  '`timescale 1ps/1fs\n`define END endmodule\nmodule top;\n  logic a;\n  initial if ($time > 1.5ns) a = 1;\n`END\n')
w('S','s_macro_header','a 1ps module whose header comes from a macro',
  '`timescale 1ps/1fs\n`define HDR(n) module n;\n`HDR(top)\n  logic a;\n  initial if ($time > 1.5ns) a = 1;\nendmodule\n')
w('S','s_macro_pkg_in_mod_file','a package written by a macro, then a 1ps module',
  '`timescale 1ps/1fs\n`define PKG package pk; function automatic time f(); return 2.5ns; endfunction endpackage\n`PKG\nmodule top;\n  logic a;\n  initial if (pk::f() > 1.5ns) a = 1;\nendmodule\n')
w('S','s_macro_nested_args','a time literal passed through two macro levels inside a 1ps module',
  '`timescale 1ps/1fs\n`define IN(t) ($time > t)\n`define OUT(t) if (`IN(t)) a = 1;\nmodule top;\n  logic a;\n  initial begin\n    `OUT(2.5ns)\n    `OUT(9200s)\n  end\nendmodule\n')
