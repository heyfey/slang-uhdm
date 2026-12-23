package pk;
  typedef struct packed { logic [3:0] x; logic [2:0] y; } s_t;
endpackage
module sub #(parameter int W = 7) (input logic [W-1:0] s, output logic h);
  assign h = ^s;
endmodule
module mid #(parameter bit P = 1'b1, parameter int K = 3, parameter int J = 2) (
  input logic [6:0] a, b, c, input pk::s_t st, input logic sel, output logic h);
  localparam bit L = K > 2;
  sub #(.W(4)) u0 (.s(P ? a[3:0] : b[3:0]), .h(h));
endmodule
module top (input logic [6:0] a, b, c, input pk::s_t st, input logic sel, output logic h0);
  mid m0 (.a, .b, .c, .st, .sel, .h(h0));
endmodule
