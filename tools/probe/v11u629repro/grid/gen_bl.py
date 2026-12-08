#!/usr/bin/env python3
# gen_bl.py <outroot>: held-out grid for boundLeafValueKind629
import os, sys
root = sys.argv[1]
HF = {  # the localparam H's initializer over I (I = 2 at the instance)
 'pow': '2**I', 'add': 'I+2', 'mul': 'I*2', 'sub': 'I+4-2', 'div': '8/I', 'neg': '-(0-I)+2',
 'clog': '$clog2(I*8)', 'shl': '1<<I', 'or': 'I|4', 'and': '(I+4)&7', 'mod': '10%6', 'lit': '4',
 'tern': '(I>1) ? 2**I : 3', 'cast': 'int\'(I)+2', 'bits': '$bits(logic[3:0])', 'xor': 'I^6',
 'ref': 'J', 'sgn': '$signed(I)+2', 'uns': '$unsigned(2**I)',
}
TY = {'iu': 'int unsigned', 'int': 'int', 'none': '', 'integer': 'integer', 'lv': 'logic [7:0]',
      'sh': 'shortint', 'li': 'longint'}
BD = {  # the connection select over H
 'lm1': '[H-1:0]', 'lp1': '[H+1:2]', 'rop': '[11:H-2]', 'both': '[H+1:H-2]', 'nest': '[(H*2)-5:0]',
 'ipw': '[0 +: H]', 'ipb': '[H-1 -: 2]', 'bit': '[H-1]', 'bare': '[H:0]',
}
def cell(grid, name, hf, ty='iu', bd='lm1', twice=False, inst='u', gen=False, mode='lp', extra=''):
    t = TY[ty]
    W = '16'
    sel = BD[bd]
    width = 'H' if bd in ('lm1','ipw') else ('H' if bd=='ipw' else None)
    # leaf width: compute from the select's own width
    lw = {'lm1':'H','lp1':'H','rop':'14-H','both':'4','nest':'(H*2)-4','ipw':'H','ipb':'2','bit':'1','bare':'H+1'}[bd]
    if mode == 'lp':
        hdecl = f'  localparam {t} H = {hf};\n'
        phdr = f'#(parameter {t} I = 0)'
    else:  # H is a parameter port overridden by top with the form over 2
        hdecl = ''
        phdr = f'#(parameter {t} I = 0, parameter {t} H = 4)'
    jdecl = f'  localparam {t} J = 2+2;\n' if hf == 'J' else ''
    body = jdecl + hdecl + extra
    conn = f'leaf #(.W({lw})) u_leaf (.a_i(a_i{sel}), .y_o());'
    if gen:
        conn = f'if (1) begin : g\n    {conn}\n  end'
    child = (f'module leaf #(parameter int unsigned W = 1) (input logic [W-1:0] a_i, output logic [W-1:0] y_o);\n'
             f'  assign y_o = a_i;\nendmodule\n'
             f'module child {phdr} (input logic [15:0] a_i);\n{body}  {conn}\nendmodule\n')
    if mode == 'lp':
        ov = '.I(2)'; ov2 = '.I(3)'
    else:
        ov = '.I(2), .H(' + hf.replace('I', '2') + ')'; ov2 = '.I(3), .H(' + hf.replace('I','3') + ')'
    top = f'module top (input logic [15:0] a);\n  child #({ov}) u (.a_i(a));\n'
    if twice: top += f'  child #({ov2}) u2 (.a_i(a));\n'
    top += 'endmodule\n'
    d = os.path.join(root, grid, name); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(child + top)
# grid 1: H form x declared type, [H-1:0]
for hn, hf in HF.items():
    for tn in TY:
        cell('BF', f'{hn}_{tn}', hf, tn)
# grid 2: H form x bound shape, int unsigned
for hn in ['pow','add','sub','mul','neg','clog','tern','lit']:
    for bn in BD:
        cell('BB', f'{hn}_{bn}', HF[hn], 'iu', bn)
# grid 3: twice, gen scope, param-port mode
for hn in ['pow','add','sub','mul','neg','clog']:
    for tn in ['iu','int','none']:
        cell('BX', f'{hn}_{tn}_twice', HF[hn], tn, twice=True)
        cell('BX', f'{hn}_{tn}_gen', HF[hn], tn, gen=True)
        cell('BX', f'{hn}_{tn}_port', HF[hn], tn, mode='port')
        cell('BX', f'{hn}_{tn}_port2', HF[hn], tn, mode='port', twice=True)
