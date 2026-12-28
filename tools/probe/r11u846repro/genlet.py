#!/usr/bin/env python3
# genlet.py <out dir>: the let grid of pass 846 (20 forms x 5 operand
# variants x 13 places and uses = 1300 cells under <out dir>/LG).
import os, sys
out = sys.argv[1]
FORMS = {
    'c_lit':  "8'({X})",
    'c_par':  "P'({X})",
    'c_bits': "$bits(byte)'({X})",
    'c_byte': "byte'({X})",
    'c_tdef': "t_t'({X})",
    'c_sgn':  "signed'({X})",
    'c_uns':  "unsigned'({X})",
    'c_cst':  "const'({X})",
    'n_add':  "{X} + 1",
    'n_par':  "({X}) + 1",
    'n_sel':  "{X}[3:0]",
    'n_sys':  "$countones({X})",
    'n_bit':  "{X}[0]",
    'n_ips':  "{X}[1 +: 2]",
    'n_cat':  "{{{X}, {X}}}",
    'n_tern': "{X} ? 8'd1 : 8'd0",
    'n_neg':  "-{X}",
    'n_bits': "$bits({X})",
    'c_pbit': "8'({X}[0])",
    'c_psel': "8'({X}[3:0])",
}
# variant -> (let declarations of form F, whether the call writes an actual)
def variants(F):
    return {
        'v1': (["let w(x) = %s;" % F.format(X='x')], 'A'),
        'v2': (["let w(x = 8'd1) = %s;" % F.format(X='x')], 'A'),
        'v2d': (["let w(x = 8'd1) = %s;" % F.format(X='x')], ''),
        'v3': (["let w(x) = %s ^ %s;" % (F.format(X='x'), F.format(X='x'))], 'A'),
        'v4': (["let u(z) = %s;" % F.format(X='z'), "let w(x) = u(x);"], 'A'),
    }
DECLS = ["localparam int P = 8;", "typedef logic [7:0] t_t;"]
SUB = """module sub(input logic [7:0] a, output logic [7:0] o);
  assign o = a;
endmodule
"""
def uses(call, arg):
    c = lambda a: "%s(%s)" % (call, a)
    return {
        'ca': ["assign y = %s;" % c(arg('b'))],
        'pr': ["always_comb y = %s;" % c(arg('b'))],
        'po': ["sub ui(.a(%s), .o(y));" % c(arg('b'))],
        'pa': ["localparam logic [7:0] Q = %s;" % c(arg("8'd3")), "assign y = Q;"],
    }
HDR = "module top (input logic [7:0] b, output logic [7:0] y);\n"
n = 0
for fk, F in FORMS.items():
    for vk, (lets, a) in variants(F).items():
        arg = (lambda v: v) if a else (lambda v: '')
        cells = {}
        for uk, ul in uses('w', arg).items():
            body = DECLS + lets + ul
            cells['mod_' + uk] = HDR + ''.join('  %s\n' % l for l in body) + "endmodule\n" + (SUB if uk == 'po' else '')
        for uk, ul in uses('p::w', arg).items():
            pk = "package p;\n" + ''.join('  %s\n' % l for l in DECLS + lets) + "endpackage\n"
            cells['pkg_' + uk] = pk + HDR + ''.join('  %s\n' % l for l in ul) + "endmodule\n" + (SUB if uk == 'po' else '')
        for uk, ul in uses('w', arg).items():
            body = DECLS + lets + ul
            cells['gen_' + uk] = HDR + "  if (1) begin : g\n" + ''.join('    %s\n' % l for l in body) + "  end\nendmodule\n" + (SUB if uk == 'po' else '')
        fb = DECLS + lets + ["return w(%s);" % arg('a')]
        cells['fn_rt'] = (HDR + "  function automatic logic [7:0] f(logic [7:0] a);\n" +
                          ''.join('    %s\n' % l for l in fb) + "  endfunction\n  assign y = f(b);\nendmodule\n")
        for ck, txt in cells.items():
            d = os.path.join(out, 'LG', '%s_%s_%s' % (fk, vk, ck))
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, 'dut.sv'), 'w') as fh:
                fh.write(txt)
            n += 1
print(n)
