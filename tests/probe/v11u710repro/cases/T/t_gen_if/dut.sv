package pk;
  typedef struct packed { logic [3:0] x; logic [2:0] y; } s_t;
endpackage
module sub #(parameter int W = 7) (input logic [W-1:0] s, output logic h);
  assign h = ^s;
endmodule
module mid #(parameter bit P = 1'b1) (input logic [6:0] a, b, c, output logic h);
  if (P) begin : g
    sub u (.s(P ? a : b), .h(h));
  end
endmodule
module top (input logic [6:0] a, b, c, output logic h0);
  mid m0 (.a, .b, .c, .h(h0));
endmodule
