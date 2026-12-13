import os,sys
D=sys.argv[1]
H='''package pk;
  typedef struct packed { logic [3:0] x; logic [2:0] y; } s_t;
endpackage
module sub #(parameter int W = 7) (input logic [W-1:0] s, output logic h);
  assign h = ^s;
endmodule
'''
def mid(conn, extra='', w=''):
    return H+f'''module mid #(parameter bit P = 1'b1, parameter int K = 3, parameter int J = 2) (
  input logic [6:0] a, b, c, input pk::s_t st, input logic sel, output logic h);
  localparam bit L = K > 2;
{extra}  sub {w}u0 (.s({conn}), .h(h));
endmodule
module top (input logic [6:0] a, b, c, input pk::s_t st, input logic sel, output logic h0);
  mid m0 (.a, .b, .c, .st, .sel, .h(h0));
endmodule
'''
cells={
't_name_P': mid("P ? a : b"),
't_name_P_false': mid("!P ? a : b"),
't_name_L': mid("L ? a : b"),
't_name_KJ': mid("(K + J == 5) ? a : b"),
't_name_bits': mid("($bits(a) == 7) ? a : b"),
't_sel_arm': mid("P ? {a[6:4], b[3:0]} : c"),
't_part_arm': mid("P ? a[3:0] : b[3:0]", w="#(.W(4)) "),
't_bit_arm': mid("P ? a[2] : b[1]", w="#(.W(1)) "),
't_member_arm': mid("P ? st.x : b[3:0]", w="#(.W(4)) "),
't_lit_arm': mid("P ? 7'h55 : b"),
't_unsized_arm': mid("P ? '1 : b"),
't_struct_arm': mid("P ? st : b"),
't_nested': mid("P ? (L ? a : c) : b"),
't_op_arm': mid("P ? a + 7'd1 : b"),
't_input_cond': mid("sel ? a : b"),
't_operand_cond': mid("(P ? a : b) & c"),
't_paren': mid("(P ? a : b)"),
't_cast_arm': mid("P ? 7'(a) : b"),
't_gen_genvar': H+'''module mid (input logic [6:0] a, b, c, output logic [2:0] h);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.s(i == 1 ? a : b), .h(h[i]));
  end
endmodule
module top (input logic [6:0] a, b, c, output logic [2:0] h0);
  mid m0 (.a, .b, .c, .h(h0));
endmodule
''',
't_gen_if': H+'''module mid #(parameter bit P = 1'b1) (input logic [6:0] a, b, c, output logic h);
  if (P) begin : g
    sub u (.s(P ? a : b), .h(h));
  end
endmodule
module top (input logic [6:0] a, b, c, output logic h0);
  mid m0 (.a, .b, .c, .h(h0));
endmodule
''',
't_top_level': H+'''module top #(parameter bit P = 1'b1) (input logic [6:0] a, b, output logic h);
  sub u (.s(P ? a : b), .h(h));
endmodule
''',
't_out_port': H+'''module src (output logic [6:0] s);
  assign s = 7'h3;
endmodule
module top #(parameter bit P = 1'b0) (output logic [6:0] a, b);
  src u (.s(P ? a : b));
endmodule
''',
}
for n,b in cells.items():
    os.makedirs(f"{D}/{n}",exist_ok=True)
    open(f"{D}/{n}/dut.sv","w").write(b)
