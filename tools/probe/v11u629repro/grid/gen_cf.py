#!/usr/bin/env python3
# gen_cf.py <outroot>: held-out grid for caCastLeafFold629
import os, sys
root = sys.argv[1]
EX = {
 'sub': "8'(P) - 8'd1", 'add': "8'(P) + 8'd1", 'mul': "8'(P) * 2", 'div': "8'(P) / 2",
 'or': "8'(P) | 8'd1", 'shl': "8'(P) << 1", 'not': "~8'(P)", 'eq': "8'(P) == 8'd3",
 'tern': "1'b1 ? 8'(P) : 8'd0", 'cat': "{8'(P), 8'd1}", 'bare': "8'(P)", 'two': "8'(P) + 8'(Q)",
 'inner': "8'(P - Q)", 'neg': "-8'(P)", 'mod': "8'(P) % 3", 'xor': "8'(P) ^ 8'd1",
 'lsub': "8'd1 - 8'(P)", 'ternc': "(P > 0) ? 8'(P) - 8'd1 : 8'd0", 'wsub': "W'(P) - 8'd1",
 'wadd': "W'(P) + W'(5)", 'sgnc': "signed'(8'(P)) - 8'd1", 'unsc': "unsigned'(P) - 1",
 'pw': "8'(P) ** 2", 'land': "8'(P) && 1'b1", 'sh2': "8'(P) >>> 1", 'paren': "(8'(P)) - 8'd1",
 'lit': "8'(300) - 8'd1", 'litn': "8'(-3) - 8'd1",
}
PT = {'int': 'int', 'iu': 'int unsigned', 'integer': 'integer', 'sh': 'shortint', 'li': 'longint',
      'byte': 'byte', 'lv': 'logic [7:0]', 'slv': 'logic signed [7:0]', 'none': '', 'snone': 'signed',
      'bit': 'bit [7:0]', 'lv16': 'logic [15:0]'}
def cell(grid, name, expr, pt='int', pv='200', T='16', scope='mod', W='8'):
    t = PT[pt]
    hdr = f"  parameter {t} P = {pv};\n  parameter {t} Q = 3;\n  parameter int W = {W};\n"
    o = f'logic [{T}-1:0] o;'
    if scope == 'mod':
        body = f'  {o}\n  assign o = {expr};\n'
    elif scope == 'gif':
        body = f'  if (1) begin : g\n    {o}\n    assign o = {expr};\n  end\n'
    elif scope == 'gfor':
        body = f'  for (genvar i = 0; i < 1; i++) begin : g\n    {o}\n    assign o = {expr};\n  end\n'
    else:
        body = f'  {o}\n  assign o = {expr};\n'
        hdr = hdr  # same
    src = f'module top;\n{hdr}{body}endmodule\n'
    if scope == 'child':
        src = (f'module c #(parameter {t} P = 1, parameter {t} Q = 3, parameter int W = {W});\n'
               f'  {o}\n  assign o = {expr};\nendmodule\n'
               f'module top;\n  c #(.P({pv})) u();\nendmodule\n')
    if scope == 'iface':
        src = (f'interface c #(parameter {t} P = {pv}, parameter {t} Q = 3, parameter int W = {W});\n'
               f'  {o}\n  assign o = {expr};\nendinterface\n'
               f'module top;\n  c u();\nendmodule\n')
    if scope == 'lpar':
        src = f'module top;\n  localparam {t} P = {pv};\n  localparam {t} Q = 3;\n  localparam int W = {W};\n  {o}\n  assign o = {expr};\nendmodule\n'
    d = os.path.join(root, grid, name); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
for en, ex in EX.items():
    for pn in PT:
        cell('CE', f'{en}_{pn}', ex, pn)
for N in ['1','8','32','33','64','65']:
    for T in ['1','8','16','32','33','64','65']:
        for op in ['-','+']:
            cell('CW', f'n{N}_t{T}_{"s" if op=="-" else "a"}', f"{N}'(P) {op} 1", 'int', '200', T)
            cell('CW', f'w{N}_t{T}_{"s" if op=="-" else "a"}', f"W'(P) {op} 1", 'int', '200', T, W=N)
for sc in ['mod','gif','gfor','child','iface','lpar']:
    for en in ['sub','add','tern','wsub','wadd','neg','two','lsub']:
        for pn in ['int','iu','none']:
            cell('CS', f'{sc}_{en}_{pn}', EX[en], pn, scope=sc)
for pv in ['0','1','-1','127','128','255','256','65535','-128','2147483647','-2147483648','-3']:
    for pn in ['int','iu','li']:
        nm = pv.replace('-','m')
        cell('CV', f'v{nm}_{pn}_sub', "8'(P) - 8'd1", pn, pv)
        cell('CV', f'v{nm}_{pn}_wadd', "W'(P) + 8'd1", pn, pv)
