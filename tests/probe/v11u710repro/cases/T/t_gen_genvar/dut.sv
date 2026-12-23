package pk;
  typedef struct packed { logic [3:0] x; logic [2:0] y; } s_t;
endpackage
module sub #(parameter int W = 7) (input logic [W-1:0] s, output logic h);
  assign h = ^s;
endmodule
module mid (input logic [6:0] a, b, c, output logic [2:0] h);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.s(i == 1 ? a : b), .h(h[i]));
  end
endmodule
module top (input logic [6:0] a, b, c, output logic [2:0] h0);
  mid m0 (.a, .b, .c, .h(h0));
endmodule
