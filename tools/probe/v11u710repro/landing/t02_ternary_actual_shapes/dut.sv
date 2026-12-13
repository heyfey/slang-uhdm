package pk;
  typedef struct packed { logic [3:0] x; logic [2:0] y; } s_t;
endpackage
module sub #(parameter int W = 7) (input logic [W-1:0] s, output logic h);
  assign h = ^s;
endmodule
module mid #(parameter bit P = 1'b0, parameter int K = 3) (
  input logic [6:0] a, b, c, input pk::s_t st, input logic sel, output logic [9:0] h);
  localparam bit L = K > 2;
  sub u0 (.s(P ? a : b), .h(h[0]));
  sub u1 (.s(L ? a : c), .h(h[1]));
  sub u2 (.s(sel ? a : b), .h(h[2]));
  sub u3 (.s(P ? 7'h55 : '0), .h(h[3]));
  sub u4 (.s(P ? {a[2:0], b[3:0]} : st), .h(h[4]));
  sub u5 (.s((K == 3) ? (P ? a : b) : c), .h(h[5]));
  sub u6 (.s((P ? a : b) & c), .h(h[6]));
  sub #(.W(4)) u7 (.s(P ? st.x : a[3:0]), .h(h[7]));
  for (genvar i = 0; i < 2; i++) begin : g
    sub u (.s(i == 0 ? a : i == K ? b : c), .h(h[8+i]));
  end
endmodule
module top (input logic [6:0] a, b, c, input pk::s_t st, input logic sel, output logic [9:0] h0, h1);
  mid m0 (.a, .b, .c, .st, .sel, .h(h0));
  mid #(.P(1'b1), .K(1)) m1 (.a, .b, .c, .st, .sel, .h(h1));
endmodule
