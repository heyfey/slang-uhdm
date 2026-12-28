#!/usr/bin/env python3
"""The verifier's death search of pass 853: a non-integral value (or an enum,
or a tagged union) at every place an expression stands, as a constant and as
a variable.  Writes <out>/<type>_<form>_<place>/dut.sv for every cell.

    gen_death.py <out dir>
"""
import os
import sys

# type name -> (declarations, constant expression or None, variable decl or None, type text)
TYPES = {
    'real':   ('', '1.5', 'real v;', 'real'),
    'sreal':  ('', '1.5', 'shortreal v;', 'shortreal'),
    'rtime':  ('', '1.5', 'realtime v;', 'realtime'),
    'str':    ('', '"ab"', 'string v;', 'string'),
    'event':  ('', None, 'event v;', 'event'),
    'chand':  ('', None, 'chandle v;', 'chandle'),
    'cls':    ('class K; int x; endclass\n', 'null', 'K v;', 'K'),
    'uarr':   ('typedef int UA [2];\n', "'{1, 2}", 'UA v;', 'UA'),
    'ustr':   ('typedef struct {int a; real b;} US;\n', "'{1, 2.0}", 'US v;', 'US'),
    'queue':  ('typedef int QT [$];\n', "'{1, 2}", 'QT v;', 'QT'),
    'assoc':  ('typedef int AT [string];\n', None, 'AT v;', 'AT'),
    'enum':   ('typedef enum {EA, EB} E;\n', 'EB', 'E v;', 'E'),
    'tunion': ('typedef union tagged {int a; real b;} TU;\n', 'tagged b 1.5', 'TU v;', 'TU'),
    'tpack':  ('typedef union tagged packed {logic [3:0] a; logic [3:0] b;} TP;\n', "tagged a 4'd3", 'TP v;', 'TP'),
}

# place -> (module items using X, extra modules, needs a constant)
PLACES = {
    'add':     ('assign o = X + 1;', '', False),
    'land':    ("assign o = X && 1'b1;", '', False),
    'lt':      ('assign o = X < 2;', '', False),
    'eq':      ('assign o = X == X;', '', False),
    'band':    ('assign o = X & 1;', '', False),
    'red':     ('assign o = |X;', '', False),
    'shl':     ('assign o = X << 1;', '', False),
    'shamt':   ('assign o = w << X;', '', False),
    'cond':    ('assign o = X ? 1 : 0;', '', False),
    'condarm': ('assign o = w[0] ? X : X;', '', False),
    'inside':  ('assign o = X inside {1, 2};', '', False),
    'neg':     ('assign o = -X;', '', False),
    'not':     ('assign o = !X;', '', False),
    'selb':    ('assign o = X[0];', '', False),
    'seli':    ('assign o = w[X];', '', False),
    'selr':    ('assign o = w[X +: 2];', '', False),
    'cat':     ("assign o = {X, 1'b0};", '', False),
    'rep':     ('assign o = {2{X}};', '', False),
    'cast':    ('assign o = int\'(X);', '', False),
    'scast':   ('assign o = signed\'(X);', '', False),
    'bits':    ('assign o = $bits(X);', '', False),
    'rtoi':    ('assign o = $rtoi(X);', '', False),
    'r2b':     ('assign o = $realtobits(X);', '', False),
    'clog2':   ('assign o = $clog2(X);', '', False),
    'disp':    ('initial $display("%p", X);', '', False),
    'sfmt':    ('initial $display($sformatf("%0d", X));', '', False),
    'lpbits':  ('localparam int P = $bits(X);\n  assign o = P;', '', False),
    'lpT':     ('localparam T Q = X;\n  initial $display("%p", Q);', '', True),
    'pover':   ('sub #(.P(X)) u();', 'module sub #(parameter P = 0); endmodule\n', False),
    'tpover':  ('sub #(.P(X)) u();', 'module sub #(parameter T P = C); endmodule\n', False),
    'pdef':    ('sub u();', 'module sub #(parameter T P = C); initial $display("%p", P); endmodule\n', True),
    'port':    ('subp u(.i(X));', 'module subp(input i); endmodule\n', False),
    'tport':   ('subp u(.i(X));', 'module subp(input T i); endmodule\n', False),
    'portdef': ('subp u();', 'module subp(input T i = C); endmodule\n', True),
    'farg':    ('function automatic int f(input int a); return a; endfunction\n  assign o = f(X);', '', False),
    'tfarg':   ('function automatic int f(input T a); return 1; endfunction\n  assign o = f(X);', '', False),
    'fret':    ('function automatic T g(); return X; endfunction\n  initial $display("%p", g());', '', False),
    'fdef':    ('function automatic int h(int a = X); return a; endfunction\n  assign o = h();', '', False),
    'tfdef':   ('function automatic int h(T a = X); return 1; endfunction\n  assign o = h();', '', False),
    'genif':   ('if (X) begin : g assign o = 1; end', '', True),
    'genfor':  ('for (genvar i = 0; i < X; i++) begin : g end', '', True),
    'caseit':  ('always_comb case (w) X: o = 1; default: o = 0; endcase', '', False),
    'casex':   ('always_comb case (X) 1: o = 1; default: o = 0; endcase', '', False),
    'delay':   ('assign #(X) o = 1;', '', False),
    'evctl':   ('always @(X) o = 1;', '', False),
    'assert':  ('always @(posedge clk) assert (X);', '', False),
    'aprop':   ('assert property (@(posedge clk) X);', '', False),
    'let':     ('let L = X;\n  initial $display("%p", L);', '', False),
    'letop':   ('let L(a) = a + 1;\n  assign o = L(X);', '', False),
    'cfloc':   ('function automatic int cf(); T t = X; return 1; endfunction\n  localparam int Q = cf();\n  assign o = Q;', '', True),
    'cfret':   ('function automatic T cf(); return X; endfunction\n  localparam T Q = cf();\n  initial $display("%p", Q);', '', True),
    'procas':  ('T t;\n  always_comb t = X;', '', False),
    'init':    ('T t = X;', '', False),
    'ca_t':    ('T t;\n  assign t = X;', '', False),
    'uu1':     ("T t;\n  assign t = '1;", '', False),
    'uu0':     ("T t;\n  initial t = '0;", '', False),
    'cmpT':    ('assign o = (X == C);', '', True),
    'gfor3':   ('for (genvar i = 0; i < 3; i++) begin : g T t; assign t = X; end', '', False),
    # second round: elaboration places and procedural statements
    'repeat':  ('initial repeat (X) o = 1;', '', False),
    'forloop': ('initial for (int i = 0; i < X; i++) o = i;', '', False),
    'wait':    ('initial wait (X) o = 1;', '', False),
    'ifst':    ('always_comb if (X) o = 1; else o = 0;', '', False),
    'caseins': ('always_comb case (w) inside X: o = 1; default: o = 0; endcase', '', False),
    'gsub':    ('for (genvar i = 0; i < 2; i++) begin : g sub #(.P(X)) u(); end',
                'module sub #(parameter T P = C); T t; assign t = P; endmodule\n', False),
    'ifc':     ('ifc i();\n  assign i.t = X;', 'interface ifc; T t; endinterface\n', False),
    'stmem':   ('typedef struct {T m; int k;} SM;\n  SM s;\n  assign s.m = X;', '', False),
    'arrel':   ('T arr [2];\n  assign arr[0] = X;', '', False),
    'ternlp':  ('localparam int Q = (X) ? 1 : 2;\n  assign o = Q;', '', True),
    'clsmem':  ('class KK; T m = X; endclass\n  KK k = new;', '', True),
    'seq':     ('sequence s; X; endsequence\n  assert property (@(posedge clk) s);', '', False),
    'dlyproc': ('initial #(X) o = 1;', '', False),
    'stream':  ('assign o = {<<{X}};', '', False),
    'mtm':     ('assign #(X:X:X) o = 1;', '', False),
    'dpsub':   ('sub u();\n  defparam u.P = X;', 'module sub #(parameter T P = C); endmodule\n', False),
}


def main():
    out = sys.argv[1]
    n = 0
    for tn, (decl, const, var, tt) in TYPES.items():
        for form in ('c', 'v'):
            if form == 'c' and const is None:
                continue
            if form == 'v' and var is None:
                continue
            for pn, (items, extra, needc) in PLACES.items():
                if needc and const is None:
                    continue
                if needc and form == 'v' and pn not in ('lpT', 'cmpT'):
                    continue
                x = 'C' if form == 'c' else 'v'
                body = items.replace('X', x).replace('T ', tt + ' ')
                cdecl = ('  localparam %s C = %s;\n' % (tt, const)) if const is not None else ''
                vdecl = ('  %s\n' % var) if form == 'v' else ''
                ext = extra.replace('T ', tt + ' ').replace('= C', '= %s' % (const or "'0"))
                src = (decl + ext +
                       'module top(input logic clk, output logic [31:0] o);\n'
                       '  logic [7:0] w;\n' + cdecl + vdecl + '  ' + body + '\nendmodule\n')
                d = os.path.join(out, '%s_%s_%s' % (tn, form, pn))
                os.makedirs(d, exist_ok=True)
                with open(os.path.join(d, 'dut.sv'), 'w') as f:
                    f.write(src)
                n += 1
    print(n, 'cells')


if __name__ == '__main__':
    main()
