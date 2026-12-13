#!/usr/bin/env python3
# genR.py <dir>: one cell per replay shape: pk::f(K) folds a localparam read by one assign.
import os,sys
D=sys.argv[1]
G='''  function automatic logic [3:0] g(int unsigned i);
    return i + 1;
  endfunction
'''
cells={
'c_or_part': ("logic [7:0] s; s = 8'h0f; s[3:0] |= 4'd1;",2),
'c_and_bit0': ("logic [7:0] s; s = 8'h0f; s[1] &= 1'b0;",2),
'c_or_bit_call': ("logic [7:0] s; s = 8'h00; for (int i = 0; i < 8; i++) s[i] |= (g(i) > k);",2),
'c_xor_bit_call': ("logic [7:0] s; s = 8'h0f; for (int i = 0; i < 8; i++) s[i] ^= (g(i) > k);",2),
'c_and_bit_call': ("logic [7:0] s; s = 8'hff; for (int i = 0; i < 8; i++) s[i] &= (g(i) > k);",2),
'c_add_bit_call': ("logic [7:0] s; s = 8'h01; for (int i = 0; i < 2; i++) s[i] += (g(i) > k);",0),
'c_shl_bit': ("logic [7:0] s; s = 8'h01; s[1] <<= 1;",2),
'c_xor_int': ("int s; s = 15; s[2] ^= 1'b1;",2),
'c_xor_desc': ("logic [0:7] s; s = 8'h0f; s[2] ^= 1'b1;",2),

'c_add_part': ("logic [7:0] s; s = 8'h0f; s[7:4] += 4'd3;",2),
'c_and_part': ("logic [7:0] s; s = 8'h0f; s[3:0] &= 4'd5;",2),
'c_xor_bit': ("logic [7:0] s; s = 8'h0f; s[2] ^= 1'b1;",2),
'c_or_bit_k': ("logic [7:0] s; s = 8'h00; s[k] |= 1'b1;",2),
'c_add_part_call': ("logic [7:0] s; s = 8'h0f; s[7:4] += g(k);",2),
'c_and_part_call': ("logic [7:0] s; s = 8'h0f; s[3:0] &= g(k);",2),
'c_ipart_add': ("logic [7:0] s; s = 8'h0f; s[4 +: 4] += 4'd3;",2),
'c_sub_part': ("logic [7:0] s; s = 8'hf0; s[7:4] -= 4'd1;",2),
'c_mul_part': ("logic [7:0] s; s = 8'h02; s[3:0] *= 4'd3;",2),
'c_div_part': ("logic [7:0] s; s = 8'h06; s[3:0] /= 4'd2;",2),
'c_mod0_part': ("logic [7:0] s; s = 8'h06; s[3:0] %= 4'd0;",2),
'c_mod_part': ("logic [7:0] s; s = 8'h07; s[3:0] %= 4'd3;",2),
'c_shl_part': ("logic [7:0] s; s = 8'h03; s[3:0] <<= 1;",2),
'c_shr_part': ("logic [7:0] s; s = 8'hc0; s[7:4] >>= 1;",2),
'c_xor_loop': ("logic [7:0] s; s = 8'h0f; for (int i = 0; i < 8; i++) s[i] ^= (g(i) > k);",2),
'c_xor_loop_add': ("logic [7:0] s; s = 8'h0f; for (int i = 0; i < 8; i++) s[i] ^= (g(i) > k); s[7:4] += 4'd3;",2),
'c_or_loop': ("logic [7:0] s; s = 8'h00; for (int i = 0; i < 8; i++) s[i] |= (g(i) > k);",2),
'c_add_bit': ("logic [7:0] s; s = 8'h01; s[0] += 1'b1;",2),
'w_while': ("logic [7:0] s; int i; s = '0; i = 0; while (i < 2) begin s[4*i +: 4] = g(i + k); i++; end",2),
'w_dowhile': ("logic [7:0] s; int i; s = '0; i = 0; do begin s[4*i +: 4] = g(i + k); i++; end while (i < 2);",2),
'w_break': ("logic [7:0] s; s = '0; for (int i = 0; i < 8; i++) begin if (i == 5) break; s[i] = (g(i) > k); end",2),
'w_if': ("logic [7:0] s; s = '0; for (int i = 0; i < 8; i++) if (i[0]) s[i] = (g(i) > k);",2),
'w_unpacked': ("logic [3:0] a [2]; logic [7:0] s; a[0] = '0; a[1] = '0; a[1] = g(k); a[0] = g(k+1); s = {a[1], a[0]};",2),
'w_2d': ("logic [1:0][3:0] s; s = '0; s[1] = g(k); s[0][2] = (g(k) > 1);",2),
'w_unvalued_arg': ("logic [7:0] s; logic [3:0] u; s = '0; s[3:0] = g(u); s[7:4] = g(k);",2),
'w_recursive': ("logic [7:0] s; s = '0; s[3:0] = r(k); s[7:4] = 4'd1;",2),
'w_signed': ("logic signed [7:0] s; s = -8'sd3; s[1:0] = g(k);",2),
'w_part_call': ("logic [7:0] s; s = '0; s[3:0] = g(k); s[7:4] = g(k+2);",2),
'w_part_call_ov': ("logic [7:0] s; s = '0; s[3:0] = g(k); s[7:4] = g(k+2);",2),
}
R='''  function automatic logic [3:0] r(int unsigned n);
    if (n == 0) return 4'd0;
    return r(n - 1) + 4'd2;
  endfunction
'''
for n,(body,k) in cells.items():
    os.makedirs(f"{D}/{n}",exist_ok=True)
    stmts=body.split('; ')
    decl=[]; rest=[]
    for st in stmts:
        st=st.rstrip(';')
        if st.startswith('logic') or st.startswith('int '): decl.append(f"    automatic {st};")
        else: rest.append(f"    {st};")
    ret = 's' if 'logic [1:0][3:0] s' not in body else 's'
    src=f"package pk;\n{G}{R}  function automatic logic [7:0] f(int unsigned k);\n" + "\n".join(decl) + "\n" + "\n".join(rest).replace('end;','end').replace(');;',');') + f"\n    return {ret};\n  endfunction\nendpackage\n"
    if n.endswith('_ov'):
        src+=f"module leaf #(parameter int unsigned K = 1) (output logic [7:0] o);\n  localparam logic [7:0] A = pk::f(K);\n  assign o = A;\nendmodule\nmodule top (output logic [7:0] o0, o1, o2);\n  leaf #(.K({k})) u0 (.o(o0));\n  leaf #(.K(3)) u1 (.o(o1));\n  leaf u2 (.o(o2));\nendmodule\n"
    else:
        src+=f"module top (output logic [7:0] o);\n  localparam logic [7:0] A = pk::f({k});\n  assign o = A;\nendmodule\n"
    open(f"{D}/{n}/dut.sv","w").write(src)
